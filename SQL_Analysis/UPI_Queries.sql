-- Create and Use Database
create database upi_fraud_analysis;
use upi_fraud_analysis;


-- Find the total number of transaction
SELECT 
    COUNT(Transaction_ID)
FROM
    upi_transaction;
    

-- Calculate the total transaction amount
SELECT 
    SUM(amount)
FROM
    upi_transaction;


-- Calculate the avg transaction amount
SELECT 
    AVG(amount)
FROM
    upi_transaction;
    

-- Find transaction count by payment status
SELECT 
    status, COUNT(transaction_ID) AS Total_Transaction
FROM
    upi_transaction
GROUP BY status;


-- Find total number of fraud transaction
SELECT 
    COUNT(Transaction_ID)
FROM
    upi_transaction
WHERE
    Is_Fraud = 1;
    

-- Find above 10000 transaction
SELECT 
    *
FROM
    upi_transaction
WHERE
    Amount > 10000;
    

-- Find payment app wise transction
SELECT 
    Payment_App, COUNT(Transaction_ID)
FROM
    upi_transaction
GROUP BY Payment_App;


-- Find merchant category wise total amount
SELECT 
    Merchants_Category, SUM(Amount)
FROM
    upi_transaction
GROUP BY Merchants_Category;


-- Find fraud total and avg amount
SELECT 
    SUM(Amount), AVG(Amount)
FROM
    upi_transaction
WHERE
    Is_Fraud = 1;
    

-- Find device wise transaction
SELECT 
    Device_Type, COUNT(Transaction_ID)
FROM
    upi_transaction
GROUP BY Device_Type;


-- Find user wise tranasaction details
SELECT 
    u.User_ID,
    COUNT(t.Transaction_ID) AS Total_Transaction,
    SUM(t.Amount) AS Total_Amount
FROM
    upi_transaction t
        JOIN
    upi_user u ON t.User_ID = u.User_ID
GROUP BY u.User_ID;


-- Find merchant category wise performance 
SELECT 
    m.Merchant_Category,
    COUNT(t.Transaction_ID) AS Total_Transaction,
    SUM(t.Amount) AS Total_Amount
FROM
    upi_transaction t
        JOIN
    upi_merchants m ON t.Receiver_ID = m.Merchant_ID
GROUP BY m.Merchant_Category;


-- Find users with 5 or more fraud transactions
SELECT 
    u.User_ID, COUNT(t.Transaction_ID) AS Fraud_Transaction
FROM
    upi_transaction t
        JOIN
    upi_user u ON t.User_ID = u.User_ID
WHERE
    t.Is_Fraud = 1
GROUP BY u.User_ID
HAVING COUNT(t.Transaction_ID) >= 5;


-- Find fraud transaction details with user information
SELECT 
    t.Transaction_ID,
    t.User_ID,
    u.User_ID,
    t.Amount,
    t.Payment_App,
    t.Device_Type
FROM
    upi_transaction t
        JOIN
    upi_user u ON t.User_ID = u.User_ID
        JOIN
    upi_fraud_labels f ON t.Transaction_ID = f.Transaction_ID
WHERE
    t.Is_Fraud = 1;