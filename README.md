# Medibase — Hospital Information & Healthcare Database 🏥

[![Database](https://img.shields.io/badge/RDBMS-MySQL%20%7C%20MariaDB-blue?style=flat-square&logo=mysql&logoColor=white)](https://www.mysql.com/)
[![Schema](https://img.shields.io/badge/Schema-3NF%20Normalized-green?style=flat-square)]()
[![Tool](https://img.shields.io/badge/Tool-phpMyAdmin-orange?style=flat-square&logo=phpmyadmin&logoColor=white)](https://www.phpmyadmin.net/)
[![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)](LICENSE)

A relational database management system (RDBMS) schema designed to support hospital operations, patient health records, clinical diagnostic reports, staff assignments, and medical inventory tracking.

---

## 🏛️ Database Entities & Schema

```mermaid
erDiagram
    PATIENT ||--o{ MEDICAL_HISTORY : has
    PATIENT ||--o{ DIAGNOSTIC_REPORT : receives
    PATIENT ||--o{ HOSPITAL_TREATMENT : undergoes
    MEDICAL_STAFF ||--o{ HOSPITAL_TREATMENT : administers
    MEDICAL_STAFF ||--o{ MEDICAL_REPORT : compiles
    HOSPITAL_RESOURCE ||--o{ HOSPITAL_TREATMENT : utilized_in

    PATIENT {
        int patient_id PK
        string name
        string gender
        date dob
        string contact_info
    }
    MEDICAL_STAFF {
        int staff_id PK
        string name
        string role
        string department
    }
    DIAGNOSTIC_REPORT {
        int report_id PK
        int patient_id FK
        string diagnosis
        date test_date
    }
    HOSPITAL_RESOURCE {
        int resource_id PK
        string item_name
        int quantity
        string status
    }
```

---

## 📋 Entity Catalog

1. **`patient`**: Primary patient demographic and contact records.
2. **`medical_staff`**: Doctor, nurse, and healthcare specialist credentials, department affiliations, and roles.
3. **`diagnostic_report`**: Laboratory pathology, imaging results, and clinical diagnoses.
4. **`hospital_treatment`**: Ongoing inpatient/outpatient treatment schedules and clinician interventions.
5. **`hospital_resource`**: Inventory of hospital beds, clinical equipment, and medical consumables.
6. **`medical_history`**: Longitudinal chronic condition histories and prior interventions.
7. **`medical_report`**: Formal consultation documentation and discharge summaries.

---

## 🚀 Setup & Import

### Using MySQL CLI
```bash
# Clone the repository
git clone https://github.com/BytePaladin/Medibase.git
cd Medibase

# Import into MySQL
mysql -u root -p -e "CREATE DATABASE medibase;"
mysql -u root -p medibase < medibase.sql
```

### Using phpMyAdmin
1. Open phpMyAdmin (`http://localhost/phpmyadmin`).
2. Create a new database named `medibase`.
3. Click the **Import** tab, choose `medibase.sql`, and click **Go**.
