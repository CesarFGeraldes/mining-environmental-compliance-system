PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS locations (
    location_id INTEGER PRIMARY KEY AUTOINCREMENT,
    code TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    location_type TEXT CHECK (location_type IN ('water','soil','air')),
    created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS samples (
    sample_id INTEGER PRIMARY KEY AUTOINCREMENT,
    location_id INTEGER NOT NULL,
    sample_code TEXT NOT NULL UNIQUE,
    sample_type TEXT CHECK (sample_type IN ('water','soil','air')),
    collected_at TEXT NOT NULL,
    status TEXT CHECK (status IN ('registered','validated','reported')) DEFAULT 'registered',
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(location_id) REFERENCES locations(location_id)
);

CREATE TABLE IF NOT EXISTS parameters (
    parameter_id INTEGER PRIMARY KEY AUTOINCREMENT,
    code TEXT NOT NULL UNIQUE,
    name TEXT NOT NULL,
    unit TEXT NOT NULL,
    min_value REAL,
    max_value REAL
);

CREATE TABLE IF NOT EXISTS results (
    result_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sample_id INTEGER NOT NULL,
    parameter_id INTEGER NOT NULL,
    value REAL NOT NULL,
    unit TEXT NOT NULL,
    is_nonconformity INTEGER DEFAULT 0,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(sample_id, parameter_id),
    FOREIGN KEY(sample_id) REFERENCES samples(sample_id),
    FOREIGN KEY(parameter_id) REFERENCES parameters(parameter_id)
);

CREATE TABLE IF NOT EXISTS events (
    event_id INTEGER PRIMARY KEY AUTOINCREMENT,
    entity_type TEXT,
    entity_id INTEGER,
    event_type TEXT,
    event_at TEXT DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE VIEW IF NOT EXISTS v_results_context AS
SELECT s.sample_code, p.code AS parameter_code, r.value, r.unit, r.is_nonconformity
FROM results r
JOIN samples s ON s.sample_id = r.sample_id
JOIN parameters p ON p.parameter_id = r.parameter_id;