TITLE "BINNING VARIABLE CREDIT SCORE";
PROC FORMAT;
 VALUE CREDITSCOREGRP LOW - 579 = 'PoorScore'
            580 - 669 = 'FairScore'
			670 - 739 = 'GoodScore'
			740 - 799 = 'VeryGoodScore'
			800 - HIGH = 'ExcellentScore'
			;
RUN;
TITLE "CREDIT SCORE GROUP";
PROC FREQ DATA = project.Bank_Churn_Data;
 TABLE CreditScore;
 FORMAT CreditScore CREDITSCOREGRP.;
RUN;
