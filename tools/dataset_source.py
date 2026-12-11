"""Pinned public fixture integrity checks shared by setup and import."""
import csv,hashlib,json,pathlib
REPOSITORY='isc-chlangle/sc-developer-contest-setup'
COMMIT='90f15b90705043aab2cd79092db925acc3604a62'
def load_manifest(root):
    manifest=json.loads((pathlib.Path(root)/'official-manifest.json').read_text())
    if manifest['repository']!=REPOSITORY or manifest['commit']!=COMMIT:
        raise ValueError('Official repository or fixed commit differs')
    files=manifest['files']
    names=[entry['name'] for entry in files]
    if len(files)!=17 or len(set(names))!=17 or any(pathlib.Path(n).name!=n or not n.endswith('.csv') for n in names):
        raise ValueError('Expected exactly 17 distinct safe CSV filenames')
    return manifest

def check_bytes(data,entry,name):
    if hashlib.sha256(data).hexdigest()!=entry['sha256']:
        raise ValueError('SHA-256 mismatch: '+name)
    git_blob=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()
    if git_blob!=entry['git_blob']:raise ValueError('Git blob mismatch: '+name)
    return {'name':name,'sha256':entry['sha256'],'git_blob':git_blob,'bytes':len(data)}

def verify_directory(directory,manifest):
    directory=pathlib.Path(directory)
    expected={entry['name'] for entry in manifest['files']}
    if {p.name for p in directory.glob('*.csv')}!=expected:
        raise ValueError('Missing or unexpected CSV file in dataset directory')
    checked=[]
    for entry in manifest['files']:
        path=directory/entry['name'];item=check_bytes(path.read_bytes(),entry,entry['name'])
        with path.open(encoding='utf-8',newline='') as f:
            rows=sum(1 for _ in csv.DictReader(f))
        if rows!=entry['rows']:raise ValueError('CSV row count mismatch: '+entry['name'])
        item['rows']=rows;checked.append(item)
    checked.append(check_bytes((directory/'LICENSE').read_bytes(),manifest['license'],'LICENSE'))
    return checked
