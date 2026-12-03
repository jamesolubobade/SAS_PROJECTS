TITLE "BINNING VARIABLE AGE";
PROC FORMAT;
 VALUE AGEGROUP LOW - 25 = 'GenZ'
            26 - 41 = 'Millenials'
			42 - 57 = 'GenX'
			58 - 76 = 'Boomer'
			77- HIGH = 'Post War'
			;
RUN;
TITLE "AGE GROUP";
PROC FREQ DATA = project.Bank_Churn_Data;
 TABLE Age;
 FORMAT Age AGEGROUP.;
RUN;
