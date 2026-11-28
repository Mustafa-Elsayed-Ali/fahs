# FAHS

FAHS is an open-source starting point for a shared digital health record: one
patient record that several providers (clinics, hospitals, labs, pharmacies)
can read and write, with the patient in control of who sees it.

The problem it targets: in many places a patient's history is split across
paper files and unconnected systems, so each provider starts from zero. FAHS
defines a small, portable data model and the rules around it, so anyone can
build on it.

**Status: early. This repository contains the data model, synthetic sample data
and a runnable demo. There is no server or UI yet.**

## What is here

| File | Purpose |
| --- | --- |
| `schema.sql` | Core schema: patients, providers, facilities, visits, diagnoses, prescriptions, allergies, consents, access log |
| `sample_data.sql` | Synthetic records for development and tests |
| `demo.py` | Loads both into SQLite and runs example queries |
| `CONTRIBUTING.md` | How to help, and the roadmap |
| `LICENSE` | MIT |

## Quick start

Requires Python 3 only.

```bash
git clone https://github.com/Mustafa-Elsayed-Ali/fahs.git
cd fahs
python demo.py
```

## Design principles

1. **Patient consent first.** A provider sees a patient's visits only while an
   active row exists in `consents`. Revoking sets `revoked_at`.
2. **Everything is auditable.** Reads and writes go to `access_log`.
3. **Minimal sensitive data.** National IDs are stored only as salted hashes.
4. **Portable.** Plain SQL, no vendor features. Diagnoses use ICD-10 codes.
5. **No real patient data in this repository, ever.** Use only the synthetic
   data in `sample_data.sql`.

## Data model

```
facilities 1--* providers 1--* visits *--1 patients
visits 1--* diagnoses
visits 1--* prescriptions
patients 1--* allergies
patients *--* providers   (through consents)
```

## Roadmap

- Access API (REST) enforcing consent and writing the audit log
- Migrations and a PostgreSQL profile
- Mapping to HL7 FHIR resources (Patient, Practitioner, Encounter)
- Arabic and English field labels
- Tests and CI

## Not medical advice or a certified system

This is a research and engineering starting point. Do not use it to store real
patient data without a security review and compliance with the health-data
laws that apply to you.

## License

MIT, see `LICENSE`. Copyright (c) 2026 Mustafa Elsayed.
