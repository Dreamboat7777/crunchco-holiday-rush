"""Weather ingestion runs as an explicit local command, never through a read-only GET."""
import datetime as dt,decimal,hashlib,json,math
import iris
UTC=dt.timezone.utc
THRESHOLD=75
def utc(value):
    if not isinstance(value,str):raise ValueError('Timestamp must be a string')
    result=dt.datetime.fromisoformat(value.replace('Z','+00:00'))
    if result.tzinfo is None:raise ValueError('UTC timezone required')
    return result.astimezone(UTC)
def number(value):
    if isinstance(value,bool) or not isinstance(value,(int,float)) or not math.isfinite(value) or not 0<=value<=100:raise ValueError('Humidity must be finite and between 0 and 100')
    return float(value)
def stamp(value):return value.astimezone(UTC).strftime('%Y-%m-%d %H:%M:%S')
def normalized(raw,now=None):
    now=now or dt.datetime.now(UTC)
    if raw.get('utc_offset_seconds')!=0 or raw.get('timezone') not in ['GMT','UTC']:raise ValueError('Provider timezone must be UTC')
    lat=raw.get('latitude');lon=raw.get('longitude')
    if not isinstance(lat,(int,float)) or not isinstance(lon,(int,float)) or abs(lat-40.264070)>.1 or abs(lon+76.795410)>.1:raise ValueError('Weather coordinates do not match warehouse')
    if raw.get('current_units',{}).get('relative_humidity_2m')!='%':raise ValueError('Expected humidity percent')
    current=raw['current'];observed=utc(current['time']+'Z' if not current['time'].endswith('Z') else current['time'])
    age=(now-observed).total_seconds()
    if age>7200 or age < -900:raise ValueError('Stale or future weather observation')
    humidity=number(current['relative_humidity_2m'])
    times=raw['hourly']['time'];values=raw['hourly']['relative_humidity_2m']
    if len(times)!=len(values) or not times:raise ValueError('Hourly arrays differ or are empty')
    if raw.get('hourly_units',{}).get('relative_humidity_2m')!='%':raise ValueError('Expected forecast humidity percent')
    future=[]
    for time,value in zip(times,values):
        parsed=utc(time+'Z' if not time.endswith('Z') else time)
        if observed<=parsed<=observed+dt.timedelta(hours=24):future.append((number(value),parsed))
    if len(future)<12:raise ValueError('Incomplete forecast window')
    peak,peak_at=max(future,key=lambda x:x[0])
    content={'observed':stamp(observed),'humidity':humidity,'forecastMax':peak,'forecastPeakAt':stamp(peak_at)}
    digest=hashlib.sha256(json.dumps(content,sort_keys=True).encode()).hexdigest()
    return {**content,'fetchedAt':stamp(now),'hash':digest,'uid':'open-meteo:LOC-WARE-001:'+observed.strftime('%Y%m%dT%H%M%SZ'),'risk':max(humidity,peak)>=THRESHOLD}
def ingest(raw,now=None):
    x=normalized(raw,now)
    newest=list(iris.sql.exec('SELECT TOP 1 observedAt FROM CrunchCo.WeatherObservation ORDER BY observedAt DESC,ID DESC'))
    if newest and str(newest[0][0])>x['observed']:raise ValueError('Observation is older than the latest stored provider time')
    revisions=list(iris.sql.exec('SELECT uid,payloadHash FROM CrunchCo.WeatherObservation WHERE observedAt=? AND locationId=? ORDER BY ID DESC',x['observed'],'LOC-WARE-001'))
    if revisions and revisions[0][1]==x['hash']:
        return {'ok':True,'inserted':False,'observationId':revisions[0][0],'risk':x['risk']}
    # Public forecast providers can revise values at the same observation time.
    # Append revisions so the prior source content remains auditable.
    if revisions:x['uid']+=':r'+str(len(revisions)+1)
    issue_id='CRUNCHCO-HUMIDITY-LOC-WARE-001'
    iris.execute('tstart')
    try:
        obj=iris.cls('CrunchCo.WeatherObservation')._New()
        for key,value in {'uid':x['uid'],'locationId':'LOC-WARE-001','observedAt':x['observed'],'fetchedAt':x['fetchedAt'],'humidity':x['humidity'],'forecastMax':x['forecastMax'],'forecastPeakAt':x['forecastPeakAt'],'source':'Open-Meteo','sourceURL':'https://open-meteo.com/en/docs','payloadHash':x['hash'],'threshold':THRESHOLD,'risk':int(x['risk'])}.items():setattr(obj,key,value)
        iris.check_status(obj._Save())
        ids=list(iris.sql.exec('SELECT ID FROM SC_Data.Issue WHERE uid=?',issue_id))
        issue=iris.cls('SC.Data.Issue')._OpenId(ids[0][0]) if ids else None
        if x['risk']:
            issue=iris.cls('SC.Data.Issue')._New() if issue is None else issue
            issue.uid=issue_id;issue.impactedObjectType='Location';issue.impactedObjectId='LOC-WARE-001'
            issue.issueCategory='Humidity';issue.triggerType='externalEvent';issue.triggerObjectId=x['uid']
            issue.source='CrunchCo Open-Meteo integration';issue.severity=2;issue.urgency=2;issue.status='open'
            issue.description='High outdoor humidity risk: current '+str(x['humidity'])+'%; next 24h peak '+str(x['forecastMax'])+'%. Inspect warehouse humidity and vulnerable stock.'
            issue.issueData=json.dumps({'observationId':x['uid'],'threshold':THRESHOLD,'currentHumidity':x['humidity'],'forecastMax':x['forecastMax'],'forecastPeakAt':x['forecastPeakAt'],'meaning':'outdoor model proxy; not an indoor sensor reading'})
            iris.check_status(issue._Save())
        elif issue is not None and issue.status!='closed':
            issue.status='closed';issue.resolutionNote='Latest current and next-24-hour forecast humidity are below the configured threshold.';issue.closeTime=x['fetchedAt'];iris.check_status(issue._Save())
        iris.execute('tcommit')
    except:
        iris.execute('trollback');raise
    return {'ok':True,'inserted':True,'observationId':x['uid'],'risk':x['risk'],'issueId':issue_id if x['risk'] else None}
def latest(now=None):
    now=now or dt.datetime.now(UTC)
    columns=['uid','observedAt','fetchedAt','humidity','forecastMax','forecastPeakAt','source','sourceURL','threshold','risk']
    rows=list(iris.sql.exec('SELECT TOP 1 '+','.join(columns)+' FROM CrunchCo.WeatherObservation ORDER BY observedAt DESC,ID DESC'))
    issues=[{'issueId':r[0],'status':r[1],'description':r[2],'severity':r[3],'observationId':r[4]} for r in iris.sql.exec("SELECT uid,status,description,severity,triggerObjectId FROM SC_Data.Issue WHERE uid='CRUNCHCO-HUMIDITY-LOC-WARE-001'")]
    if not rows:return {'available':False,'state':'unavailable','message':'No weather observations have been ingested.','issues':issues}
    record=dict(zip(columns,rows[0]))
    for key in ['observedAt','fetchedAt','forecastPeakAt']:record[key]=str(record[key]).replace(' ','T')+'Z'
    age=(now-utc(record['observedAt'])).total_seconds()
    return {'available':True,'state':'stale' if age>7200 else ('high' if record['risk'] else 'normal'),'ageSeconds':max(0,age),'observation':record,'issues':issues,'basis':'Outdoor weather model at warehouse coordinates, not an indoor humidity sensor.'}
