-- Create login
CREATE LOGIN SHIVA WITH PASSWORD = 'raju123';
GO

use RajuDB

SELECT name FROM sys.databases;

USE RajuDB;
CREATE USER raju_user FOR LOGIN SHIVA;
ALTER ROLE db_owner ADD MEMBER raju_user;

select * from product_details;
