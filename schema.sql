-- FAHS core schema: one portable health record shared across providers.
-- Written in plain SQL that runs on SQLite and is easy to port to PostgreSQL.
-- Dates and timestamps are ISO 8601 text. IDs are text (UUID or ULID recommended).

PRAGMA foreign_keys = ON;

CREATE TABLE patients (
    id              TEXT PRIMARY KEY,
    national_id_hash TEXT UNIQUE,            -- salted hash only, never the raw national ID
    full_name       TEXT NOT NULL,
    sex             TEXT CHECK (sex IN ('female', 'male', 'other', 'unknown')) DEFAULT 'unknown',
    date_of_birth   TEXT,
    phone           TEXT,
    blood_type      TEXT CHECK (blood_type IN ('A+','A-','B+','B-','AB+','AB-','O+','O-')),
    created_at      TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE facilities (
    id          TEXT PRIMARY KEY,
    name        TEXT NOT NULL,
    kind        TEXT NOT NULL CHECK (kind IN ('clinic', 'hospital', 'lab', 'pharmacy', 'imaging')),
    city        TEXT,
    created_at  TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE providers (
    id           TEXT PRIMARY KEY,
    full_name    TEXT NOT NULL,
    specialty    TEXT NOT NULL,
    license_no   TEXT UNIQUE,
    facility_id  TEXT REFERENCES facilities(id),
    active       INTEGER NOT NULL DEFAULT 1 CHECK (active IN (0, 1))
);

CREATE TABLE visits (
    id            TEXT PRIMARY KEY,
    patient_id    TEXT NOT NULL REFERENCES patients(id),
    provider_id   TEXT NOT NULL REFERENCES providers(id),
    facility_id   TEXT REFERENCES facilities(id),
    visit_date    TEXT NOT NULL,
    visit_type    TEXT NOT NULL CHECK (visit_type IN ('consultation', 'follow_up', 'procedure', 'emergency', 'lab', 'imaging')),
    chief_complaint TEXT,
    notes         TEXT,
    created_at    TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE diagnoses (
    id          TEXT PRIMARY KEY,
    visit_id    TEXT NOT NULL REFERENCES visits(id) ON DELETE CASCADE,
    icd10_code  TEXT NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE prescriptions (
    id          TEXT PRIMARY KEY,
    visit_id    TEXT NOT NULL REFERENCES visits(id) ON DELETE CASCADE,
    drug_name   TEXT NOT NULL,
    dose        TEXT,
    frequency   TEXT,
    duration_days INTEGER CHECK (duration_days IS NULL OR duration_days > 0)
);

CREATE TABLE allergies (
    id          TEXT PRIMARY KEY,
    patient_id  TEXT NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
    substance   TEXT NOT NULL,
    reaction    TEXT,
    severity    TEXT CHECK (severity IN ('mild', 'moderate', 'severe'))
);

-- Patient consent controls which provider may read the record.
CREATE TABLE consents (
    id          TEXT PRIMARY KEY,
    patient_id  TEXT NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
    provider_id TEXT NOT NULL REFERENCES providers(id),
    granted_at  TEXT NOT NULL,
    revoked_at  TEXT,
    UNIQUE (patient_id, provider_id, granted_at)
);

-- Every read or write of a record is logged.
CREATE TABLE access_log (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    provider_id TEXT NOT NULL REFERENCES providers(id),
    patient_id  TEXT NOT NULL REFERENCES patients(id),
    action      TEXT NOT NULL CHECK (action IN ('read', 'create', 'update')),
    at          TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE INDEX idx_visits_patient  ON visits(patient_id, visit_date);
CREATE INDEX idx_visits_provider ON visits(provider_id);
CREATE INDEX idx_consents_active ON consents(patient_id, provider_id) WHERE revoked_at IS NULL;

-- Records a provider may see: only patients with an active consent.
CREATE VIEW provider_visible_visits AS
SELECT c.provider_id AS viewer_id, v.*
FROM visits v
JOIN consents c ON c.patient_id = v.patient_id AND c.revoked_at IS NULL;
