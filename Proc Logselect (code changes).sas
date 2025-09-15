/***********************************************************************/
/*** This demo highlights the improvements in performance over time. ***/
/*** Run this demo section by section. Highlight the codes to run.   ***/
/***       PART 1: Pre  2025.07 (before DuckDB)                      ***/
/***       PART 2: Post 2025.07 (after DuckDB)                       ***/
/***********************************************************************/
options fullstimer;

/***********************************************************************/
/***       PART 1: Pre  2025.07 (before DuckDB)                      ***/
/***********************************************************************/
/* PARQUET libname statement */
libname plib parquet "/data-netapp-ultra/data/demo-quickstart/parqdata";

proc contents data=plib.nocars;
quit;

/* SAS libname statement */
libname slib '/data-netapp-ultra/scratch/demo-quickstart/output';

/* Copy parquet to sas dataset (takes about 45 secs to copy) */
data slib.nocars;
	set plib.nocars;
run;

/* Run proc logselect on sas dataset (takes another 45 secs to run) */
proc logselect data=slib.nocars;
	class model;
	model cost=mpg;
	output out=work.outputsas;
run;


/* Scroll down */





/***********************************************************************/
/***       PART 2: Post 2025.07 (after DuckDB)                       ***/
/***********************************************************************/

/* DuckDB libname statement */
libname duklib duckdb  
		file_type=parquet
		file_path="/data-netapp-ultra/data/demo-quickstart/parqdata";

proc contents data=duklib.nocars;
quit;

/* Run proc logselect on parquet dataset with DuckDB (takes only 0.64 secs) */
proc logselect data=duklib.nocars;
	class model;
	model cost=mpg;
	output out=work.outputduck;
run;






