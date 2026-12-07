# Enterprise User Access Review & Provisioning System

## Project Overview

This project simulates a quarterly Identity and Access Management (IAM) access review for a fictional organization. The objective was to evaluate employee access assignments, identify potential security and compliance risks, and recommend appropriate corrective actions.

The project demonstrates foundational IAM, access governance, SQL, and data analysis skills.

## Tools & Technologies

- MySQL Workbench
- MySQL / SQL
- Microsoft Excel
- GitHub

## Project Objectives

- Review employee access assignments and role permissions.
- Identify terminated employees with active access.
- Detect potential Segregation of Duties (SoD) conflicts.
- Identify potentially excessive privileges.
- Review department and job-title mismatches.
- Assign preliminary risk priorities.
- Document recommended actions and communicate findings.

## Project Workflow

1. Imported employee, role catalog, and access assignment datasets into MySQL.
2. Used SQL JOIN statements to combine employee and access information.
3. Used WHERE conditions and subqueries to identify potential access risks.
4. Used CASE statements to classify findings and assign risk priorities.
5. Created recommended actions and review statuses.
6. Exported SQL results into Excel.
7. Created a findings summary, charts, and executive summary.

## Key Findings

The simulated review covered 15 employees and identified six employees with potential access-related findings.

| Finding | Employee | Priority |
|---|---|---|
| Terminated employee with active access | Charlotte Jackson | High |
| Segregation of Duties conflict | Mia Davis | High |
| Excessive administrative privileges | Isabella Moore | High |
| Department/role mismatch | Noah Williams | Medium |
| Job-title/role mismatch | Evelyn Thompson | Medium |
| Excessive operational privileges | Harper Harris | Medium |

## IAM Concepts Demonstrated

- Identity and Access Management (IAM)
- Access Reviews
- Role-Based Access Control (RBAC)
- Principle of Least Privilege
- Segregation of Duties (SoD)
- User Provisioning and Deprovisioning
- Access Governance
- Risk Identification and Remediation

## Deliverables

- SQL queries for access review and risk identification.
- Excel access review report.
- Risk summary dashboard.
- Executive summary and recommendations.

## Important Project Notes

This is a simulated portfolio project using fictional employee and access data. No real employee accounts or enterprise systems were accessed or modified.

The findings represent potential risks based on predefined review rules. Business justification and authorization must be validated before access is removed or changed.

## Skills Demonstrated

SQL, MySQL Workbench, Excel, data validation, access review, risk identification, documentation, and security controls.


## Project Screenshots

### Executive Summary
![Executive Summary](screenshots/Screenshot%202026-12-06%20230731.png)

### Findings by Category
![Findings by Category](screenshots/Screenshot%202026-12-06%20230128.png)

### Findings by Risk Priority
![Findings by Risk Priority](screenshots/Screenshot%202026-12-06%20230609.png)

### Complete Access Review
![Complete Access Review](screenshots/Screenshot%202026-12-06%20225907.png)

