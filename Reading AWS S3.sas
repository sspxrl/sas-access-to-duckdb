/***********************************************************************/
/*** This demo showcases the read capabilities with AWS S3 bucket.   ***/
/*** The S3 bucket contains NYC taxi trips parquet datasets.         ***/
/***           yellow_tripdata_2020-04.parquet (size: 4 MB)          ***/
/***********************************************************************/

options fullstimer;

/* Add to Autoexec file */
%let aws_key_id = '{insert-your-aws-key-id}';
%let aws_secret = '{insert-your-aws-secret}';
%let aws_region = '{insert-your-aws-region}'; /* e.g. 'us-east-1' */

/* SASIODUK libname statement */
libname duklib duckdb;

PROC SQL;
	/* connect using the DuckDB configuration profile */
    CONNECT USING duklib;

    /***************************************************************************/
    /* This block runs inside DuckDB:                                          */
    /***************************************************************************/ 
    EXECUTE (

		/*  Prepare DuckDB inside SAS to support cloud-based data access. */
        SET extension_directory = '/tmp/.extensions';
        INSTALL httpfs;
        LOAD httpfs;
        INSTALL aws;
        LOAD aws;

        /* Create an S3 credential secret (called secret2) so the database     */ 
        /* engine can authenticate with AWS and access the specified S3 bucket */ 
        CREATE OR REPLACE SECRET secret2 (
            TYPE s3,
            PROVIDER config,
            KEY_ID &aws_key_id.,
            SECRET &aws_secret.,
            REGION &aws_region.
        );
    ) BY duklib;

    /* select 10 rows */
    SELECT * FROM CONNECTION TO duklib (
        SELECT *
        FROM 's3://your-bucket-name/nyc-tlc/yellow/2020/yellow_tripdata_2020-04.parquet'
        LIMIT 10
    );
QUIT;





