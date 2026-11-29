**English** | [中文](README.zh-CN.md)

# Database Design with Oracle SQL and MongoDB

Relational database work from requirements to queries: ER modelling, normalisation, Oracle schema design with constraints, SQL data manipulation and reporting, and converting relational data into MongoDB documents.

Coursework from Monash University **FIT2094 Databases** (Semester 1, 2026).

**Tech:** Oracle Database (SQL, SQL*Plus), Oracle SQL Developer Data Modeler, MongoDB (mongosh), draw.io

## Highlights

### 1. Council waste-collection database ([`Assignments/Ass1`](Assignments/Ass1))
A full design for a local-government waste-collection service: authorities, streets, properties, owners, RFID-tagged bins, trucks, service contracts and weighed collections.

- **Conceptual model:** ER diagram with documented assumptions ([`ca_conceptual.pdf`](Assignments/Ass1/ca_conceptual.pdf), [`ca_assumptions.pdf`](Assignments/Ass1/ca_assumptions.pdf)).
- **Normalisation:** source forms taken from UNF through 1NF and 2NF to 3NF ([`ca_normalisation.pdf`](Assignments/Ass1/ca_normalisation.pdf)).
- **Logical model:** built in SQL Developer Data Modeler ([`ca_logical.pdf`](Assignments/Ass1/ca_logical.pdf), [`ca_model/`](Assignments/Ass1/ca_model)).
- **Schema:** 14 tables ([`ca_schema.sql`](Assignments/Ass1/ca_schema.sql)), with:
  - composite primary keys, e.g. a street is identified by street ID + authority;
  - composite foreign keys that make a bin's type valid for its contract;
  - `CHECK` constraints for domain values (road surface, authority type, bin replacement reason);
  - `UNIQUE` constraints for natural keys (street number + street + authority).

### 2. BigRig Mover: trucking business ([`Assignments/Ass2/ass2-student`](Assignments/Ass2/ass2-student))
A freight business that manages employees, customer quotes, jobs, trucks and trailers.

| File | What it shows |
|---|---|
| [`T1-brm-schema.sql`](Assignments/Ass2/ass2-student/T1-brm-schema.sql) | DDL for employees, quotes and jobs: self-referencing manager FK, composite FK to truck–trailer combinations, `UNIQUE` and `CHECK` constraints |
| [`T2-brm-insert.sql`](Assignments/Ass2/ass2-student/T2-brm-insert.sql) | Test data for the scenario (customers, quotes, jobs) |
| [`T3-brm-dm.sql`](Assignments/Ass2/ass2-student/T3-brm-dm.sql) | Sequences, inserts that look up foreign keys by business data rather than hard-coded IDs, date/time arithmetic, updates, deletes, transaction control (`COMMIT`) |
| [`T4-brm-mods.sql`](Assignments/Ass2/ass2-student/T4-brm-mods.sql) | Schema evolution: `ALTER TABLE` with defaults and checks, backfilling existing rows, and a new truck-servicing sub-model (service, task list, associative task table) |
| [`T5-brm-select.sql`](Assignments/Ass2/ass2-student/T5-brm-select.sql) | Reporting queries: `GROUP BY`/`HAVING` against a scalar subquery, self-join with `LEFT OUTER JOIN`, correlated subqueries, nested aggregation (`AVG(COUNT(...))`), `CASE` categorisation, formatted output |
| [`T6-brm-json.sql`](Assignments/Ass2/ass2-student/T6-brm-json.sql) | Oracle → JSON: `JSON_OBJECT`, `JSON_ARRAYAGG` and `FORMAT JSON` build one nested document per customer, with conditional aggregation for paid/unpaid totals |
| [`T6-brm-mongo.mongodb.js`](Assignments/Ass2/ass2-student/T6-brm-mongo.mongodb.js) | MongoDB: load the generated documents, query with regex and nested-field filters, `$inc` / `$set` / `$push` updates on embedded arrays |

### 3. Weekly applied exercises ([`Applied/`](Applied))
Weekly practice covering ER modelling, relational algebra, normalisation, DDL/DML, SQL from basic to advanced, and MongoDB.

## How to run

Oracle (SQL Developer or SQL*Plus). First run the base BigRig Mover schema and data supplied by the teaching team (not included here, because it is Monash copyright). Then run these in order:
```sql
@Assignments/Ass2/ass2-student/T1-brm-schema.sql
@Assignments/Ass2/ass2-student/T2-brm-insert.sql
@Assignments/Ass2/ass2-student/T3-brm-dm.sql
@Assignments/Ass2/ass2-student/T4-brm-mods.sql
@Assignments/Ass2/ass2-student/T5-brm-select.sql
```

MongoDB (`mongosh`, or the VS Code MongoDB extension for `.mongodb.js` files):
```
mongosh "<your connection string>" --file Assignments/Ass2/ass2-student/T6-brm-mongo.mongodb.js
```
The script uses a database named `lden0031` and a `customer` collection. Change the `use(...)` line to use another database.

## Repository layout

```
Assignments/   two major design and SQL assignments
Applied/       weekly applied-class exercises (App01–App12)
Workshop/      workshop placeholders
SYSTEMTYPES/   SQL Developer Data Modeler settings used by the models
```

Shared for portfolio purposes. Starter files and scenarios provided by the Monash FIT2094 teaching team remain their copyright.
