PROC MEANS DATA = project.Bank_Churn_Data MAXDEC=2 N NMISS MIN MEDIAN MAX STD CV CLM;
VAR CreditScore Age Tenure Balance NumOfProducts HasCrCard IsActiveMember EstimatedSalary Exited;
RUN;
