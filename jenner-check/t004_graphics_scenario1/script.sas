/* libname rc is assigned in autoexec.sas (sample data stands in for the original SAS DB folder) */


data s1; set rc.annual_impacts_scenario1; 
	format proposed_br_rev dollar.;
	format rev_diff dollar.;
	format pct_diff percent.;
run;

proc sort data = s1; by district meter_size; run;


**Option 2 for graphical output**;

	**Scenario 1 Rates*;


ods pdf close;
ods pdf file = 'Customer Bill Impacts - Scenario 1.pdf' startpage = no;
ods graphics on / reset = all width = 4.7in;
ods pdf columns = 2;

options orientation = landscape;

proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 5/8" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '5/8';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;

proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 5/8+" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '5/8 +';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;


ods pdf startpage = now;
proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 3/4" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '3/4';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;

ods pdf startpage = now;
proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 1" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '1';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;

ods pdf startpage = now;
proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 1 1/2" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '1 1/2';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;

ods pdf startpage = now;
proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 2" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '2';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;

ods pdf startpage = now;
proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 4" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '4';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;

ods pdf startpage = now;
proc sgplot data = s1  noborder;
	title 'Individual Customer Impacts - 6" Meters';
	label pct_diff = 'Annual Percentage Impact' rev_diff = 'Annual Dollar Impact';
	where meter_size = '6';
	by district;
	scatter x = pct_diff y = rev_diff;
	xaxis grid; yaxis grid;
run;






ods pdf close;
