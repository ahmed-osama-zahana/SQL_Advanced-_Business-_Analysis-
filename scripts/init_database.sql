
CREATE  DATABASE Analytics_DB;
GO

USE Analytics_DB;

IF OBJECT_ID ('Fact_Sales','U') IS NOT NULL 
   DROP TABLE FactSales

-- Create Table: Fact_Sales
CREATE TABLE Fact_Sales(
    order_number NVARCHAR(50),
    product_key INT,
    customer_key INT,
    order_date DATE,
    shipping_date DATE,
    due_date DATE,
    sales_amount DECIMAL(18,2),
    quantity INT,
    price DECIMAL(18,2)
);
GO


IF OBJECT_ID ('Dim_Customers','U') IS NOT NULL 
   DROP TABLE Dim_Customers;


CREATE TABLE Dim_Customers (
    customer_key INT PRIMARY KEY,
    customer_id INT,
    customer_number NVARCHAR(50),
    first_name NVARCHAR(100),
    last_name NVARCHAR(100),
    country NVARCHAR(50),
    marital_status NVARCHAR(20),
    gender NVARCHAR(20),
    birthdate DATE,
    create_date DATE
);



IF OBJECT_ID ('Dim_Products','U') IS NOT NULL  
   DROP TABLE Dim_Customers;


-- Create Table: Dim_Products
CREATE TABLE Dim_Products (
    product_key INT PRIMARY KEY,
    product_id INT,
    product_number NVARCHAR(50),
    product_name NVARCHAR(200),
    category_id NVARCHAR(50),
    category NVARCHAR(100),
    subcategory NVARCHAR(100),
    maintenance NVARCHAR(50),
    cost DECIMAL(18,2),
    product_line NVARCHAR(50),
    start_date DATE
);


-- Load Fact Sales
BULK INSERT Fact_Sales
FROM 'E:\Data engneering projects\sql-data-analytics-project\datasets\flat-files\fact_sales.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');
GO

-- Load Customers
BULK INSERT Dim_Customers
FROM 'E:\Data engneering projects\sql-data-analytics-project\datasets\flat-files\dim_customers.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');

-- Load Products
BULK INSERT Dim_Products
FROM 'E:\Data engneering projects\sql-data-analytics-project\datasets\flat-files\dim_products.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDTERMINATOR = ',', ROWTERMINATOR = '\n');




