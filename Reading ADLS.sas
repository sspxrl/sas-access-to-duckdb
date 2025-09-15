/***********************************************************************/
/*** This demo showcases the read capabilities with ADLS.            ***/
/*** The ADLS container contains 2 parquet datasets.                 ***/
/***       /demo/data/yellow_tripdata_2019-10.parquet (size: 100MB)  ***/
/***       /demo/data/yellow_tripdata_2020-04.parquet (size: 4.24MB) ***/
/***********************************************************************/

/* DuckDB libname statement */
libname duklib DuckDB;


PROC SQL;
    /* connect using the DuckDB configuration profile */
	connect using duklib;
  
    /***************************************************************************/
    /* This block runs inside DuckDB:                                          */
    /***************************************************************************/ 
	EXECUTE (

    		/*  Prepare DuckDB inside SAS to support cloud-based data access. */                                     
			SET extension_directory = '/tmp/.extensions';
			INSTALL httpfs;
			LOAD httpfs;
			INSTALL azure;
			LOAD azure;

			/* Authenticate to Azure using Managed Identity (secure and cloud-native)  */
			CREATE OR REPLACE SECRET secret2 (
    			TYPE         azure,
                PROVIDER     credential_chain,
                CHAIN        managed_identity,
     			ACCOUNT_NAME 'myblobtest' /* ADLS2 storage account name */
			);
	) by duklib;

    /* Read Parquet files directly from Azure Data Lake Storage (ADLS2). */
	SELECT * FROM connection TO duklib (
		SELECT *
	    FROM
	      'abfss://demo/data/*.parquet' 
	    LIMIT 10
	);
QUIT;