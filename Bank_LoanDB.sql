SELECT * FROM  bank_loandb.bank_data;


SELECT * FROM bank_loandb.bank_data LIMIT 0, 1000;

####  Total Collection  ####
SELECT 
    SUM(`Total Pymnt`) AS Total_Collection
FROM 
    bank_loandb.bank_data;
    
    
    ####  Total Interest  ####
SELECT 
    SUM(`Total Rec Int`) AS Total_Interest
FROM 
    bank_loandb.bank_data;
    
    
####  Default Loan Count  ####
SELECT 
    COUNT(*) AS Default_Loan_Count
FROM 
    bank_loandb.bank_data
WHERE 
    `Is Default Loan` = 'Yes';


#### Grade-Wise Loan ####
SELECT 
    Grade,
    COUNT(`Account ID`) AS Grade_Wise_Loan_Count,
    SUM(`Loan Amount`) AS Grade_Wise_Loan
FROM 
    bank_loandb.bank_data
GROUP BY 
    Grade
ORDER BY 
    Grade ASC;
    
    ####  State-Wise Loan Distribution  ####
    SELECT 
    `State Name` AS State_Name,
    COUNT(`Account ID`) AS Loan_Count,
    SUM(`Loan Amount`) AS State_Wise_Loan_Distribution
FROM 
    bank_loandb.bank_data
GROUP BY 
    `State Name`
ORDER BY 
    State_Wise_Loan_Distribution DESC;
    
    
    ####  Branch-Wise Performance (Revenue, Interest, and Fees)  ####
    SELECT 
    `Branch Name` AS Branch_Name,
    SUM(`Total Pymnt`)     AS Total_Revenue,
    SUM(`Total Rec Int`)   AS Total_Interest,
    SUM(`Total Fees`)     AS Total_Fees
FROM 
    bank_loandb.bank_data
GROUP BY 
    `Branch Name`
ORDER BY 
    Total_Revenue DESC;