-- Inventory transfers | SQL Server and SQLite | synthetic data only
-- Run the whole statement. It does not modify any tables.
-- Each transfer moves one product between two different shops.
-- A valid transfer has one dispatch and one receipt of equal positive quantity.
-- Expected exceptions: 102 (missing receipt), 103 (duplicate receipt),
-- 104 (quantity mismatch), 105 (same shop), 106 (missing dispatch).
-- Transfer 101 is the control and should not appear.

WITH movements AS (
    SELECT 101 AS transfer_id, 'out' AS direction, 'A' AS shop, 6 AS qty
    UNION ALL SELECT 101, 'in',  'B', 6
    UNION ALL SELECT 102, 'out', 'A', 5
    UNION ALL SELECT 103, 'out', 'B', 4
    UNION ALL SELECT 103, 'in',  'C', 4
    UNION ALL SELECT 103, 'in',  'C', 4
    UNION ALL SELECT 104, 'out', 'A', 7
    UNION ALL SELECT 104, 'in',  'C', 6
    UNION ALL SELECT 105, 'out', 'C', 3
    UNION ALL SELECT 105, 'in',  'C', 3
    UNION ALL SELECT 106, 'in',  'A', 8
),
summary AS (
    SELECT transfer_id,
           SUM(CASE WHEN direction = 'out' THEN 1 ELSE 0 END) AS dispatches,
           SUM(CASE WHEN direction = 'in'  THEN 1 ELSE 0 END) AS receipts,
           SUM(CASE WHEN direction = 'out' THEN qty ELSE 0 END) AS sent,
           SUM(CASE WHEN direction = 'in'  THEN qty ELSE 0 END) AS received,
           COUNT(DISTINCT shop) AS shop_count
    FROM movements
    GROUP BY transfer_id
),
checks AS (
    SELECT transfer_id, sent, received,
           CASE
               WHEN dispatches = 0 THEN 'missing dispatch'
               WHEN receipts = 0 THEN 'missing receipt'
               WHEN dispatches > 1 THEN 'duplicate dispatch'
               WHEN receipts > 1 THEN 'duplicate receipt'
               WHEN shop_count <> 2 THEN 'same shop'
               WHEN sent <= 0 OR received <= 0 THEN 'invalid quantity'
               WHEN sent <> received THEN 'quantity mismatch'
           END AS issue
    FROM summary
)
SELECT transfer_id, sent, received, issue
FROM checks
WHERE issue IS NOT NULL
ORDER BY transfer_id;
