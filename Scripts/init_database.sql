/*
-------------------------------------------------------------
 Script: init_database.sql
-------------------------------------------------------------
 Purpose:
   Sets up the DataWarehouse database from scratch. If a database with that name is already there, it gets removed first and then created again. After that, it adds the three
   schemas I use for the layers: bronze, silver and gold.

 warning:
   Running this wipes out the existing DataWarehouse database and everything in it. There's no undo, so take a backup
   first if you have data you want to keep.
-------------------------------------------------------------
*/

USE master;
GO

-- Drop and recreate the 'DataWarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouse')
BEGIN
    ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouse;
END;
GO

-- Create the 'DataWarehouse' database
CREATE DATABASE DataWarehouse;
GO

USE DataWarehouse;
GO

-- Create Schemas
CREATE SCHEMA bronze;
GO

CREATE SCHEMA silver;
GO

CREATE SCHEMA gold;
GO
