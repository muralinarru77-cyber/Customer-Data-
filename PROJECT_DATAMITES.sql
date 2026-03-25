SHOW DATABASES;

USE project_customer_segmentation; 

SELECT * FROM customer;

-- 1. How is the shopping distribution according to gender?

-- FOR COUNT OF ACCORDING TO GENDER 
SELECT gender, COUNT(*) FROM customer GROUP BY gender;

-- FOR TOTAL_TRANSACTION ACCORDING GENDER
SELECT gender, COUNT(*) AS Total_transaction FROM customer GROUP BY gender;

-- FOR GENDER ACCORDING PRICE USING SUM
SELECT gender, SUM(price) FROM customer GROUP BY gender;

-- 2. Which gender did we sell more products to?

-- FOR COUNT(QUANTITY)-> PRODUCTS ACCORDING
SELECT gender, COUNT(quantity) FROM customer GROUP BY gender;

-- FOR TOTAL_PRODUCTS_SOLD ACCORDING GENDER
SELECT gender, COUNT(quantity) AS Total_products_sold FROM customer GROUP BY gender;

-- FOR TOTAL_PRODUCTS_SOLD ACCORDING GENDER
SELECT gender, COUNT(quantity) AS Total_products_sold FROM customer GROUP BY gender ORDER BY Total_products_sold DESC;

 -- 3. Which gender generated more revenue?
 
 -- FOR REVENUE SUM(QUANTITY * PRICE) ACCORDING GENDER
 SELECT gender, SUM(quantity*price) FROM customer GROUP BY gender;
 
 -- FOR REVENUE USING AS SHOPPING_MALL ACCORDING GENDER
 SELECT gender, SUM(quantity*price) AS shopping_mall FROM customer GROUP BY gender;
 
 -- FOR REVENUE -> SUM( QUANTITY * PRICE ) ACCODING GENDER
 SELECT gender, SUM(quantity*price) FROM customer WHERE quantity GROUP BY gender;
 
 
 -- 4.Distribution of purchase categories relative to other columns?
 
 -- IT CAN SHOW CATEGORIES ONLY 
 SELECT DISTINCT(category) FROM customer;
 
 -- FOR USING DISTINCT CATEGORY 
 SELECT COUNT(DISTINCT(category)) FROM customer;
 
 -- IT CAN SHOWS AGE CATEGORY COUNT
 SELECT category,age, COUNT(*) FROM customer GROUP BY category,age;
 
-- FOR AGE COLUMN
 SELECT category,age, COUNT(*) FROM customer GROUP BY category,age ORDER BY category,age  DESC;
 
 -- FOR GENDER COLUMN
 SELECT category,gender, COUNT(*) FROM customer GROUP BY category,gender ORDER BY category;
 
 -- FOR REVENUE ANALYSIS OPTIONAL
 SELECT category, SUM(quantity * price) AS Revenue FROM customer GROUP BY category ORDER BY Revenue DESC;


-- 5. How is the shopping distribution according to age?

-- FOR AGE ACCORDING DISTRIBUTION
SELECT age, COUNT(*) FROM customer GROUP BY age;

-- FOR AGE PRICE COUNT ACCORDING TO THE AGE DISTRIBUTION DESC
SELECT age,price, COUNT(*) FROM customer GROUP BY age,price ORDER BY age,price DESC;

-- FRO AGE PRICE COUNT ACCORDING TO THE DISTRIBUTION ASC
SELECT age,price,COUNT(*) FROM customer GROUP BY age,price ORDER BY age,price ASC;

-- FOR AGE PRICE TOTAL_PURCHASE ACCORDING TO THE DISTRIBUTION
SELECT AGE,price, COUNT(*) AS Total_purcahse FROM customer GROUP BY age,price;


-- 6. Which age cat did we sell more products to?

-- FOR AGE ACCORDING PRODUCTS(QUANTITY) USING LIMIT
SELECT age, COUNT(quantity) FROM customer GROUP BY age LIMIT 60;

-- FOR AGE COUNT DISTINCT PRODUCT(QUANTITY) 
SELECT age, COUNT(DISTINCT(quantity)) FROM customer GROUP BY age;

-- FOR AGE COUNT PRODUCTS HOW MANY PRODUCTS SOLD USIMG DESC 
SELECT age, COUNT(Quantity) AS Total_products_sold FROM customer GROUP BY age ORDER BY Total_products_sold DESC;

-- FOR AGE COUNT PRODUCTS HOW MANY PRODUCTS SOLD USING ASC
SELECT age, COUNT(quantity) AS Total_products_sold FROM customer GROUP BY age ORDER BY Total_products_sold ASC;

-- FOR AGE CATEGORY COUNT PRODUCTS HOW MANY PRODUCTS SOLD USING DESC
SELECT age,category, COUNT(quantity) FROM customer GROUP BY age,category ORDER BY age,category DESC;


-- 7. Which age cat generated more revenue?

-- FOR AGE,CATEGORY GENERATED REVENUE (QUANTITY * PRICE) USING (SUM)
SELECT age,category, SUM(quantity * price) FROM customer GROUP BY age,category;

-- FOR AGE CATEGORY GENERATED REVENUE (QUANTITY * PRICE) USING (COUNT)
SELECT age,category, COUNT(quantity * price) FROM customer GROUP BY age,category;

-- FOR AGE CATEGORY GENERATED REVENUE (QUANTITY * PRICE) USING (SUM) AND ORDER BY DESC
SELECT age,category, SUM(quantity * price) AS Revenue FROM customer GROUP BY age,category ORDER BY Revenue DESC;

