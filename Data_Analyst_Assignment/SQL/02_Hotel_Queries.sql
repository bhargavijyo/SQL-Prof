-- Hotel Management System Queries

-- 1. For every user in the system, get the user_id and last booked room_no
SELECT u.user_id, b.room_no AS last_booked_room_no
FROM users u
LEFT JOIN bookings b ON u.user_id = b.user_id
WHERE b.booking_date = (
    SELECT MAX(booking_date)
    FROM bookings
    WHERE user_id = u.user_id
);

-- 2. Get booking_id and total billing amount of every booking created in November, 2021
SELECT bc.booking_id,
       SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
JOIN bookings b ON bc.booking_id = b.booking_id
WHERE strftime('%Y', b.booking_date) = '2021' AND strftime('%m', b.booking_date) = '11'
GROUP BY bc.booking_id;

-- 3. Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount >1000
SELECT bc.bill_id,
       SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i ON bc.item_id = i.item_id
WHERE strftime('%Y', bc.bill_date) = '2021' AND strftime('%m', bc.bill_date) = '10'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;

-- 4. Determine the most ordered and least ordered item of each month of year 2021
WITH monthly_orders AS (
    SELECT strftime('%Y', bc.bill_date) AS year,
           strftime('%m', bc.bill_date) AS month,
           bc.item_id,
           SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%Y', bc.bill_date), strftime('%m', bc.bill_date), bc.item_id
),
ranked_orders AS (
    SELECT year, month, item_id, total_quantity,
           ROW_NUMBER() OVER (PARTITION BY year, month ORDER BY total_quantity DESC) AS rn_desc,
           ROW_NUMBER() OVER (PARTITION BY year, month ORDER BY total_quantity ASC) AS rn_asc
    FROM monthly_orders
)
SELECT year, month,
       (SELECT item_id FROM ranked_orders WHERE year = ro.year AND month = ro.month AND rn_desc = 1) AS most_ordered_item,
       (SELECT item_id FROM ranked_orders WHERE year = ro.year AND month = ro.month AND rn_asc = 1) AS least_ordered_item
FROM ranked_orders ro
GROUP BY year, month;

-- 5. Find the customers with the second highest bill value of each month of year 2021
WITH monthly_bills AS (
    SELECT strftime('%Y', bc.bill_date) AS year,
           strftime('%m', bc.bill_date) AS month,
           bc.bill_id,
           SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN items i ON bc.item_id = i.item_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY strftime('%Y', bc.bill_date), strftime('%m', bc.bill_date), bc.bill_id
),
ranked_bills AS (
    SELECT year, month, bill_id, bill_amount,
           ROW_NUMBER() OVER (PARTITION BY year, month ORDER BY bill_amount DESC) AS rn
    FROM monthly_bills
)
SELECT year, month, bill_id, bill_amount
FROM ranked_bills
WHERE rn = 2;