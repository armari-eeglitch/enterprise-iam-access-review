-- 1. Create and select the IAM review database
CREATE DATABASE IF NOT EXISTS iam_access_review;
USE iam_access_review;

-- 2. Normalize imported CSV column names (remove UTF-8 BOM artifacts if present)
 ALTER TABLE employess
   CHANGE COLUMN `ï»¿employee_id` employee_id VARCHAR(255);

 ALTER TABLE access_assignments
	CHANGE COLUMN `ï»¿assignment_id` assignment_id VARCHAR(255);

-- 3. Run the consolidated IAM access-review and risk-classification query
SELECT
    e.Employee_ID,
    e.Employee_Name,
    e.Department,
    e.Job_Title,
    e.Employment_Status,
    a.Role_ID,
    a.Account_Status,
    r.Permission_Description,
    CASE
        WHEN e.Employment_Status = 'Terminated'
             AND a.Account_Status = 'Active'
            THEN 'Terminated Employee - Active Access'
        WHEN a.Role_ID IN ('AP_CLERK', 'PAYMENT_APPROVER')
             AND EXISTS (
                 SELECT 1
                 FROM access_assignments a2
                 WHERE a2.Employee_ID = e.Employee_ID
                   AND a2.Role_ID IN ('AP_CLERK', 'PAYMENT_APPROVER')
                   AND a2.Account_Status = 'Active'
                 GROUP BY a2.Employee_ID
                 HAVING COUNT(DISTINCT a2.Role_ID) = 2
             )
            THEN 'Potential Segregation of Duties Conflict'
        WHEN a.Role_ID = 'SYS_ADMIN'
             AND e.Job_Title = 'Help Desk Analyst'
            THEN 'Potential Excessive Privileges'
        WHEN a.Role_ID = 'OPS_MANAGER'
             AND e.Job_Title = 'Operations Analyst'
            THEN 'Potential Excessive Privileges'
        WHEN a.Role_ID = 'EXEC_REPORTS'
             AND e.Department = 'Human Resources'
            THEN 'Potential Department/Role Mismatch'
        WHEN a.Role_ID = 'PAYMENT_APPROVER'
             AND e.Job_Title = 'Financial Analyst'
            THEN 'Potential Job-Title/Role Mismatch'
        ELSE 'No Flag Identified'
    END AS Risk_Finding,
    CASE
        WHEN e.Employment_Status = 'Terminated'
             AND a.Account_Status = 'Active'
            THEN 'High'
        WHEN a.Role_ID IN ('AP_CLERK', 'PAYMENT_APPROVER')
             AND EXISTS (
                 SELECT 1
                 FROM access_assignments a2
                 WHERE a2.Employee_ID = e.Employee_ID
                   AND a2.Role_ID IN ('AP_CLERK', 'PAYMENT_APPROVER')
                   AND a2.Account_Status = 'Active'
                 GROUP BY a2.Employee_ID
                 HAVING COUNT(DISTINCT a2.Role_ID) = 2
             )
            THEN 'High'
        WHEN a.Role_ID = 'SYS_ADMIN'
             AND e.Job_Title = 'Help Desk Analyst'
            THEN 'High'
        WHEN a.Role_ID = 'OPS_MANAGER'
             AND e.Job_Title = 'Operations Analyst'
            THEN 'Medium'
        WHEN a.Role_ID = 'EXEC_REPORTS'
             AND e.Department = 'Human Resources'
            THEN 'Medium'
        WHEN a.Role_ID = 'PAYMENT_APPROVER'
             AND e.Job_Title = 'Financial Analyst'
            THEN 'Medium'
        ELSE 'Not Flagged'
    END AS Risk_Priority,
    CASE
        WHEN e.Employment_Status = 'Terminated'
             AND a.Account_Status = 'Active'
            THEN 'Disable account and investigate offboarding failure'
        WHEN a.Role_ID IN ('AP_CLERK', 'PAYMENT_APPROVER')
             AND EXISTS (
                 SELECT 1
                 FROM access_assignments a2
                 WHERE a2.Employee_ID = e.Employee_ID
                   AND a2.Role_ID IN ('AP_CLERK', 'PAYMENT_APPROVER')
                   AND a2.Account_Status = 'Active'
                 GROUP BY a2.Employee_ID
                 HAVING COUNT(DISTINCT a2.Role_ID) = 2
             )
            THEN 'Review conflicting duties and separate responsibilities'
        WHEN a.Role_ID = 'SYS_ADMIN'
             AND e.Job_Title = 'Help Desk Analyst'
            THEN 'Validate business need and remove unnecessary admin access'
        WHEN a.Role_ID = 'OPS_MANAGER'
             AND e.Job_Title = 'Operations Analyst'
            THEN 'Validate management access and adjust role if unnecessary'
        WHEN a.Role_ID = 'EXEC_REPORTS'
             AND e.Department = 'Human Resources'
            THEN 'Confirm reporting access is required and approved'
        WHEN a.Role_ID = 'PAYMENT_APPROVER'
             AND e.Job_Title = 'Financial Analyst'
            THEN 'Verify payment approval responsibilities and authorization'
        ELSE 'No action required based on current review rules'
    END AS Recommended_Action,
    CASE
        WHEN e.Employment_Status = 'Terminated'
             AND a.Account_Status = 'Active'
            THEN 'Pending Remediation'
        WHEN a.Role_ID IN (
            'AP_CLERK',
            'PAYMENT_APPROVER',
            'SYS_ADMIN',
            'OPS_MANAGER',
            'EXEC_REPORTS'
        )
            THEN 'Pending Review'
        ELSE 'No Finding'
    END AS Review_Status
FROM employess e
JOIN access_assignments a
    ON e.Employee_ID = a.Employee_ID
JOIN role_catalog r
    ON a.Role_ID = r.Role_id
ORDER BY e.Employee_ID, a.Role_ID;
