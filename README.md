# Smart Healthcare | PostgreSQL

I designed an 18-table relational database for a hospital network as an individual university project. It connects appointments to prescriptions, laboratory results, insurance and billing.

## Run the demo

Use PostgreSQL with the command-line tools installed. From the repository root, create a fresh database and run these commands in order. Stop if any command fails.

```sh
createdb smart_healthcare_demo
psql -X -v ON_ERROR_STOP=1 -d smart_healthcare_demo -f setup.sql
psql -X -v ON_ERROR_STOP=1 -d smart_healthcare_demo -f queries.sql
```

[setup.sql](setup.sql) creates all 18 tables, inserts sample records and defines eight indexes in one transaction. Run it once in an empty database. It does not drop existing tables. The sample identities and password hashes are placeholders.

## Explore the data

[queries.sql](queries.sql) contains ten reports using joins, grouping, HAVING and subqueries. With the supplied data, check these results.

| Query | Expected result |
| --- | --- |
| 2 · Patients without appointments | No rows because every sample patient has an appointment |
| 4 · Appointment counts | 3 completed, 2 scheduled and 1 cancelled |
| 7 · Unpaid balances | Patients 1, 2 and 5 owe 0, 600 and 1,800 respectively |

## Design decisions

- Two composite unique constraints prevent a doctor or patient from being booked twice at the same date and time.
- Prescriptions reference appointments so they do not repeat patient and doctor identifiers.
- A billing constraint prevents the paid amount from exceeding the total.
- B-tree indexes support date ranges. Hash indexes demonstrate equality lookups.

See the [relational model](schema.md) for keys and relationships. The [appointment definition](appointment.sql) and [index statements](indexes.sql) are reference excerpts already included in the setup script. Skip them when running the demo.
