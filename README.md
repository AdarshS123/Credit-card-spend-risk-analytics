📊 Credit Card Spend & Risk Analytics Dashboard

A complete end‑to‑end data analytics project covering data cleaning, SQL-based risk analysis, and an interactive Power BI dashboard. This project simulates how banks analyse customer spending behaviour, identify high‑risk patterns, and monitor delinquency trends.
📁 Project Structure


Credit-card-spend-risk-analytics/
│
├── data/
│   ├── raw/                     
│   └── cleaned/                 
│
├── sql/
│   ├── create_tables.sql        
│   ├── load_data.sql            
│   ├── risk_kpis.sql            
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_feature_engineering.ipynb
│   ├── 03_sql_database_build.ipynb
│   ├── 04_risk_analytics.ipynb
│
├── dashboard/
│   ├── credit_card_risk_dashboard.pbix
│   └── screenshots/             
│
└── README.md



🎯 Project Overview

Banks rely on spend analytics and risk monitoring to:
- Detect high‑risk customer behaviour
- Identify delinquency patterns
- Segment customers by income, age, and card type
- Track monthly spending trends
- Improve credit risk decision‑making
This project replicates that workflow using Python, SQL, Power BI, and GitHub.



🧹 Day 1–2: Data Cleaning & Feature Engineering

Key transformations:
- Removed duplicates and nulls
- Standardised date formats
- Extracted year, month, day, hour
- Created risk‑related flags:
- is_high_risk_category
- is_large_transaction
- is_night_transaction
- delinquency_flag
- Created customer-level aggregates:
- total_spend
- transaction_count
- high_risk_txn_count
- night_txn_count
- large_txn_count
- high_risk_ratio
Cleaned datasets stored in data/cleaned/.



🗄️ Day 3: SQL Database & KPIs

A SQLite database (banking.db) was created with:
Tables
- customers
- transactions
Key SQL KPIs
- Total spend per customer
- High‑risk transaction count
- Delinquency events
- Monthly spend
- Spend spikes
- Risk segmentation by income, age, card type
All SQL queries stored in sql/risk_kpis.sql.



⚠️ Day 4: Risk Analytics

Risk logic includes:
High‑Risk Customer Identification
Based on:
- High‑risk category transactions
- Night transactions
- Large transactions
- Delinquency events
Spend Spike Detection
A spike is flagged when:
monthly_spend > 3 × average_monthly_spend


Risk Segmentation
- By income group
- By card type
- By age group



📊 Day 5: Power BI Dashboard

The dashboard contains three pages:

1️⃣ Spend Overview
- Total Spend
- Average Spend per Customer
- Spend by Merchant Category
- Monthly Spend Trend
- Top 10 Customers by Spend

2️⃣ Customer Insights
- Customers by Income Group
- Customers by Card Type
- Spend by Age Group
- Customer summary table

3️⃣ Risk Analytics
- High‑Risk Transactions
- Delinquency Events
- High‑Risk Txns by Income Group
- Delinquency by Card Type
- High‑Risk Customer Table

🛠️ Tools & Technologies
| Category             | Tools | 
| Programming          | Python (Pandas, NumPy) | 
| Database             | SQLite | 
| Dashboarding         | Power BI | 
| Version Control|     | Git & GitHub |
| Notebook Environment | Google Colab | 



📥 How to Run the Project
1. Clone the repository
git clone https://github.com/AdarshS123/Credit-card-spend-risk-analytics


2. Open the notebooks
Use Google Colab or Jupyter Notebook.
3. Run SQL queries
Use any SQLite client or Python’s sqlite3.
4. Open the Power BI dashboard
Open:
dashboard/credit_card_risk_dashboard.pbix



📸 Dashboard Screenshots
<img width="1270" height="712" alt="image" src="https://github.com/user-attachments/assets/b0db8636-df20-4fcf-9864-aca4c15d6855" />

<img width="1270" height="710" alt="image" src="https://github.com/user-attachments/assets/1757df2b-428f-40a6-ab8f-86ccbf42333b" />

<img width="1270" height="715" alt="image" src="https://github.com/user-attachments/assets/13990c93-b0e3-4b8c-8326-b39f65401e2b" />




📈 Key Insights
- High‑risk transactions cluster around specific merchant categories
- Night transactions strongly correlate with delinquency
- Lower‑income groups show higher risk ratios
- Spend spikes often precede delinquency events
- Gold/Platinum card holders have higher spend but lower delinquency

🚀 Future Enhancements
- Add drill‑through pages in Power BI
- Build a machine learning model for risk prediction
- Add customer lifetime value (CLV) metrics
- Deploy dashboard using Power BI Service

👤 Author
Adarsh Krishna Suresh

Early‑career Data Engineer / Analyst

Sydney, Australia

“I am an international student with 485 visa.”


