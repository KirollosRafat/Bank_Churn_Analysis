# 🏦 Bank Churn Analysis (SQL)

This project analyzes **customer churn in a bank** using SQL queries.\
It explores factors such as age, geography, tenure, salary, credit card
activity, and product usage to understand why customers leave.

------------------------------------------------------------------------

## 📊 Key Insights

-   **Churn Rate**: \~20.37% of customers exited.
-   **Geography**: Germany has the highest churn rate, Spain the lowest.
-   **Age Groups**: Middle-aged and older customers are more likely to
    churn.
-   **Tenure**: Most customers churn after 1, 3, 4, 5, or 9 years.
-   **Activity**: Inactive members with credit cards show higher churn.
-   **Salary**: Higher salaries correlate with lower churn rates.
-   **Products**: More products can sometimes lead to higher churn
    probability.
-   **Gender**: Female customers churn more than males.
-   **Balance**: Customers with zero balance in France and Spain tend to
    churn.

------------------------------------------------------------------------

## 📂 Project Structure

    ├── Bank_Churn_Analysis.sql       # SQL queries for churn exploration
    ├── Bank_Churn.csv                # Dataset containing customer information
    ├── Bank_Churn_Dictionary.csv     # Data dictionary describing each column
    ├── README.md                     # Project documentation

------------------------------------------------------------------------

## ⚡ Getting Started

### Prerequisites

-   MySQL (or MariaDB / PostgreSQL with slight adjustments).
-   A client tool (CLI or GUI like MySQL Workbench, DBeaver, pgAdmin).
-   Dataset files (`Bank_Churn.csv`, `Bank_Churn_Dictionary.csv`).

### Setup

1.  Clone this repository:

    ``` bash
    git clone https://github.com/your-username/bank-churn-analysis.git
    cd bank-churn-analysis
    ```

2.  Create a database and import the dataset:

    ``` sql
    CREATE DATABASE bank_churn_db;
    USE bank_churn_db;
    ```

    Load the dataset into a table named `bank_churn` (via MySQL
    Workbench, `LOAD DATA INFILE`, or GUI import).

3.  Verify data load:

    ``` sql
    SELECT COUNT(*) FROM bank_churn;
    ```

4.  Run the analysis:

    ``` bash
    mysql -u root -p bank_churn_db < Bank_Churn_Analysis.sql
    ```

------------------------------------------------------------------------

## 🔍 Analysis Highlights

The SQL script covers: - **Customer demographics** (age, gender,
geography). - **Behavioral patterns** (tenure, activity, products). -
**Financial indicators** (salary, balance). - **Comparative churn
rates** across categories.