-- FOR AGE CATEGORY GENERATED REVENUE (QUANTITY * PRICE) USING (SUM) AND ORDER BY ASC
SELECT age,category, SUM(quantity * price) AS Revenue FROM customer GROUP BY age,category ORDER BY Revenue ASC;

-- FOR AGE CATEGORY GENERATED REVENUE (QUANTITY * PRICE) USING (COUNT) AND ORDER BY DESC
SELECT age,category, COUNT(quantity * price) AS Revenue FROM customer GROUP BY age,category ORDER BY Revenue DESC;

-- FOR AGE CATEGORY GENERATED REVENUE (QUANTITY * PRICE) USING (COUNT) AND ORDER BY ASC
SELECT age,category, COUNT(quantity * price) AS Revenue FROM customer GROUP BY age,category ORDER BY Revenue ASC;

-- FOR AGE CATEGORY GENERATED REVENUE (QUANTITY * PRICE) AS TOTAL_REVENUE USING (SUM) AND ORDER BY DESC
SELECT age,category, SUM(quantity * price) AS Total_revenue FROM customer GROUP BY age,category ORDER BY Total_revenue DESC;

-- FOR AGE CATEGORY GENERATED REVENUE (QUANTITY * PRICE) AS TOTAL_REVENUE USING (COUNT) AND ORDER BY DESC
SELECT age,category, COUNT(quantity * price) AS Total_revenue FROM customer GROUP BY age,category ORDER BY total_revenue ASC;


-- 8. Distribution of purchase categories relative to other columns?

-- FOR DISTRIBUTION OF PURCHASE CATEGORIES TO OTHER COLUMN USING COUNT AND GROUP BY
SELECT category,price, COUNT(*) FROM customer GROUP BY category,price;

-- FOR DISTRIBUTION OF PURCHASE CATEGORIES TO OTHER COLUMN USING SUM AND GROUP BY
SELECT category,age,price, SUM(category) FROM customer GROUP BY category,age,price;

-- FOR DISTRIBUTION OF PURCHASE CATEGORIES TO OTHER COLUMN USING COUNT(CATEGORY) AND GROUP BY
SELECT age,gender,category,price, COUNT(category) FROM customer GROUP BY age,gender,category,price; 

-- FOR DISTRIBUTION OF PURCHASE CATEGORIES TO OTHER COLUMN USING COUNT(CATEGORY) AND GROUP BY AND ORDER BY DESC
SELECT age,gender,category,price, COUNT(category) FROM customer GROUP BY age,gender,category,price ORDER BY age,gender,category,price DESC;

-- FOR DISTRIBUTION OF PURCHASE CATEGORIES TO OTHER COLUMN USING COUNT(CATEGORY) AND GROUP BY AND ORDER BY ASC
SELECT age,gender,category,price, COUNT(category) FROM customer GROUP BY age,gender,category,price ORDER BY age,gender,category,price ASC;


-- 9. Does the payment method have a relation with other columns?


-- FOR PAYMENT METHOD RELATION WITH OTHER COLUMNS USING AGE TOTAL_TRANSACTION GROUP BY AGE,PAYMENT_METHOD ORDER BY AGE.
SELECT age,payment_method, COUNT(*) AS Total_transaction FROM customer GROUP BY age,payment_method  ORDER BY age;

-- FOR PAYMENT METHOD RELATION WITH OTHER COLUMNS USING AGE TOTAL_TRANSACTION GROUP BY GENDER AGE PRICE,PAYMENT_METHOD ORDER BY GENDER AGE PRICE.
SELECT gender,age,price,payment_method, COUNT(*) AS Total_transaction FROM customer GROUP BY gender,age,price,payment_method ORDER BY gender,age,price;

-- FOR PAYMENT METHOD RELATION WITH OTHER COLUMNS USING (MIN) AGE TOTAL_TRANSACTION GROUP BY GENDER AGE PRICE,PAYMENT_METHOD ORDER BY GENDER AGE PRICE ASC.
SELECT gender,age,price,payment_method, MIN(payment_method) FROM customer GROUP BY gender,age,price,payment_method ORDER BY gender,age,price,payment_method ASC;

-- FOR PAYMENT METHOD RELATION WITH OTHER COLUMNS USING (MAX) AGE TOTAL_TRANSACTION GROUP BY GENDER AGE PRICE,PAYMENT_METHOD ORDER BY  PAYMENT_METHOD DESC.
SELECT gender,age,price,payment_method, MAX(payment_method) FROM customer GROUP BY gender,age,price,payment_method ORDER BY payment_method DESC;

-- FOR PAYMENT METHOD RELATION WITH OTHER COLUMNS USING (MAX) AGE TOTAL_TRANSACTION GROUP BY GENDER AGE PRICE,PAYMENT_METHOD ORDER BY  PAYMENT_METHOD ASC.
SELECT gender,age,price,payment_method, MIN(payment_method) FROM customer GROUP BY gender,age,price,payment_method ORDER BY payment_method ASC;


-- 10. How is the distribution of the payment method?

SELECT payment_method, COUNT(*) AS Total_transaction FROM customer GROUP BY payment_method ORDER BY Total_transaction;

SELECT category,payment_method, COUNT(*) AS Total_transaction FROM customer GROUP BY category,payment_method ORDER BY Total_transaction;

SELECT payment_method, COUNT(payment_method) AS TOtal_transaction FROM customer GROUP BY payment_method ORDER BY Total_transaction DESC;

SELECT price,payment_method, COUNT(*) AS Total_transaction FROM customer GROUP BY price,payment_method ORDER BY Total_transaction ASC;