import os,iris,json,pathlib
evidence=pathlib.Path(os.environ.get('CRUNCHCO_EVIDENCE_DIR','/state/evidence')); evidence.mkdir(exist_ok=True)
rows=list(iris.sql.exec("SELECT TABLE_NAME,COLUMN_NAME,DATA_TYPE,IS_NULLABLE,NUMERIC_PRECISION,NUMERIC_SCALE FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA='SC_Data' ORDER BY TABLE_NAME,ORDINAL_POSITION"))
(evidence/'schema.json').write_text(json.dumps(rows,indent=2,default=str))
print('schema columns',len(rows))

