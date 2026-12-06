CREATE TABLE StockAlert_Log (
    alert_id INT NOT NULL AUTO_INCREMENT,
    partkey INT NOT NULL,
    suppkey INT NOT NULL,
    alert_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_StockAlert_Log PRIMARY KEY (alert_id)
) ENGINE = InnoDB;
 
DROP TRIGGER IF EXISTS trg_partsupp_lowstock;
 
DELIMITER $$
CREATE TRIGGER trg_partsupp_lowstock
AFTER UPDATE ON PartSupp
FOR EACH ROW
BEGIN
    IF NEW.availqty < 10 AND OLD.availqty >= 10 THEN
        INSERT INTO StockAlert_Log (partkey, suppkey)
        VALUES (NEW.partkey, NEW.suppkey);
    END IF;
END$$
DELIMITER ;
 
START TRANSACTION;
 
UPDATE PartSupp
SET availqty = 5
WHERE partkey = 1 AND suppkey = 102 AND availqty = 50;
 
SELECT '50 -> 5，应触发' AS test_case,
       COUNT(*) AS alert_count
FROM StockAlert_Log;
 
UPDATE PartSupp
SET availqty = 12
WHERE partkey = 2 AND suppkey = 103 AND availqty = 15;
 
SELECT '15 -> 12，不应触发' AS test_case,
       COUNT(*) AS alert_count
FROM StockAlert_Log;
 
UPDATE PartSupp
SET availqty = 6
WHERE partkey = 3 AND suppkey = 103 AND availqty = 7;
 
SELECT '7 -> 6，不应重复触发' AS test_case,
       COUNT(*) AS alert_count
FROM StockAlert_Log;
 
SELECT alert_id, partkey, suppkey, alert_time
FROM StockAlert_Log
ORDER BY alert_id;
 
ROLLBACK;
 
SELECT '回滚后日志行数' AS test_case,
       COUNT(*) AS alert_count
FROM StockAlert_Log;