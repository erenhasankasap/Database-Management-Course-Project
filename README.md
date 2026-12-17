# Smart Healthcare Database Management System

Yıldız Technical University · Mathematical Engineering · MTM2522 Data Management and File Structures · Spring 2026

A MySQL 8.0 database for a hospital network. The schema connects 16 tables through 17 foreign keys. An appointment links a patient to a doctor and provides the reference for prescriptions, lab results, and billing.

[Open the MySQL Workbench model](diagrams/EER%20Diagram.mwb) · [Schema](sql/01_create_tables.sql) · [Sample data](sql/02_insert_data.sql)

## How the tables connect

Each arrow points from a table containing a foreign key to the referenced table. The first diagram covers people, facilities, and specialties.

```mermaid
flowchart TD
    Admin --> Users
    Patients --> Users
    Doctors --> Users
    Doctors --> Departments
    Departments --> Hospitals
    DoctorSpecialty --> Doctors
    DoctorSpecialty --> Specialty
    Insurance --> Patients
    PatientPhone --> Patients
    HospitalPhone --> Hospitals
    DoctorPhone --> Doctors
```

The second diagram follows a visit through the clinical and billing records.

```mermaid
flowchart TD
    Prescriptions --> Appointments
    LabResults --> Appointments
    Billing --> Appointments
    Billing --> Hospitals
    Appointments --> Doctors
    Appointments --> Patients
```

## Run locally

> **Warning:** The schema script drops existing project tables in `mydb`. Use a fresh, disposable MySQL 8.0 instance.

1. Open the Workbench model to explore the full EER diagram.
2. In the disposable instance, run [01_create_tables.sql](sql/01_create_tables.sql), then [02_insert_data.sql](sql/02_insert_data.sql).
3. Verify the structure with the query below. Expect 16 base tables and 17 foreign keys on a clean instance.

```sql
SELECT
  (SELECT COUNT(*) FROM information_schema.tables
   WHERE table_schema = 'mydb' AND table_type = 'BASE TABLE') AS base_tables,
  (SELECT COUNT(*) FROM information_schema.referential_constraints
   WHERE constraint_schema = 'mydb') AS foreign_keys;
```

## Author

Eren Hasan Kasap
