
/*------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------
                            create database and schema
--------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------
script purpose:-

        this script create a new database named 'DataWareHouse' after checking if it already exist.
        if the database exist, it is droped and recreated.Addiontally ,the script set up three level
        schemas within the database :'bronze','silver','gold'.


warning : -
        
        running the scripts will drop the entire database 'DataWareHouse'if it exist.
        all the data in the database will be permanent deleted.proceed with caution 
        and ensure you have proper backups before running the script
*/

use master;
go


--drop and recreate the 'datawarehouse' database
if exists (select 1 from sys.databases where name = 'DataWareHouse')
begin
    alter database DataWareHouse set single_user with rollback immediate ;
    drop database DataWareHouse
end;

--create database DataWareHouse
create database DataWareHouse;

use DataWareHouse;

create schema bronze;
go

create schema silver;
go

create schema gold;
go












