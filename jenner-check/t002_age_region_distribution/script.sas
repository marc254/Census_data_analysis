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

data project.limited;
	set project.demographic (keep = ID Q215P Q2P15 Q2P13M1 AGE REGION Q4P42 Q4P4A Q4P4B Q4P4C Q4P4D Q4P4E Q4P4F);	
run;

*creating format for age variable;
proc format;
	value agegrp .			= 'N/A'
				 Low - 13 	= 'Kid'
				 14 - 17	= 'Youth'
				 18 - 29	= 'Young Adult'
				 30 - 64	= 'Adult'
				 65 - High	= 'Senior';
run;

title 'Distribution of people by age group';
proc freq data = project.limited;
	table AGE;
	format AGE agegrp.;
run;

proc sgplot data = project.limited;
	vbar AGE;
	format AGE agegrp.;
run;

proc sgplot data = project.limited;
	histogram AGE;
	density AGE;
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

title 'Distribution of people by region';
proc freq data = project.limited;
	table region;
	format region regionfmt.;
run;

proc sgplot data = project.limited;
	vbar region;
	format region regionfmt.;
run;
