# Contributing to FAHS

Thanks for helping. This project is early, so small, clear contributions are
the most useful.

## Ground rules

- **Never commit real patient, clinic or staff data.** Use synthetic data only.
  Pull requests that include real data will be closed.
- Keep SQL portable (SQLite and PostgreSQL).
- Be kind in issues and reviews.

## How to contribute

1. Open an issue describing the change, or pick one labelled `good first issue`.
2. Fork, create a branch, make a focused change.
3. Run `python demo.py` and make sure it still works.
4. Open a pull request that explains what and why.

## Plan

| Phase | Goal |
| --- | --- |
| 1 | Stabilise the schema; add migrations and constraints tests |
| 2 | REST API with consent checks and audit logging |
| 3 | FHIR mapping and import/export |
| 4 | Arabic and English localisation, pilot with a small clinic using synthetic data first |

## Good first issues

- Add a `medications` reference table and link prescriptions to it
- Add lab results (`lab_results` table) linked to visits
- Write tests for the consent view (revoked consent must hide visits)
- Translate field descriptions in the README to Arabic
