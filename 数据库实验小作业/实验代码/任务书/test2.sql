START TRANSACTION;
 
INSERT INTO Region (regionkey, name, comment) VALUES
(1, 'ASIA',   'Asia region'),
(2, 'EUROPE', 'Europe region'),
(3, 'AMERICA','America region');
 
INSERT INTO Nation (nationkey, name, regionkey, comment) VALUES
(11, 'CHINA',   1, '国家位于亚洲'),
(12, 'JAPAN',   1, '国家位于亚洲'),
(21, 'GERMANY', 2, '国家位于欧洲'),
(31, 'CANADA',  3, '国家位于美洲'),
(32, 'BRAZIL',  3, '国家位于美洲');
 
INSERT INTO Supplier
    (suppkey, name, address, nationkey, phone, acctbal, comment)
VALUES
(101, '金仓集团', '北京市海淀区', 11, '138-0011-0011', 1200.00, '中国供应商'),
(102, '华为',     '深圳市南山区', 11, '139-0012-0012', 1800.00, '中国供应商'),
(103, 'SONY',     '东京都港区',   12, '135-0013-0013',  900.00, '日本供应商'),
(104, 'Rhein Parts', 'Berlin',    21, '030-0014-0014', 1500.00, '德国供应商'),
(105, 'Maple Parts', 'Toronto',   31, '416-0015-0015', 1100.00, '加拿大供应商');
 
INSERT INTO Part
    (partkey, name, mfgr, brand, type, size, container, retailprice, comment)
VALUES
(1, '精密轴承',     'MFGR#1', 'BRAND#11', 'BEARING', 12, 'BOX',  120.00, '常用零件'),
(2, '工业齿轮',     'MFGR#1', 'BRAND#12', 'GEAR',    20, 'BOX',  240.00, '工业零件'),
(3, '高压阀',       'MFGR#2', 'BRAND#21', 'VALVE',   28, 'CASE', 410.00, '高压设备'),
(4, '温度传感器',   'MFGR#2', 'BRAND#22', 'SENSOR',   6, 'PACK', 360.00, '电子零件'),
(5, '工业电机',     'MFGR#3', 'BRAND#31', 'MOTOR',   40, 'CASE', 680.00, '动力设备');
 
INSERT INTO PartSupp
    (partkey, suppkey, availqty, supplycost, comment)
VALUES
(1, 101, 350,  80.00, '金仓集团供应精密轴承'),
(1, 102,  50, 100.00, '华为供应精密轴承'),
(2, 101, 240, 140.00, '金仓集团供应工业齿轮'),
(2, 102,  60, 150.00, '华为供应工业齿轮'),
(2, 103,  15, 250.00, 'SONY供应工业齿轮'),
(3, 102,  30, 310.00, '华为供应高压阀'),
(3, 103,   7, 330.00, 'SONY供应高压阀，低库存样本'),
(3, 104, 600, 300.00, 'Rhein Parts供应高压阀'),
(4, 104, 100, 255.00, 'Rhein Parts供应温度传感器'),
(5, 105, 500, 540.00, 'Maple Parts供应工业电机');
 
INSERT INTO Customer
    (custkey, name, address, nationkey, phone, acctbal, mktsegment, comment)
VALUES
(201, '李明',  '上海市浦东新区', 11, '186-1111-2221', 12000.00, 'BUILDING',   '中国顾客'),
(202, '王芳',  '广州市天河区',   11, '186-1111-2222',  4000.00, 'BUILDING',   '中国顾客'),
(203, '佐藤健','东京都新宿区',   12, '186-1111-2223',  9000.00, 'AUTOMOBILE', '日本顾客'),
(204, '山田美','大阪市北区',     12, '186-1111-2224',  3000.00, 'AUTOMOBILE', '日本顾客'),
(205, 'Meyer', 'Hamburg',        21, '186-1111-2225',  6000.00, 'MACHINERY',  '德国顾客');
 
INSERT INTO Orders
    (orderkey, custkey, orderstatus, totalprice, orderdate,
     orderpriority, clerk, shippriority, comment)
VALUES
(301, 201, 'O',  240.00, '2026-10-01', '1-URGENT', 'Clerk#01', 0, '李明第一笔订单'),
(302, 201, 'F',  480.00, '2026-10-03', '3-MEDIUM', 'Clerk#01', 0, '李明第二笔订单'),
(303, 202, 'O',  360.00, '2026-10-04', '2-HIGH',   'Clerk#02', 1, '王芳订单'),
(304, 203, 'F',  410.00, '2026-10-05', '5-LOW',    'Clerk#03', 1, '佐藤健订单');
 
INSERT INTO Lineitem
    (orderkey, partkey, suppkey, linenumber, quantity, extendedprice,
     discount, tax, returnflag, linestatus, shipdate, commitdate,
     receiptdate, shipinstruct, shipmode, comment)
VALUES
(301, 1, 101, 1, 2, 240.00, 0.00, 0.08, 'N', 'O',
 '2026-10-02', '2026-10-03', '2026-10-04', 'DELIVER IN PERSON', 'AIR',   '轴承明细'),
(302, 2, 101, 1, 2, 480.00, 0.00, 0.08, 'N', 'F',
 '2026-10-04', '2026-10-05', '2026-10-06', 'DELIVER IN PERSON', 'TRUCK', '齿轮明细'),
(303, 4, 104, 1, 1, 360.00, 0.00, 0.08, 'N', 'O',
 '2026-10-05', '2026-10-06', '2026-10-07', 'TAKE BACK RETURN',  'MAIL',  '传感器明细'),
(304, 3, 103, 1, 1, 410.00, 0.00, 0.08, 'N', 'F',
 '2026-10-06', '2026-10-07', '2026-10-08', 'DELIVER IN PERSON', 'TRUCK', '阀门明细');
 COMMIT;
 
SELECT 'Region' AS table_name, COUNT(*) AS row_count FROM Region
UNION ALL SELECT 'Nation', COUNT(*) FROM Nation
UNION ALL SELECT 'Supplier', COUNT(*) FROM Supplier
UNION ALL SELECT 'Part', COUNT(*) FROM Part
UNION ALL SELECT 'PartSupp', COUNT(*) FROM PartSupp
UNION ALL SELECT 'Customer', COUNT(*) FROM Customer
UNION ALL SELECT 'Orders', COUNT(*) FROM Orders
UNION ALL SELECT 'Lineitem', COUNT(*) FROM Lineitem;
 
SELECT partkey, suppkey, availqty, supplycost
FROM PartSupp
ORDER BY partkey, suppkey;