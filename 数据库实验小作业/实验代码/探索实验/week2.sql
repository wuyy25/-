USE TPCH;

START TRANSACTION;

INSERT INTO Region (regionkey, name, comment)
VALUES (900, 'TEST_REGION', '测试地区');

INSERT INTO Nation (nationkey, name, regionkey, comment)
VALUES (990, 'TEST_NATION', 900, '测试国家');

INSERT INTO Supplier
    (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES
    (9101, '测试供应商', '测试地址', 990, '138-0000-0000', 1000.00, '测试数据');

INSERT INTO Part
    (partkey, name, mfgr, brand, type, size, container, retailprice, comment)
VALUES
    (9101, '测试零件', 'TEST_MFGR', 'TEST_BRAND', 'TEST_TYPE', 10, 'BOX', 100.00, '测试数据');

INSERT INTO PartSupp
    (partkey, suppkey, availqty, supplycost, comment)
VALUES
    (9101, 9101, 100, 80.00, '测试供应关系');

INSERT INTO Customer
    (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment)
VALUES
    (9201, '测试顾客', '测试地址', 990, '139-0000-0000', 5000.00, 'BUILDING', '测试顾客');

INSERT INTO Orders
    (orderkey, custkey, orderstatus, totalprice, orderdate,
     orderpriority, clerk, shippriority, comment)
VALUES
    (9301, 9201, 'O', 100.00, CURDATE(),
     '1-URGENT', 'Clerk#01', 0, '测试订单');

INSERT INTO Lineitem
    (orderkey, partkey, suppkey, linenumber, quantity, extendedprice,
     discount, tax, returnflag, linestatus, shipdate, commitdate,
     receiptdate, shipinstruct, shipmode, comment)
VALUES
    (9301, 9101, 9101, 1, 1, 100.00,
     0.00, 0.00, 'N', 'O', CURDATE(), CURDATE(),
     CURDATE(), 'DELIVER IN PERSON', 'MAIL', '测试明细');

COMMIT;

SELECT
    c.custkey,
    c.name AS customer_name,
    o.orderkey,
    o.totalprice,
    l.linenumber,
    l.partkey,
    l.suppkey,
    l.quantity,
    l.extendedprice
FROM Customer AS c
JOIN Orders AS o ON o.custkey = c.custkey
JOIN Lineitem AS l ON l.orderkey = o.orderkey
WHERE c.custkey = 9201;