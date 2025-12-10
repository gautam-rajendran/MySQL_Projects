USE AMAZON;
#Data Modeling and Basic Queries 
/*● Task 1: Create an ER diagram for the Amazon Fresh database to understand the 
relationships between tables (e.g., Customers, Products, Orders). 
● Task 2: Identify the primary keys and foreign keys for each table and describe their 
relationships. 
● Task 3: Write a query to: 
○ Retrieve all customers from a specific city. 
○ Fetch all products under the "Fruits" category. */


SELECT NAME,CITY FROM CUSTOMERS WHERE CITY="LAKE MARKBERG";
SELECT * FROM PRODUCTS WHERE CATEGORY = "FRUITS";


/*Data Definition Language (DDL) and Constraints 
● Task 4: Write DDL statements to recreate the Customers table with the following 
constraints: 
○ CustomerID as the primary key. 
○ Ensure Age cannot be null and must be greater than 18. 
○ Add a unique constraint for Name. */

ALTER TABLE AMAZON.CUSTOMERS
MODIFY AGE INT NOT NULL,
ADD CONSTRAINT CHK_AGE CHECK(AGE>18),
ADD CONSTRAINT UQ_NAME UNIQUE(NAME);

/*Data Manipulation Language (DML) 
● Task 5: Insert 3 new rows into the Products table using INSERT statements. 
● Task 6: Update the stock quantity of a product where ProductID matches a specific ID. 
● Task 7: Delete a supplier from the Suppliers table where their city matches a specific 
value. */


INSERT INTO PRODUCTS VALUES 
("2aa28375-c563-41b5-aa33-8e2c2e0f4db9", "Rule Fruit","Fruits", "Sub-Fruits-5",650,420,"0658c953-98c4-4d00-bf29-4fbfe4aca4cd"),
("2aa28375-c563-41n5-aa33-8e2c2e0f4db9", "Rule Fruit","Fruits", "Sub-Fruits-5",670,130,"0658c953-98c4-4d00-bf26-4fbfe4aca4cd"),
("2aa28375-c563-48b5-aa33-8e2c2e0f4db9", "Rule Fruit","Fruits", "Sub-Fruits-5",690,150,"0658c953-98c4-4d00-bl29-4fbfe4aca4cd"),
("2aa28375-c563-41k5-aa33-8e2c2e0f4db9", "Rule Fruit","Fruits", "Sub-Fruits-5",450,124,"0658c953-98c4-4d00-bf69-4fbfe4aca4cd"),
("2aa28375-c563-46b5-aa33-8e2c2e0f4db9", "Rule Fruit","Fruits", "Sub-Fruits-5",850,127,"0658c953-98c4-4d00-b329-4fbfe4aca4cd"),
("2aa28375-c563-41b1-aa33-8e2c2e0f4db9", "Rule Fruit","Fruits", "Sub-Fruits-5",658,150,"0658c953-98c4-4d00-bf19-4fbfe4aca4cd");

set sql_safe_updates=0;

UPDATE AMAZON.PRODUCTS SET STOCKQUANTITY = 555 WHERE PRODUCTID = "2aa28375-c563-41b5-aa33-8e2c2e0f4db9";

DELETE FROM AMAZON.SUPPLIERS WHERE CITY = "Schneidermouth";

/*SQL Constraints and Operators 
● Task 8: Use SQL constraints to: 
○ Add a CHECK constraint to ensure that ratings in the Reviews table are 
between 1 and 5. 
○ Add a DEFAULT constraint for the PrimeMember column in the Customers 
table (default value: "No"). */

ALTER TABLE AMAZON.REVIEWS
ADD CONSTRAINT RTG CHECK(RATING>0 AND RATING <=5);

ALTER TABLE AMAZON.CUSTOMERS
ALTER PRIMEMEMBER SET DEFAULT ("No");

