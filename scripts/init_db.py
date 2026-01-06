import sqlite3, pathlib

db = pathlib.Path("data/mining_env.db")
db.parent.mkdir(exist_ok=True)

conn = sqlite3.connect(db)
conn.executescript(pathlib.Path("database/schema.sql").read_text())
conn.executescript(pathlib.Path("database/seed.sql").read_text())
conn.commit()
conn.close()

print("Database initialized")