DROP USER IF EXISTS 'audit_user'@'localhost';
DROP ROLE IF EXISTS 'auditor'@'localhost';
 
CREATE ROLE 'auditor'@'localhost';
GRANT SELECT ON TPCH.* TO 'auditor'@'localhost';
 
CREATE USER 'audit_user'@'localhost'
IDENTIFIED BY 'Audit@2026';
 
GRANT 'auditor'@'localhost' TO 'audit_user'@'localhost';
SET DEFAULT ROLE 'auditor'@'localhost' TO 'audit_user'@'localhost';
 
SHOW GRANTS FOR 'audit_user'@'localhost';
SELECT
    CURRENT_USER() AS current_account,
    CURRENT_ROLE() AS active_role;
 
-- 应成功：auditor 角色具有 TPCH.* 的 SELECT 权限。
SELECT regionkey, name
FROM TPCH.Region
WHERE regionkey = 1;
 
-- 应失败：auditor 角色没有 UPDATE 权限，预期 ERROR 1142。
UPDATE TPCH.Region
SET name = 'DENIED'
WHERE regionkey = 1;