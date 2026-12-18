# Smart Healthcare | PostgreSQL

Individual database design project for a hospital network. The [18-table model](schema.md) links appointments, prescriptions, tests, insurance and billing.

## Design decisions

- The [appointment table](appointment.sql) uses two composite unique constraints. Each time slot can be booked only once per doctor and once per patient.
- Prescriptions reference appointments. This avoids repeating patient and doctor identifiers on every prescription.
- [Index definitions](indexes.sql) cover date ranges and equality lookups. The hash indexes illustrate an alternative to B-tree lookups. No speedup is assumed.

## Query guide

The [ten reporting queries](queries.sql) include finding patients with no appointments using a left join, filtering grouped counts with HAVING, and calculating outstanding balances by patient. Query 7 sums the difference between total and paid amounts across each patient's bills.

These are extracts from my coursework report. Running them requires the full database schema and sample data, which are not included here.
