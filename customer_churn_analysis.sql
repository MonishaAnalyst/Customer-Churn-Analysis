CREATE TABLE customer_churn (
    customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen INT,
    Partner VARCHAR(5),
    Dependents VARCHAR(5),
    tenure INT,
    PhoneService VARCHAR(5),
    MultipleLines VARCHAR(20),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(20),
    OnlineBackup VARCHAR(20),
    DeviceProtection VARCHAR(20),
    TechSupport VARCHAR(20),
    StreamingTV VARCHAR(20),
    StreamingMovies VARCHAR(20),
    Contract VARCHAR(20),
    PaperlessBilling VARCHAR(5),
    PaymentMethod VARCHAR(30),
    MonthlyCharges FLOAT,
    TotalCharges VARCHAR(20),
    Churn VARCHAR(5)
);
SELECT COUNT(*) FROM customer_churn;

SELECT * FROM customer_churn
LIMIT 10;

UPDATE customer_churn
SET TotalCharges = '0'
WHERE TotalCharges = ' ';

SELECT * FROM customer_churn
WHERE TotalCharges = ' ';

SELECT customerID, COUNT(*)
FROM customer_churn
GROUP BY customerID
HAVING COUNT(*) > 1;

SELECT Churn,
       COUNT(*) AS total_customers,
       ROUND(COUNT(*) * 100.0 /
       (SELECT COUNT(*) FROM customer_churn), 2) AS percentage
FROM customer_churn
GROUP BY Churn;

SELECT Contract,
       Churn,
       COUNT(*) AS total,
       ROUND(
           COUNT(*) * 100.0 /
           SUM(COUNT(*)) OVER (PARTITION BY Contract),
           2
       ) AS percentage
FROM customer_churn
GROUP BY Contract, Churn
ORDER BY Contract, Churn;

SELECT InternetService,
       Churn,
       COUNT(*) AS total,
       ROUND(
           COUNT(*) * 100.0 /
           SUM(COUNT(*)) OVER (PARTITION BY InternetService),
           2
       ) AS percentage
FROM customer_churn
GROUP BY InternetService, Churn
ORDER BY InternetService, Churn;

SELECT SeniorCitizen,
       Churn,
       COUNT(*) AS total,
       ROUND(
           COUNT(*) * 100.0 /
           SUM(COUNT(*)) OVER (PARTITION BY SeniorCitizen),
           2
       ) AS percentage
FROM customer_churn
GROUP BY SeniorCitizen, Churn
ORDER BY SeniorCitizen, Churn;

Thus is all the query I used