/*Clauses and Aggregations 
● Task 9: Write queries using: 
○ WHERE clause to find orders placed after 2024-01-01. 
○ HAVING clause to list products with average ratings greater than 4. 
○ GROUP BY and ORDER BY clauses to rank products by total sales.*/

SELECT * FROM ORDERS WHERE ORDERDATE > 2024-01-01;

SELECT P.PRODUCTNAME, AVG(R.RATING) AS AVG_RATING 
FROM PRODUCTS AS P INNER JOIN REVIEWS AS R 
ON P.PRODUCTID=R.PRODUCTID GROUP BY P.PRODUCTNAME HAVING AVG_RATING >4;

SELECT PRODUCTNAME, SUM(PRICEPERUNIT*STOCKQUANTITY) AS TOTAL_PRICE,
RANK() OVER( ORDER BY SUM(PRICEPERUNIT*STOCKQUANTITY) DESC) AS RANKING 
FROM PRODUCTS GROUP BY PRODUCTNAME;

/*Task 10: Identifying High-Value Customers 
Scenario: 
Amazon Fresh wants to identify top customers based on their total spending. We will: 
1. Calculate each customer's total spending. 
2. Rank customers based on their spending. 
3. Identify customers who have spent more than ₹5,000. */

SELECT C.NAME, SUM(O.ORDERAMOUNT) AS SPENDING_AMOUNT, 
RANK() OVER(ORDER BY SUM(O.ORDERAMOUNT) DESC) AS RANKING 
FROM CUSTOMERS  AS C INNER JOIN ORDERS AS O 
ON C.CUSTOMERID=O.CUSTOMERID 
GROUP BY C.NAME HAVING SPENDING_AMOUNT > 5000;



/*Complex Aggregations and Joins 
● Task 11: Use SQL to: 
○ Join the Orders and OrderDetails tables to calculate total revenue per order. 
○ Identify customers who placed the most orders in a specific time period. 
○ Find the supplier with the most products in stock. */
SELECT * FROM SUPPLIERS;
SELECT * FROM PRODUCTS;


SELECT SUM(STOCKQUANTITY) AS MOST_PRODUCTS, S.SUPPLIERNAME FROM PRODUCTS INNER JOIN SUPPLIERS AS S GROUP BY S.SUPPLIERNAME ORDER BY MOST_PRODUCTS DESC LIMIT 1;


/*Subqueries and Nested Queries 
● Task 13: Write a subquery to: 
○ Identify the top 3 products based on sales revenue. 
○ Find customers who haven’t placed any orders yet.*/

SELECT P.PRODUCTNAME, SUM(OD.QUANTITY*UNITPRICE-DISCOUNT) AS REVENUE FROM PRODUCTS AS P INNER JOIN ORDER_DETAILS AS OD ON P.PRODUCTID=OD.PRODUCTID
GROUP BY P.PRODUCTNAME ORDER BY REVENUE DESC LIMIT 3;

SELECT C.NAME FROM CUSTOMERS AS C LEFT JOIN ORDERS AS O ON C.CUSTOMERID=O.CUSTOMERID WHERE O.ORDERID IS NULL;


/*Real-World Analysis 
● Task 14: Provide actionable insights: 
○ Which cities have the highest concentration of Prime members? 
○ What are the top 3 most frequently ordered categories?*/

SELECT CITY, COUNT(PRIMEMEMBER) AS PRIME_COUNT FROM CUSTOMERS GROUP BY CITY HAVING SUM(PRIMEMEMBER ="YES")>1 ORDER BY CITY ASC;

SELECT SUM(QUANTITY) AS MOST_ORDERED, P.CATEGORY FROM ORDER_DETAILS AS OD 
INNER JOIN PRODUCTS AS P ON P.PRODUCTID=OD.PRODUCTID GROUP BY P.CATEGORY ORDER BY SUM(QUANTITY) DESC LIMIT 3;

SELECT * FROM products;
SELECT city, count(customerID) as a FROM CUSTOMERS group by city order by a desc ;




