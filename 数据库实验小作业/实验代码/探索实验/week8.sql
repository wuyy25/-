SET @prior_sql_mode = @@SESSION.sql_mode;
SET SESSION sql_mode = 'STRICT_TRANS_TABLES';
 
DROP TEMPORARY TABLE IF EXISTS Entity_Integrity_Demo;
 
CREATE TEMPORARY TABLE Entity_Integrity_Demo (
    id INT NOT NULL,
    label VARCHAR(24) NOT NULL,
    CONSTRAINT PK_Entity_Integrity_Demo PRIMARY KEY (id)
) ENGINE = InnoDB;
 
INSERT INTO Entity_Integrity_Demo (id, label)
VALUES (1, 'existing');
 
-- 重复主键，预期 ERROR 1062。
INSERT INTO Entity_Integrity_Demo (id, label)
VALUES (1, 'duplicate');
 
-- 主键列写入 NULL，预期 ERROR 1048。
INSERT INTO Entity_Integrity_Demo (id, label)
VALUES (NULL, 'null key');
 
-- 原有合法记录仍应保留。
SELECT id, label
FROM Entity_Integrity_Demo
ORDER BY id;
 
DROP TEMPORARY TABLE IF EXISTS Entity_Integrity_Demo;
SET SESSION sql_mode = @prior_sql_mode;