TITLE 'TEST OF INDEPENDENCE';
PROC FREQ DATA = project.Bank_Churn_Data;
 TABLE Gender*Exited/CHISQ NOROW NOCOL;
RUN;
PROC ANOVA DATA = project.Bank_Churn_Data;
 CLASS Gender;
 MODEL Exited=Gender;
RUN;
