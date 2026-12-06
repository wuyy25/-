SELECT DISTINCT
    p.name AS part_name,
    p.brand
FROM Supplier AS s
JOIN PartSupp AS ps
    ON ps.suppkey = s.suppkey
JOIN Part AS p
    ON p.partkey = ps.partkey
WHERE s.name = '华为'
ORDER BY p.name, p.brand;