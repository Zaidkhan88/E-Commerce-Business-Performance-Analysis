# 📊 E-Commerce Business Performance Analysis (SQL + Python)

## 📖 Project Overview

This project presents an end-to-end **Business Performance Analysis** of an e-commerce dataset using **Advanced SQL** and **Python-based data visualization**.

The objective is to extract actionable insights related to:

- Revenue trends and growth patterns  
- Product performance analysis  
- Customer segmentation (Frequency & Value based)  
- Customer retention behavior  
- Profitability insights  

The project simulates how a Data Analyst would explore business data to support strategic decision-making.

---

## 🎯 Business Questions Answered

The analysis is structured into four major areas:

---

### 🔹 1. Revenue & Growth Analysis

- Total Sales and Profit by Product Category  
- Total Sales and Profit by Product  
- Monthly Sales and Profit Trends  
- Month-on-Month Sales Growth  
- Monthly AOV, Order Count, and Profit  

---

### 🔹 2. Product Performance Analysis

- Top 3 Products within each Category (using Window Functions)  
- Percentage Contribution of each Product to Total Revenue  

---

### 🔹 3. Customer Performance & Segmentation

- Total Sales, Orders, AOV, and Profit per Customer  
- Performance by Customer Login Type  
- Customer Segmentation based on Frequency & Value  
- Revenue and Profit contribution by Segment  

---

### 🔹 4. Retention & Behavioral Analysis

- Average Days Between Orders  
- Number of Repeat Orders  
- Customer Loyalty Patterns  

---

## 🧠 SQL Concepts & Techniques Used

This project demonstrates strong SQL fundamentals and advanced concepts:

- **Common Table Expressions (CTEs)** for modular and readable queries  
- **Window Functions (LAG, RANK, etc.)** for growth and ranking analysis  
- **Aggregations & GROUP BY** for performance metrics  
- **Customer Segmentation Logic** using frequency and value classification  
- **Month-on-Month Growth Calculation**  
- Multi-metric KPI extraction (Sales, Profit, AOV, Orders)  

The SQL queries are structured to reflect real-world business analysis workflows.

---

## 📊 Visualizations

SQL outputs were visualized using Python to enhance insight communication.

Visualization types used:

- 📈 Line Charts (Monthly Trends & Growth)  
- 📊 Bar Charts (Revenue, Profit & Segment Contribution)  
- 📊 Horizontal Bar Charts (Segment Comparison)  
- 📉 Histogram & Boxplot (Retention Behavior)  
- 🔵 Scatter Plot (Segment Performance Comparison)  

Each visualization is accompanied by concise business insights.

---

## 🔍 Key Insights

- Revenue demonstrates clear seasonal trends across months.  
- A small group of high-value customers contributes disproportionately to total profit.  
- "Rare–Low Value" customers form the largest revenue base collectively.  
- High-frequency segments show stronger profitability patterns.  
- Customer retention significantly influences revenue stability.  

---

## 💡 Business Recommendations

- Convert low-frequency customers into repeat buyers using targeted campaigns.  
- Strengthen loyalty programs for high-value segments.  
- Leverage seasonal peaks for marketing optimization.  
- Focus on high-margin customer segments for sustainable growth.  

---

## 🛠 Technologies Used

- **Database:** SQLite  
- **Query Language:** SQL  
- **Data Analysis:** Pandas  
- **Visualization:** Matplotlib, Seaborn  
- **Environment:** Jupyter Notebook  

---

## 📂 Project Structure

📁 `Ecommerce_SQL_DATAProject.db` – SQLite Database  
📁 `E_Commerce_Analysis.ipynb` – Full Analysis & Visualizations  
📁 `E-Commerce_analysis_queries.sql` – All SQL queries used in analysis 
📁 `README.md` – Project Documentation  

---

## 🚀 How to Run the Project

1. Clone the repository  
   ```bash
   git clone https://github.com/Zaidkhan88/E-Commerce-Business-Performance-Analysis.git
