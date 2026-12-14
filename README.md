# UPI Fraud Detection & Digital Payment Analytics

An end-to-end data analytics project focused on exploring UPI
transaction data, understanding payment behaviour, and identifying
fraudulent transactions using **Excel, Python, SQL, and Power BI**.

## Project Overview

Digital payments are widely used for everyday transactions. Analysing
transaction records can help understand payment trends, transaction
outcomes, merchant categories, and potential fraudulent activity.

In this project, a synthetic UPI payment dataset was cleaned and
analysed using multiple data analytics tools. The results were presented
through a Power BI dashboard to make the findings easier to explore.

## Project Objectives

-   Clean and prepare UPI transaction data for analysis.
-   Explore transaction amounts, payment statuses, and merchant
    categories.
-   Identify and analyse transactions labelled as fraudulent.
-   Use SQL queries to answer practical business questions.
-   Build an interactive Power BI dashboard to present the analysis.

## Tools & Technologies

  -----------------------------------------------------------------------
  Tool                                Purpose
  ----------------------------------- -----------------------------------
  Microsoft Excel                     Data checking, cleaning, and
                                      initial analysis

  Python (Jupyter Notebook)           Data cleaning, preparation, and
                                      visual analysis

  MySQL                               Querying and analysing transaction
                                      data

  Power BI                            Interactive dashboard and visual
                                      reporting
  -----------------------------------------------------------------------

## Dataset

The project uses a **synthetic UPI Payment Intelligence dataset**
containing approximately **20,000 records** across four CSV files:

-   `transactions.csv`
-   `users.csv`
-   `merchants.csv`
-   `fraud_labels.csv`

The dataset files are available in the [`Dataset`](Dataset/) folder.

## Project Workflow

1.  **Excel:** Checked the source data, handled data-quality issues, and
    explored key transaction metrics.
2.  **Python:** Used a Jupyter Notebook for data preparation, cleaning,
    and visual analysis.
3.  **SQL:** Imported the dataset tables into MySQL and wrote queries to
    investigate transaction patterns and fraud-related questions.
4.  **Power BI:** Built dashboard pages to present transaction and fraud
    analysis visually.

## Selected Analysis Results

The following figures were observed during the project analysis:

  Metric                                                            Result
  ------------------------------------------------------- ----------------
  Dataset records                                                   20,000
  Successful transactions                                           17,628
  Failed transactions                                                1,815
  Pending transactions                                                 557
  Transactions labelled as fraud                                       763
  Total transaction amount (reported in SQL analysis)       ₹17,536,937.07
  Average transaction amount (reported in SQL analysis)            ₹876.85

*Note: Transaction status counts include successful, failed, and pending
records. The amount figures are based on the SQL aggregation performed
during the project.*

## Repository Structure

``` text
UPI-Fraud-Detection-Digital-Payment-Analytics/
│
├── Dataset/
│   ├── transactions.csv
│   ├── users.csv
│   ├── merchants.csv
│   └── fraud_labels.csv
│
├── Excel_Analysis/
│   ├── Excel analysis workbook
│   └── Excel dashboard screenshot(s)
│
├── Python_Analysis/
│   ├── Python Jupyter Notebook (.ipynb)
│   └── Python visualisation screenshot(s)
│
├── SQL_Analysis/
│   ├── SQL query file (.sql)
│   └── SQL result screenshot(s)
│
├── PowerBI_Dashboard/
│   ├── Power BI report (.pbix)
│   └── Dashboard screenshot(s)
│
├── Project_Report/
│   └── Final project report (.pdf)
│
└── README.md
```

## Project Files

-   [Dataset](Dataset/)
-   [Excel Analysis](Excel_Analysis/)
-   [Python Analysis](Python_Analysis/)
-   [SQL Analysis](SQL_Analysis/)
-   [Power BI Dashboard](PowerBI_Dashboard/)
-   [Final Project Report](Project_Report/)

## Dashboard Preview

Open the [`PowerBI_Dashboard`](PowerBI_Dashboard/) folder to view the
dashboard screenshots and access the Power BI report file.

## Key Learning Outcomes

-   Practised data cleaning and exploratory analysis.
-   Worked with CSV datasets across Excel, Python, and MySQL.
-   Developed SQL skills through transaction and fraud-related queries.
-   Presented analytical results through Power BI dashboards.
-   Organised project files and documentation for a portfolio
    repository.

## Disclaimer

This project uses synthetic data for learning and portfolio
demonstration. It does not contain real customer payment information and
should not be used to make real-world fraud decisions.

## Author

**Balu Mahendra**\
Aspiring Data Analyst
