/* Stand-in for the author's demographic.sas7bdat: 60 deterministic rows with the same variable names. */
libname project '.';
data project.demographic;
	do ID = 1 to 60;
		AGE = mod(ID*7, 85) + 1;
		REGION = mod(ID, 8) + 1;
		Q215P = mod(ID, 3);
		if mod(ID, 11) = 0 then Q215P = .;
		Q2P15 = mod(ID, 2);
		Q2P13M1 = mod(ID, 4) + 1;
		Q4P42 = (mod(ID, 9) = 0);
		Q4P4A = (mod(ID, 13) = 0);
		Q4P4B = .; Q4P4C = (mod(ID, 17) = 0); Q4P4D = .; Q4P4E = .; Q4P4F = (mod(ID, 19) = 0);
		Q2P17 = mod(ID, 11) + 1;
		if mod(ID, 7) = 0 then Q2P17 = .;
		Q2P6 = mod(ID, 5);
		Q4P3 = .;
		if mod(ID, 3) ne 0 then Q4P3 = mod(ID, 2);
		Q4P6 = .;
		if Q4P3 ne 1 then Q4P6 = mod(ID, 24) + 1;
		output;
	end;
run;

data project.job;
	set project.demographic (keep = Q2P17 AGE Q2P13M1 Q2P6 REGION Q4P42 Q4P4A Q4P4B Q4P4C Q4P4D Q4P4E Q4P4F Q4P6 Q4P3);
run;

proc format;
	value regionfmt 1 = 'North Puget' 
					2 = 'West Balance' 
					3 = 'King'
					4 = 'Other Puget Metro' 
					5 = 'Clark'
					6 = 'East Balance'
					7 = 'Spokane'
					8 = 'Tri-cities';
run;

proc format;
	value jobfmt 0 = 'No'
		  1 = 'Yes';
run;

PROC SQL;
 CREATE TABLE project.job_2 AS
 SELECT * , COALESCE (Q4P3 ,0 )AS had_job
 FROM project.job
;
QUIT;

proc freq data = project.job_2;
	table Had_job;
run;

title 'Region by employment';
proc freq data = project.job_2;
	table had_job * region;
	format region regionfmt.;
	format had_job jobfmt.;
run;	

proc sgplot data = project.job_2;
	vbar region / group = had_job;
	format region regionfmt.;
	format had_job jobfmt.;
run;
