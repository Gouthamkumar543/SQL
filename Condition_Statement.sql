#Deletw will allows us to remove particular set of rows 
#truncate will remove all the data points but keeps the structure intqact
#Drop will remove data points and structure , noting will remain


SHOW DATABASES;

USE ecommerce_db;

#To get all the Items from the data
SELECT * FROM order_items WHERE price > 2500;

#To get only specific column nfrom the data
SELECT payment_date, amount, payment_method FROM payments WHERE amount > 2500;

#To see all the details without any condition
SELECT * FROM customers;

#To get data based on string or categorical values
SELECT * FROM customers 
WHERE city = "Hyderabad"

