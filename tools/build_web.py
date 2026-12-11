import pathlib
root=pathlib.Path(__file__).resolve().parents[1]
for html,classname in [('warehouse.html','Warehouse'),('acceptance.html','FullAcceptance')]:
    source=(root/'web'/html).read_text()
    header='Class CrunchCo.'+classname+' Extends %CSP.Page\n{\nParameter CONTENTTYPE = "text/html";\nParameter CHARSET = "utf-8";\nClassMethod OnPreHTTP() As %Boolean\n{\n do %response.SetHeader("Cache-Control","no-store")\n quit 1\n}\nClassMethod OnPage() As %Status\n{\n'
    body='\n'.join(' write "'+line.replace('"','""')+'",!' for line in source.splitlines())
    (root/'src'/(classname+'.cls')).write_text(header+body+'\n quit 1\n}\n}\n')
