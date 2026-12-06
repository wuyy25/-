SELECT
    c.name AS customer_name,
    totals.order_count
FROM Customer AS c
JOIN (
    SELECT custkey, COUNT(*) AS order_count
    FROM Orders
    GROUP BY custkey
) AS totals
    ON totals.custkey = c.custkey
WHERE totals.order_count > 1
ORDER BY totals.order_count DESC, c.custkey;