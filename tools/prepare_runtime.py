import pathlib,shutil
root=pathlib.Path(__file__).resolve().parents[1]
(root/'work/evidence').mkdir(parents=True,exist_ok=True)
(root/'runtime/external').mkdir(parents=True,exist_ok=True)
gateway=root/'runtime/webgateway';gateway.mkdir(parents=True,exist_ok=True)
for name in ['CSP.conf','CSP.ini']:
    target=gateway/name
    if not target.exists():shutil.copyfile(root/'config/gateway'/name,target)
print('Runtime directories prepared; existing runtime files preserved.')
