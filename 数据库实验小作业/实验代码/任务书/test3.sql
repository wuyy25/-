START TRANSACTION;
 
INSERT INTO Region (regionkey, name)
VALUES (1, 'DUPLICATE');

INSERT INTO Nation (nationkey, name, regionkey)
VALUES (99, 'BAD REGION', 999);
 
INSERT INTO Region (regionkey, name)
VALUES (90, 'DELETE TEST');
 
INSERT INTO Nation (nationkey, name, regionkey)
VALUES (90, 'DELETE CHILD', 90);
 
DELETE FROM Region
WHERE regionkey = 90;
 
INSERT INTO Part (partkey, name, retailprice)
VALUES (99, 'BAD PRICE', 0.00);
 
INSERT INTO PartSupp (partkey, suppkey, availqty, supplycost)
VALUES (5, 101, -1, 500.00);
 
ROLLBACK;
 
SELECT COUNT(*) AS region_90_after_rollback
FROM Region
WHERE regionkey = 90;