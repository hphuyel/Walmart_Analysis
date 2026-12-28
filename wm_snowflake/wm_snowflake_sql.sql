-- Walmnart Analysis Project Snowflake SQL query

WALMARTMINI.RAW_SILVER-- Code to set up integration between snowflake and aws

-- set up role as ACCOUNTADMIN
USE ROLE ACCOUNTADMIN;

-- set up warehouse as COMPUTE_WH
USE WAREHOUSE COMPUTE_WH;

-- Create Database 
CREATE OR REPLACE DATABASE WALMARTMINI;

-- Use walmartmini database
USE DATABASE WALMARTMINI;

-- Create raw, sliver, and gold schema
CREATE OR REPLACE SCHEMA RAW;
CREATE OR REPLACE SCHEMA SILVER;
CREATE OR REPLACE SCHEMA GOLD;

-- Create storage integration
CREATE OR REPLACE STORAGE INTEGRATION WALMARTMINI_INT
TYPE = EXTERNAL_STAGE
STORAGE_PROVIDER = 'S3'
ENABLED = TRUE
STORAGE_AWS_ROLE_ARN = 'arn:aws:iam::342009928318:role/walmartmini-snowflake-role'
STORAGE_ALLOWED_LOCATIONS = ('s3://walmartmini-data-bucket'); -- s3://walmartmini-data-bucket 

-- Describe Storage integration
DESC INTEGRATION WALMARTMINI_INT;


-- #############################################
-- Code to Setup the snowflake walmart_cp table
-- #############################################
--Setup the Role as ACCOUNTADMIN
USE ROLE ACCOUNTADMIN;

--Setup the Warehouse as COMPUTE_WH
USE WAREHOUSE COMPUTE_WH;

-- Use walmartmini database
USE DATABASE WALMARTMINI;

-- Use RAW schema
USE SCHEMA RAW;


-- Tell snowflake how to read store dataset creating a file format
CREATE OR REPLACE FILE FORMAT WALMART_CSV_FORMAT
TYPE = CSV
SKIP_HEADER = 1
FIELD_DELIMITER = ','
FIELD_OPTIONALLY_ENCLOSED_BY = '"'
EMPTY_FIELD_AS_NULL = TRUE
NULL_IF = ('NA', 'N/A', 'NULL', 'null', '')
ERROR_ON_COLUMN_COUNT_MISMATCH = FALSE;

-- drop WALMARTMINI.RAW.WALMART_STORE_CSV_FORMAT;

-- Validate storage integration 
SHOW STORAGE INTEGRATIONS;

-- Create external stage
CREATE OR REPLACE STAGE WALMART_STAGE
URL = 's3://walmartmini-data-bucket'
STORAGE_INTEGRATION = WALMARTMINI_INT
FILE_FORMAT = WALMART_CSV_FORMAT;

-- Verify connection
LIST @WALMART_STAGE;


-- #####################################################
-- Code to Setup the Integration between Snowflake & DBT
-- #####################################################
 
--Setup the Role as ACCOUNTADMIN
USE ROLE ACCOUNTADMIN;
 
--Setup the Warehouse as COMPUTE_WH
USE WAREHOUSE COMPUTE_WH;
 
--Alter the use to assign the rsa public key
-- ALTER USER <YOUR_snowflake_login_NAME> SET RSA_PUBLIC_KEY='<YOUR_RSA-PUBLIC-KEY>';
ALTER USER SRIHARI SET RSA_PUBLIC_KEY='
;


-- ##################################
-- Create stores, department, and fact tables in raw schema
USE ROLE ACCOUNTADMIN;
 
--Setup the Warehouse as COMPUTE_WH
USE WAREHOUSE COMPUTE_WH;

USE DATABASE WALMARTMINI;

USE SCHEMA RAW;


CREATE OR REPLACE TABLE STORES (
    STORE NUMBER,
    TYPE VARCHAR(10),
    SIZE NUMBER
);

CREATE OR REPLACE TABLE DEPARTMENT (
    STORE NUMBER,
    DEPT NUMBER,
    DATE DATE,
    WEEKLY_SALES FLOAT,
    ISHOLIDAY BOOLEAN
);

CREATE OR REPLACE TABLE FACT (
    STORE NUMBER,
    DATE DATE,
    TEMPERATURE FLOAT,
    FUEL_PRICE FLOAT,
    MARKDOWN1 FLOAT,
    MARKDOWN2 FLOAT,
    MARKDOWN3 FLOAT,
    MARKDOWN4 FLOAT,
    MARKDOWN5 FLOAT,
    CPI FLOAT,
    UNEMPLOYMENT FLOAT,
    ISHOLIDAY BOOLEAN
);

-- Validate data loaded from stage to tables in RAW schema
USE DATABASE WALMARTMINI;
USE SCHEMA RAW_SILVER;

SELECT * FROM STORES LIMIT 2;

SELECT * FROM DEPARTMENT LIMIT 2;

SELECT * FROM FACT LIMIT 2;WALMARTMINI.SILVER

SELECT COUNT(*) FROM WALMART_DATE;

SELECT COUNT(*) FROM DEPARTMENT;

SELECT COUNT(*) FROM FACT;

-- Check autorization permission

-- USE DATABASE WALMARTMINI;
-- USE SCHEMA RAW;

-- SHOW TABLES LIKE 'FACT' IN SCHEMA WALMARTMINI.RAW;
-- SELECT
--     CURRENT_ROLE(),
--     CURRENT_DATABASE(),
--     CURRENT_SCHEMA();

-- SHOW GRANTS ON TABLE WALMARTMINI.RAW.FACT;
-- SHOW GRANTS ON TABLE WALMARTMINI.RAW.ORDERS;


-- SELECT
--     CURRENT_USER(),
--     CURRENT_ROLE(),
--     CURRENT_DATABASE(),
--     CURRENT_SCHEMA();


USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE DATABASE WALMARTMINI;
USE SCHEMA RAW_SILVER;

-- Validating data of walmart_date table in silver layer
SELECT * FROM WALMARTMINI.RAW_SILVER.WALMART_DATE;


-- Validating data of walmart_store table in silver layer
SELECT * FROM WALMARTMINI.RAW_SILVER.WALMART_STORE;

-- Validating data of walmart_fact table in silver layer
SELECT * FROM WALMARTMINI.RAW_SILVER.WALMART_FACT;

-- Upload walmart logo image into snowflake
USE ROLE ACCOUNTADMIN;
USE WAREHOUSE COMPUTE_WH;
USE DATABASE WALMARTMINI;
USE SCHEMA RAW_SILVER;
USE STAGE ASSETS;

-- Create ASSETS stage under RAW_SILVER schema
CREATE OR REPLACE STAGE ASSETS
  DIRECTORY = (ENABLE = TRUE)
  ENCRYPTION = (TYPE = 'SNOWFLAKE_SSE');


