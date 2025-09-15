/************************************************************************/
/*** This demo showcases the read capabilities with ICEBERG.          ***/
/*** The ICEBERG folder contains NYC taxi trips parquet datasets.     ***/
/***     00000-0-650c4ce5-007b-408d-a264-0efc5f7fe8fa.parquet   61MB  ***/
/***     00000-0-acd767db-699d-4276-8723-7dc1100d7b4e.parquet   53MB  ***/
/************************************************************************/

/* DuckDB libname statement */
libname duklib DuckDB;


PROC SQL;
    /* connect using the DuckDB configuration profile */
	connect using duklib;

    /***************************************************************************/
    /* This block runs inside DuckDB:                                          */
    /***************************************************************************/ 
	EXECUTE (
			SET extension_directory = '/tmp/.extensions';
			INSTALL httpfs;
			LOAD httpfs;
            /* install and load the DuckDB Iceberg extension */
			INSTALL iceberg;
			LOAD iceberg;
			SET unsafe_enable_version_guessing = true;
	) by duklib;

    /* Use DuckDB’s iceberg_scan function to read an Apache Iceberg table and count the number of rows */
	SELECT * FROM connection TO duklib (
		SELECT count(*)
	    FROM
	      iceberg_scan('/data-netapp-ultra/data/iceberg/warehouse/default.db/taxi_dataset', 
					   allow_moved_paths = true)
	);
QUIT;


PROC SQL;
    /* connect using the DuckDB configuration profile */
	connect using duklib;

	/***************************************************************************/
    /* This block runs inside DuckDB:                                          */
    /***************************************************************************/
	EXECUTE (
			SET extension_directory = '/tmp/.extensions';
			INSTALL httpfs;
			LOAD httpfs;
		    /* install and load the DuckDB Iceberg extension */
			INSTALL iceberg;
			LOAD iceberg;
			SET unsafe_enable_version_guessing = true;
	) by duklib;

	SELECT * FROM connection TO duklib (
		SELECT *
	    FROM
		  /* Use DuckDB’s iceberg_scan function to read 100 rows from an Apache Iceberg table */
	      iceberg_scan('/data-netapp-ultra/data/iceberg/warehouse/default.db/taxi_dataset', 
                       allow_moved_paths = true)
		LIMIT 100
	);
QUIT;