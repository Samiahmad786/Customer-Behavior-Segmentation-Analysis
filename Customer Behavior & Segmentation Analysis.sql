# Q1 High-Value Customers Identification

SELECT 
    CustomerID,
    Gender,
    Age,
    Profession,
    `Annual_Income`,
    `Spending_Score`
FROM customer
WHERE `Annual_Income` > (SELECT AVG(`Annual_Income`) FROM customer)
  AND `Spending_Score` >= 70
ORDER BY `Spending_Score` DESC;


# Q2- High Income but Low Spending Customers

SELECT 
    CustomerID,
    Profession,
    Annual_Income,
    Spending_Score
FROM customer
WHERE `Annual_Income` > (SELECT AVG(`Annual_Income`) FROM customer)
  AND `Spending_Score` < (SELECT AVG(`Spending_Score`) FROM customer);
  
  
 
 # Q3-  Profession-Wise Performance Analysis
  
  SELECT 
    Profession,
    COUNT(*) AS total_customers,
    ROUND(AVG(`Annual_Income`),2) AS avg_income,
    ROUND(AVG(`Spending_Score`),1) AS avg_spending
FROM customer
GROUP BY Profession
ORDER BY avg_spending DESC;



# Q4- Age Group That Spends the Most

SELECT
    CASE
        WHEN Age < 25 THEN 'Under 25'
        WHEN Age BETWEEN 25 AND 40 THEN '25-40'
        WHEN Age BETWEEN 41 AND 60 THEN '41-60'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS customer,
    ROUND(AVG(`Spending_Score`),1) AS avg_spending
FROM customer
GROUP BY age_group
ORDER BY avg_spending DESC;


# Q5- Family Size vs Spending Behavior

SELECT 
    `Family Size`,
    COUNT(*) AS total_customer,
    ROUND(AVG(`Spending_Score`),1) AS avg_spending
FROM customer
GROUP BY `Family Size`
ORDER BY `Family Size`;


# Q6- Which customers are likely to disengage 

SELECT 
    CustomerID,
    Age,
    Gender,
    Profession,
    `Annual_Income`,
    `Spending_Score`
FROM customer
WHERE `Spending_Score` < 30
  AND `Annual_Income` < (SELECT AVG(`Annual_Income`) FROM customer);


#Q7- Does experience increase spending 

SELECT 
    `Work Experience`,
    COUNT(*) AS customer,
    ROUND(AVG(`Spending_Score`),1) AS avg_spending
FROM customer
GROUP BY `Work Experience`
ORDER BY `Work Experience`;

 # Q8- Who is ready for premium product upselling
SELECT 
    CustomerID,
    Age,
    Profession,
    `Annual_Income`,
    `Spending_Score`
FROM customer
WHERE `Annual_Income` > 70000
  AND `Spending_Score` BETWEEN 50 AND 69;
  

# Q9- How can customers be segmented for campaigns?
SELECT 
    CustomerID,
    Age,
    Gender,
    Annual_Income,
    Spending_Score,
    CASE
        WHEN `Annual_Income` >= 80000 AND `Spending_Score` >= 70 
            THEN 'Premium'
        WHEN `Annual_Income` >= 50000 AND `Spending_Score` BETWEEN 40 AND 69 
            THEN 'Potential'
        ELSE 'Low Value'
    END AS customer_segment
FROM customer;


