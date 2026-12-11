#!/usr/bin/env python3
"""Download fixed official files or stage an explicitly supplied verified offline copy."""
import argparse,concurrent.futures,datetime,json,pathlib,shutil,subprocess,tempfile,uuid
from dataset_source import load_manifest,verify_directory,REPOSITORY,COMMIT
ROOT=pathlib.Path(__file__).resolve().parents[1]
BASE='https://raw.githubusercontent.com/'+REPOSITORY+'/'+COMMIT+'/'

def fetch(remote_path,destination):
    subprocess.run(['curl','--fail','--silent','--show-error','--location','--proto','=https','--proto-redir','=https','--tlsv1.2',
                    '--connect-timeout','15','--max-time','45','--retry','2','--retry-delay','1',
                    '--output',str(destination),BASE+remote_path],check=True)

def prepare(root=ROOT,offline=None,fetcher=fetch):
    root=pathlib.Path(root);manifest=load_manifest(root);work=root/'work';work.mkdir(exist_ok=True)
    destination=work/'dataset'
    # Always validate an explicit offline source, even if a valid local copy exists.
    if offline is not None:
        offline=pathlib.Path(offline).expanduser().resolve();verify_directory(offline,manifest)
    if destination.exists():
        checked=verify_directory(destination,manifest)
        return {'mode':'verified existing local directory','downloadedFiles':0,'files':checked}
    with tempfile.TemporaryDirectory(prefix='.dataset-',dir=work) as temporary:
        stage=pathlib.Path(temporary)/'verified';stage.mkdir()
        if offline is not None:
            for entry in manifest['files']:shutil.copyfile(offline/entry['name'],stage/entry['name'])
            shutil.copyfile(offline/'LICENSE',stage/'LICENSE')
            mode='explicit verified offline directory';downloaded=0
        else:
            jobs=[('dataset/'+entry['name'],stage/entry['name']) for entry in manifest['files']]+[('LICENSE',stage/'LICENSE')]
            with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
                futures=[pool.submit(fetcher,remote,path) for remote,path in jobs]
                for future in futures:future.result()
            mode='fixed commit HTTPS download';downloaded=len(jobs)
        checked=verify_directory(stage,manifest)
        # Publish a complete, verified directory only. Existing data is never replaced.
        if destination.exists():raise ValueError('Dataset directory appeared during preparation; retry after checking it')
        stage.rename(destination)
    return {'mode':mode,'downloadedFiles':downloaded,'files':checked}

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--dataset-dir',type=pathlib.Path,help='Offline directory containing all 17 pinned CSVs and LICENSE. Source is never modified.')
    args=parser.parse_args();evidence=ROOT/'work/evidence';evidence.mkdir(parents=True,exist_ok=True)
    report={'runId':str(uuid.uuid4()),'at':datetime.datetime.now(datetime.timezone.utc).isoformat(),'repository':REPOSITORY,'commit':COMMIT,'destination':'work/dataset','sourceKind':'offline' if args.dataset_dir else 'download-or-verified-local'}
    try:
        report.update(prepare(offline=args.dataset_dir),status='passed')
    except Exception as exc:
        report.update(status='failed',error=str(exc))
        (evidence/'dataset-preparation.json').write_text(json.dumps(report,indent=2))
        raise SystemExit('Dataset preparation failed; Docker startup/import not attempted: '+str(exc))
    (evidence/'dataset-preparation.json').write_text(json.dumps(report,indent=2))
    print(json.dumps({'status':report['status'],'mode':report['mode'],'commit':COMMIT,'downloadedFiles':report['downloadedFiles'],'verifiedCsvFiles':17,'verifiedRows':sum(f.get('rows',0) for f in report['files'])}))
if __name__=='__main__':main()
