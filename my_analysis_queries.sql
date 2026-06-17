1. Revenue Tracking (The Baseline)
How much total money has been successfully collected across all restaurants?

SQL
SELECT 
    SUM(total_amount) AS total_revenue 
FROM Orders 
WHERE order_status = 'Completed';
2. Customer Behavior (Aggregation)
Which payment method is the most popular among these customers?

SQL
SELECT 
    payment_method, 
    COUNT(*) AS number_of_transactions 
FROM Orders 
GROUP BY payment_method 
ORDER BY number_of_transactions DESC;
3. Cross-Referencing (The Power of JOINs)
Right now, your Orders table just shows customer_id 1, 2, 3, etc. That isn't helpful for a marketing team. Let's merge the Orders table with the Customers table to see the actual names of the people who cancelled their orders.

SQL
SELECT 
    Customers.first_name, 
    Customers.last_name, 
    Orders.total_amount, 
    Orders.order_status
FROM Orders
JOIN Customers ON Orders.customer_id = Customers.customer_id
WHERE Orders.order_status = 'Cancelled';







SELECT 
    Customers.first_name, 
    Customers.last_name, 
    SUM(Orders.total_amount) AS total_lifetime_spend,
    COUNT(Orders.order_id) AS number_of_orders
FROM Customers
JOIN Orders ON Customers.customer_id = Orders.customer_id
WHERE Orders.order_status = 'Completed'
GROUP BY Customers.customer_id
ORDER BY total_lifetime_spend DESC;