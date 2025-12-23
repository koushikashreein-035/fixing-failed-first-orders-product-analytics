-- First Order Failure Analysis
-- This file contains example queries used to analyze
-- first-order success and failure in a food delivery app.

-- Count total first orders
SELECT COUNT(*) FROM orders WHERE is_first_order = 'yes';

-- Count failed first orders
SELECT COUNT(*) FROM orders
WHERE is_first_order = 'yes'
AND order_status = 'failed';

-- Identify main failure reasons
SELECT failure_reason, COUNT(*) 
FROM orders
WHERE order_status = 'failed'
GROUP BY failure_reason;
