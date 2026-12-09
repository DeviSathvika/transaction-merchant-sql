import sqlite3
from pathlib import Path
root = Path(__file__).resolve().parent
with sqlite3.connect(':memory:') as db:
    for file in ('schema.sql','data.sql'):
        db.executescript((root/file).read_text())
    for query in (root/'analysis.sql').read_text().split(';'):
        if query.strip():
            cursor=db.execute(query)
            print(query.strip().splitlines()[0])
            print([c[0] for c in cursor.description])
            for row in cursor: print(row)
            print()
