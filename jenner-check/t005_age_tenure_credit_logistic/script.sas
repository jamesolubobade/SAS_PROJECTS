data project.Bank_Churn_Data;
set project.Bank_Churn_Data;
length AGECAT $20;
if Age <=25 then
do;
AGECAT = "GenZ";
end;
else if 26<= Age <= 41 then
do;
AGECAT = "Millenials";
end;
else if 42<= Age <= 57 then
do;
AGECAT = "GenX";
end;
else if 58<= Age <= 76 then
do;
AGECAT = "Boomer";
end;
else
do;
AGECAT= "Post War";
end;
data project.Bank_Churn_Data;
set project.Bank_Churn_Data;
length TENURECAT $20;
if Tenure <=2 then
do;
TENURECAT = "GRP A";
end;
else if 2<= Tenure <= 4 then
do;
TENURECAT = "GRP B";
end;
else if 4<= Tenure <= 6 then
do;
TENURECAT = "GRP C";
end;
else if 6<= Tenure <= 8 then
do;
TENURECAT = "GRP D";
end;
else
do;
TENURECAT= "GRP E";
end;
data project.Bank_Churn_Data;
set project.Bank_Churn_Data;
length CREDITSCORECAT $20;
if CreditScore <=579 then
do;
CREDITSCORECAT = "PoorScore";
end;
else if 580<= CreditScore <= 669 then
do;
CREDITSCORECAT = "FairScore";
end;
else if 670<= CreditScore <= 739 then
do;
CREDITSCORECAT = "GoodScore";
end;
else if 740<= CreditScore <= 799 then
do;
CREDITSCORECAT = "VeryGoodScore";
end;
else
do;
CREDITSCORECAT= "ExcellentScore";
end;
data project.Bank_Churn_Data;
set project.Bank_Churn_Data;
length ESTSALCAT $20;
if EstimatedSalary <=50000 then
do;
ESTSALCAT = "SALARYGRP A";
end;
else if 50001<= EstimatedSalary <= 100000 then
do;
ESTSALCAT = "SALARYGRP B";
end;
else if 100001<= EstimatedSalary <= 150000 then
do;
ESTSALCAT = "SALARYGRP C";
end;
else if 150001<= EstimatedSalary <= 200000 then
do;
ESTSALCAT = "SALARYGRP D";
end;
TITLE "RUNNING A LOGISTICS REGRESSION MODEL WITH INTERACTIONS";
PROC LOGISTIC DATA = project.Bank_Churn_Data plots(only) =(roc oddsratio);
	CLASS CREDITSCORECAT (PARAM=REF REF='GoodScore')
          Geography (PARAM=REF REF='Germany')
		  Gender (PARAM=REF REF ="Female")
		  AGECAT(PARAM =REF REF ="Boomer")
		  TENURECAT(PARAM =REF REF ="GRP A")
		  ESTSALCAT(PARAM =REF REF ="SALARYGRP C")  ;
	MODEL Exited (EVENT="1") = CREDITSCORECAT Geography Gender AGECAT TENURECAT ESTSALCAT/ CLODDS =PL;
	ODDSRATIO CREDITSCORECAT;
	ODDSRATIO Geography;
    ODDSRATIO Gender;
	ODDSRATIO AGECAT;
	ODDSRATIO TENURECAT;
	ODDSRATIO ESTSALCAT;
RUN;QUIT;



