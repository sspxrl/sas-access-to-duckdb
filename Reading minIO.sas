/************************************************************************/
/*** This demo showcases the read capabilities with minIO.            ***/
/*** Test by reading in 10 records                                    ***/
/************************************************************************/

/* DuckDB libname statement */
libname ducklib DuckDB;

options noquotelenmax;

proc sql;
    /* connect using the DuckDB configuration profile */
	connect using ducklib;

	/***************************************************************************/
    /* This block runs inside DuckDB:                                          */
    /***************************************************************************/
    EXECUTE (
        set extension_directory= '/tmp/.extensions';
        install httpfs;
        load httpfs;

        /* inject sas macros into the duckDB query for the secure s3 credentials */
        set s3_region = 'us-east-1';
        set s3_url_style = 'path';
        set s3_endpoint = 'minio-XXXXXXXXXX.minio.svc.cluster.local:9000';
        set s3_access_key_id = 'my_user';
        set s3_secret_access_key = 'my_password';
        set s3_use_ssl = true;

	CREATE OR REPLACE SECRET secretminio (
            TYPE s3,
            PROVIDER config,
            KEY_ID 'my_user',
            SECRET 'my_password',
            REGION 'us-east-1'
        );
    ) by ducklib;

    /* store the results in a sas table */
	create table minIOoutput as
	select * from connection to ducklib (
		select * from 
		's3://test/*.parquet'
		limit 10
    );
quit;
