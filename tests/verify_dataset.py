#!/usr/bin/env python3
"""Exercise setup's integrity and failure boundaries using the just-downloaded public data."""
import argparse,json,pathlib,shutil,sys,tempfile,hashlib
ROOT=pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'))
from dataset_source import load_manifest,verify_directory
from prepare_dataset import prepare

def main():
    parser=argparse.ArgumentParser();parser.add_argument('--dataset-dir',type=pathlib.Path,default=ROOT/'work/dataset');args=parser.parse_args()
    manifest=load_manifest(ROOT);source=args.dataset_dir.resolve();verify_directory(source,manifest);checks=[]
    with tempfile.TemporaryDirectory(prefix='crunchco-dataset-check-') as temp:
        temp=pathlib.Path(temp)
        def root(name):
            dest=temp/name;dest.mkdir();shutil.copyfile(ROOT/'official-manifest.json',dest/'official-manifest.json');return dest
        offline=root('offline');result=prepare(offline,source,lambda *_:(_ for _ in ()).throw(AssertionError('offline attempted network')))
        assert result['downloadedFiles']==0;verify_directory(offline/'work/dataset',manifest);checks.append('explicit offline input validates all files without network')
        assert prepare(offline)['downloadedFiles']==0;checks.append('existing verified directory is reused without downloads')
        broken=temp/'broken';shutil.copytree(source,broken);file=broken/manifest['files'][0]['name'];file.write_bytes(file.read_bytes()+b'\n')
        target=root('bad-offline')
        try:prepare(target,broken)
        except ValueError:pass
        else:raise AssertionError('changed content accepted')
        assert not (target/'work/dataset').exists();checks.append('changed source content rejected before publishing dataset')
        (broken/manifest['files'][1]['name']).unlink()
        try:verify_directory(broken,manifest)
        except ValueError:pass
        else:raise AssertionError('missing source accepted')
        checks.append('missing source file rejected')
        damaged=offline/'work/dataset'/manifest['files'][0]['name'];damaged.write_bytes(b'tampered');before=damaged.read_bytes()
        try:prepare(offline)
        except ValueError:pass
        else:raise AssertionError('changed existing dataset accepted')
        assert damaged.read_bytes()==before;checks.append('invalid existing dataset is preserved and blocks setup')
        failed=root('failed-network')
        def bad_fetch(remote,dest):
            dest.write_bytes(b'partial response');raise RuntimeError('simulated network interruption')
        try:prepare(failed,fetcher=bad_fetch)
        except RuntimeError:pass
        else:raise AssertionError('network failure accepted')
        assert not (failed/'work/dataset').exists() and not list((failed/'work').glob('.dataset-*'))
        checks.append('interrupted downloads publish no partial directory')
        success=root('download-path')
        def public_fixture_fetch(remote,dest):shutil.copyfile(source/pathlib.Path(remote).name,dest)
        result=prepare(success,fetcher=public_fixture_fetch)
        assert result['downloadedFiles']==18;verify_directory(success/'work/dataset',manifest)
        checks.append('download staging publishes only complete verified data and license')
    report={'status':'passed','scope':'dataset setup integrity; real network download recorded separately','checks':checks}
    out=ROOT/'work/evidence';out.mkdir(parents=True,exist_ok=True);(out/'dataset-tests.json').write_text(json.dumps(report,indent=2));print(json.dumps(report))
if __name__=='__main__':main()
