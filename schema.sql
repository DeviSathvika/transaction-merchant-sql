PRAGMA foreign_keys = ON;
CREATE TABLE merchants (merchant_id INTEGER PRIMARY KEY, name TEXT NOT NULL, category TEXT NOT NULL);
CREATE TABLE txns (txn_id INTEGER PRIMARY KEY, merchant_id INTEGER NOT NULL REFERENCES merchants(merchant_id), amount INTEGER NOT NULL CHECK(amount >= 0), txn_date TEXT NOT NULL, status TEXT CHECK(status IN ('SUCCESS','FAILED','PENDING')));
