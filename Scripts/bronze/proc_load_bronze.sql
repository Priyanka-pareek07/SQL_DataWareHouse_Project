
/*
================================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
================================================================================

Script Purpose:
    This stored procedure loads data into the 'bronze' schema from external CSV files.
    It performs the following actions:
        - Truncates the bronze tables before loading data.
        - Uses the 'BULK INSERT' command to load data from CSV files to bronze tables.

Parameters:
    None.
    This stored procedure does not accept any parameters or return any values.

Usage Example:
    EXEC bronze.load_bronze;

================================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze
AS
BEGIN

    DECLARE 
        @start_time DATETIME,
        @end_time DATETIME,
        @start_batch_time datetime,
        @end_batch_time datetime;


    BEGIN TRY
    set @start_batch_time = getdate();
        PRINT '================================================================';
        PRINT 'Loading Bronze Layer';
        PRINT '================================================================';

        ------------------------------------------------------------
        -- Loading CRM Tables
        ------------------------------------------------------------

        PRINT '----------------------------------------------------------------';
        PRINT 'Loading CRM Tables';
        PRINT '----------------------------------------------------------------';

        ------------------------------------------------------------
        -- CRM CUSTOMER INFO
        ------------------------------------------------------------

        TRUNCATE TABLE bronze.crm_cust_info;

        SET @start_time = GETDATE();

        BULK INSERT bronze.crm_cust_info
        FROM 'C:\Users\Administrator\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '----------------------------------------------------------------';


        ------------------------------------------------------------
        -- CRM PRODUCT INFO
        ------------------------------------------------------------

        TRUNCATE TABLE bronze.crm_prd_info;

        SET @start_time = GETDATE();

        BULK INSERT bronze.crm_prd_info
        FROM 'C:\Users\Administrator\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '----------------------------------------------------------------';


        ------------------------------------------------------------
        -- CRM SALES DETAILS
        ------------------------------------------------------------

        TRUNCATE TABLE bronze.crm_sales_details;

        SET @start_time = GETDATE();

        BULK INSERT bronze.crm_sales_details
        FROM 'C:\Users\Administrator\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '----------------------------------------------------------------';


        ------------------------------------------------------------
        -- Loading ERP Tables
        ------------------------------------------------------------

        PRINT '----------------------------------------------------------------';
        PRINT 'Loading ERP Tables';
        PRINT '----------------------------------------------------------------';


        ------------------------------------------------------------
        -- ERP CUSTOMER AZ12
        ------------------------------------------------------------

        TRUNCATE TABLE bronze.erp_cust_az12;

        SET @start_time = GETDATE();

        BULK INSERT bronze.erp_cust_az12
        FROM 'C:\Users\Administrator\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '----------------------------------------------------------------';


        ------------------------------------------------------------
        -- ERP LOCATION A101
        ------------------------------------------------------------

        TRUNCATE TABLE bronze.erp_loc_a101;

        SET @start_time = GETDATE();

        BULK INSERT bronze.erp_loc_a101
        FROM 'C:\Users\Administrator\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';

        PRINT '----------------------------------------------------------------';


        ------------------------------------------------------------
        -- ERP PRODUCT CATEGORY
        ------------------------------------------------------------

        TRUNCATE TABLE bronze.erp_px_cat_g1v2;

        SET @start_time = GETDATE();

        BULK INSERT bronze.erp_px_cat_g1v2
        FROM 'C:\Users\Administrator\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
        WITH
        (
            FIRSTROW = 2,
            FIELDTERMINATOR = ',',
            TABLOCK
        );

        SET @end_time = GETDATE();

        PRINT '>> Load duration: '
            + CAST(DATEDIFF(SECOND, @start_time, @end_time) AS NVARCHAR(20))
            + ' seconds';
        set @end_batch_time = getdate();
        print '================================================================'
        print'Loading Bronze Layer is Completed';
        print'Total Load Duartion ' + cast(datediff(second, @start_batch_time,@end_batch_time) as nvarchar) + 'seconds';
        PRINT '----------------------------------------------------------------';

        PRINT 'Bronze Layer Loading Completed Successfully';

    END TRY

    BEGIN CATCH

        PRINT '----------------------------------------------------------------';
        PRINT 'ERROR OCCURRED DURING LOADING BRONZE LAYER';
        PRINT 'ERROR MESSAGE: ' + ERROR_MESSAGE();
        PRINT 'ERROR NUMBER: ' + CAST(ERROR_NUMBER() AS NVARCHAR(20));
        PRINT 'ERROR STATE: ' + CAST(ERROR_STATE() AS NVARCHAR(20));
        PRINT '----------------------------------------------------------------';

    END CATCH

END;
GO


exec bronze.load_bronze
