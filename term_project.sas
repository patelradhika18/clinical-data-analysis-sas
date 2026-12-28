/* 1. Read Initial Study Data */
filename study1 "C:\1_SAS\Initial study data.csv";
data initial;
infile study1 dsd missover firstobs=1;
input Patient_ID Age State $ Length_of_Stay Total_Charge;
run;
proc print data= initial;
run;


/* 2. Read Final Study Data */
filename study2 "C:\1_SAS\Final study data.csv";
data final;
infile study2 dsd missover firstobs=1;
input Patient_ID Site $ Group $ Test_Score;
run;
proc print data=final;
run;


/* 3. removing N/A values and putting as missing data  */ 
data study2_cleaned;
infile study2 dsd missover firstobs=1;
input Patient_ID Site $ Group $ Test_Score;

if Group = 'n/a' or Group = 'N/a' then Group = '';
else Group = Group;

if Site = 'n/a' or Site = 'N/a' then Site = '';
else Site = Site;
run;
proc print data=study2_cleaned;
run;


/* 4. Sort both datasets by Patient_ID and merge the data sets */
proc sort data=initial; 
by Patient_ID; 
run;
proc sort data=study2_cleaned;   
by Patient_ID; 
run;


data merged;
merge initial(in=a) study2_cleaned(in=b);
by Patient_ID;
if a and b;
run;

proc print data=merged;
run;


/* 5. Sample 1,000 rows (SRS, no seed) */
proc surveyselect 
data=merged out=sampled method=srs sampsize=1000;
run;

proc print data= sampled;
run;


/* Export as a CSV file */
proc export 
data=sampled
outfile="C:\1_SAS\sampled_data.csv"
dbms=csv
replace;
run;


/* 6. Descriptive statistics for categorical variables */
proc freq data=sampled;
tables Group Site State Group*Site;
run;


/* 7. Descriptive statistics for numeric variables */
proc means data=sampled n nmiss mean std median min max;
var Test_Score Age Length_of_Stay Total_Charge;
run;

proc means data=sampled n mean std median min max;
class Group Site;
var Test_Score;
run;


/* 8. Check normality of Test_Score  */
proc univariate data=sampled normal;
var Test_Score;
histogram Test_Score / normal;
run;

/* 9. Two-Way ANOVA with Tukey Post-Hoc Comparisons (3 groups across 3 sites) */

proc glm data=sampled;
class Group Site;
model Test_Score = Group Site Group*Site;
means Group Site / tukey;
run;
quit;
