-- SYNTHETIC DATA ONLY. All names, IDs and numbers below are invented.
-- Any resemblance to a real person or facility is accidental.

INSERT INTO facilities (id, name, kind, city) VALUES
 ('f1', 'Demo Family Clinic', 'clinic', 'Cairo'),
 ('f2', 'Demo General Hospital', 'hospital', 'Giza'),
 ('f3', 'Demo Lab', 'lab', 'Cairo');

INSERT INTO providers (id, full_name, specialty, license_no, facility_id) VALUES
 ('p1', 'Dr. Sample One', 'family medicine', 'LIC-0001', 'f1'),
 ('p2', 'Dr. Sample Two', 'cardiology', 'LIC-0002', 'f2'),
 ('p3', 'Dr. Sample Three', 'pathology', 'LIC-0003', 'f3');

INSERT INTO patients (id, national_id_hash, full_name, sex, date_of_birth, phone, blood_type) VALUES
 ('pt1', 'hash-demo-1', 'Test Patient A', 'female', '1985-04-12', '+20-000-000-0001', 'O+'),
 ('pt2', 'hash-demo-2', 'Test Patient B', 'male',   '1972-09-30', '+20-000-000-0002', 'A-'),
 ('pt3', 'hash-demo-3', 'Test Patient C', 'female', '2001-01-05', '+20-000-000-0003', 'B+');

INSERT INTO allergies (id, patient_id, substance, reaction, severity) VALUES
 ('a1', 'pt1', 'penicillin', 'rash', 'moderate'),
 ('a2', 'pt2', 'latex', 'hives', 'mild');

INSERT INTO consents (id, patient_id, provider_id, granted_at, revoked_at) VALUES
 ('c1', 'pt1', 'p1', '2026-01-10', NULL),
 ('c2', 'pt1', 'p2', '2026-02-01', NULL),
 ('c3', 'pt2', 'p1', '2026-01-15', NULL),
 ('c4', 'pt2', 'p2', '2026-01-15', '2026-03-01'),
 ('c5', 'pt3', 'p1', '2026-02-20', NULL);

INSERT INTO visits (id, patient_id, provider_id, facility_id, visit_date, visit_type, chief_complaint, notes) VALUES
 ('v1', 'pt1', 'p1', 'f1', '2026-01-10', 'consultation', 'persistent cough', 'Synthetic note.'),
 ('v2', 'pt1', 'p2', 'f2', '2026-02-01', 'consultation', 'chest tightness', 'Synthetic note.'),
 ('v3', 'pt2', 'p1', 'f1', '2026-01-15', 'follow_up',    'blood pressure check', 'Synthetic note.'),
 ('v4', 'pt3', 'p1', 'f1', '2026-02-20', 'consultation', 'sore throat', 'Synthetic note.'),
 ('v5', 'pt1', 'p3', 'f3', '2026-02-05', 'lab',          'routine bloods', 'Synthetic note.');

INSERT INTO diagnoses (id, visit_id, icd10_code, description) VALUES
 ('d1', 'v1', 'J20.9', 'Acute bronchitis, unspecified'),
 ('d2', 'v3', 'I10',   'Essential hypertension'),
 ('d3', 'v4', 'J02.9', 'Acute pharyngitis, unspecified');

INSERT INTO prescriptions (id, visit_id, drug_name, dose, frequency, duration_days) VALUES
 ('rx1', 'v1', 'demo antitussive', '500 mg', 'twice daily', 7),
 ('rx2', 'v3', 'demo antihypertensive', '5 mg', 'once daily', 30);
