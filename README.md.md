````md
# 📊 End-to-End Amazon Sales Intelligence Dashboard

## 🚀 Project Overview

The **Amazon Sales Intelligence Dashboard** is a complete end-to-end Data Analytics and Business Intelligence project designed to transform raw Amazon sales data into meaningful business insights.

This project demonstrates a full analytics workflow involving:

- Python Data Preprocessing & Feature Engineering
- Advanced SQL Analysis & View Creation
- Power Query Data Transformation
- Star Schema Data Modeling
- DAX Measure Development
- Interactive Power BI Dashboard Creation

The dashboard provides deep insights into:

- Revenue Performance
- Product Analytics
- Customer Segmentation
- Profitability Analysis
- Category Contribution
- Trend Analysis

---

# 🧠 Business Problem

Amazon sales data contains large volumes of transactional and customer-related information. Raw datasets are difficult to analyze directly due to:

- Missing values
- Inconsistent formats
- Duplicate records
- Unstructured features
- Lack of dimensional modeling

The objective of this project is to:

✅ Clean and preprocess the data  
✅ Perform analytical transformations  
✅ Build a scalable star schema model  
✅ Generate business KPIs  
✅ Create an interactive intelligence dashboard for decision-making

---

# 🏗️ End-to-End Workflow

```text
Raw Dataset
     ↓
Python Preprocessing & Feature Engineering
     ↓
Cleaned Dataset Export
     ↓
SQL Advanced Analysis & View Creation
     ↓
Power Query Editor Transformations
     ↓
Star Schema Data Modeling
     ↓
DAX Calculations & Measures
     ↓
Interactive Power BI Dashboard
```

---

# 📂 Project Structure

```text
Amazon-Sales-Intelligence-Dashboard/
│
├── data/
│   ├── amazon_dataset_original.csv
│   ├── amazon_cleaned.csv
│
├── notebooks/
│   ├── python-preprocessing.ipynb
│
├── sql/
│   ├── sql_amazon.sql
│
├── powerbi/
│   ├── amazon.pbix
│
├── images/
│   ├── dashboard.png
│   ├── data-model.png
│
├── README.md
│
└── requirements.txt
```

---

# 🐍 Python Data Preprocessing

## 📌 Technologies Used

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- Scikit-learn

---

# 🔧 Python Workflow

## 1️⃣ Data Loading

- Imported raw Amazon sales dataset
- Verified dataset structure
- Checked datatypes and null values

---

## 2️⃣ Data Cleaning

Performed:

- Missing value handling
- Duplicate removal
- Column formatting
- String normalization
- Datatype conversion

---

## 3️⃣ Feature Engineering

Created new analytical columns such as:

- Profit Margin
- Discount Percentage
- Price Categories
- Rating Categories
- Customer Segments
- Expense Indicators

---

## 4️⃣ Outlier Detection

Applied outlier analysis to identify abnormal product pricing and sales behavior.

Techniques used:

- IQR Method
- Distribution Analysis
- Statistical Thresholding

---

## 5️⃣ Customer Segmentation

Segmented customers/products into categories such as:

- Budget
- Mid Range
- Premium

Used analytical grouping logic for better business intelligence reporting.

---

## 6️⃣ Export Cleaned Dataset

Final processed dataset exported for SQL and Power BI integration.

---

# 🗄️ SQL Analysis

## 📌 SQL Concepts Used

- Joins
- CTEs
- Window Functions
- Ranking Functions
- Aggregate Functions
- Views
- CASE Statements
- Subqueries

---

# 📊 Advanced SQL Analysis Performed

## Revenue Analysis

- Total Revenue
- Category Revenue
- Product-wise Revenue

---

## Profitability Analysis

- Profit Margin Calculation
- High Profit Products
- Low Profit Products

---

## Product Performance

- Top Selling Products
- Highest Rated Products
- Most Profitable Products

---

## Customer Insights

- Customer Segmentation
- Purchase Patterns
- Rating Analysis

---

## Window Functions Used

Examples:

```sql
ROW_NUMBER()
RANK()
DENSE_RANK()
OVER(PARTITION BY)
```

---

# 🪟 SQL View Creation

Created reusable SQL Views for Power BI integration.

Example views:

```sql
CREATE VIEW revenue_analysis AS
SELECT ...
```

```sql
CREATE VIEW customer_segmentation AS
SELECT ...
```

```sql
CREATE VIEW profitability_analysis AS
SELECT ...
```

Benefits of using views:

✅ Improved query performance  
✅ Cleaner Power BI integration  
✅ Better modularity  
✅ Simplified reporting layer

---

# ⚡ Power Query Editor

After SQL processing, the data was imported into Power BI using Power Query Editor.

---

# 🔄 Power Query Transformations

Performed:

- Column renaming
- Data type conversion
- Null handling
- Conditional columns
- Data formatting
- Table merging
- Data validation

---

# ⭐ Star Schema Data Modeling

Implemented a proper **Star Schema Architecture** for optimized dashboard performance.

---

# 🧩 Data Model

## Fact Table

### `Fact_sales`

Contains:

- Revenue
- Profit
- Quantity
- Discount
- Customer Metrics

---

## Dimension Tables

### `dim_product`

Contains:

- Product Name
- Product Category
- Rating Category
- Price Category

---

### `dim_category`

Contains:

- Main Categories

---

### `dim_customer_segment`

Contains:

- Customer Segment Classification

---

# 🔗 Relationships

Implemented:

- One-to-Many Relationships
- Optimized Cross Filtering
- Relational Integrity

Benefits:

✅ Faster dashboard performance  
✅ Better scalability  
✅ Reduced redundancy  
✅ Efficient DAX calculations

---

# 📐 DAX Measures & Calculations

## Key DAX Measures Created

```DAX
Total Revenue =
SUM(Fact_sales[Revenue])
```

```DAX
Total Profit =
SUM(Fact_sales[Profit])
```

```DAX
Profit Margin % =
DIVIDE([Total Profit], [Total Revenue], 0)
```

```DAX
Average Rating =
AVERAGE(Fact_sales[rating])
```

```DAX
Total Quantity =
SUM(Fact_sales[quantity])
```

---

# 📊 Dashboard Features

## Executive Overview

- Total Revenue KPI
- Total Profit KPI
- Average Rating KPI
- Quantity KPI
- Profit Margin KPI

---

## Product Analytics

- Top Revenue Products
- Product Performance Scatter Plot
- Price Category Analysis
- Rating Distribution

---

## Customer Insights

- Customer Segmentation
- Purchase Behavior
- Product Preferences

---

## Profitability Analysis

- Profit Distribution
- High Profit Categories
- Low Profit Categories

---

## Trend Analysis

- Revenue Trends
- Category Contribution
- Sales Movement

---

# 🎨 Dashboard Design Features

## UI/UX Features

✅ Dark Theme Professional Dashboard  
✅ Interactive Navigation Buttons  
✅ Dynamic Filters & Slicers  
✅ KPI Cards  
✅ Responsive Visual Layout  
✅ Category-wise Filtering  
✅ Drill-down Analysis  
✅ Visual Storytelling

---

# 🎯 Key Business Insights

- Premium products generated higher profits
- Electronics and accessories contributed major revenue share
- Some high-rated products generated lower profits
- Mid-range products showed stable sales performance
- Revenue concentration observed among top-performing categories

---

# 📌 Tools & Technologies

| Technology | Purpose |
|---|---|
| Python | Data Cleaning & Feature Engineering |
| Pandas | Data Manipulation |
| NumPy | Numerical Processing |
| SQL | Data Analysis |
| Power BI | Dashboard Development |
| Power Query | Data Transformation |
| DAX | Business Calculations |
| Star Schema | Data Modeling |

---

# 📷 Dashboard Preview

## Main Dashboard

- Executive Overview
- Product Performance
- Revenue Analysis
- Profitability Insights

![Amazon Sales Intelligence Dashboard](images/dashboard.png)

---

# 📈 Future Improvements

- Real-time Data Integration
- Predictive Analytics
- Customer Churn Prediction
- Recommendation System
- Forecasting Models
- Automated ETL Pipelines

---

# 🎓 Learning Outcomes

This project helped strengthen skills in:

- End-to-End Data Analytics
- Business Intelligence
- SQL Optimization
- Data Modeling
- Dashboard Storytelling
- Analytical Thinking
- KPI Development
- Data Visualization

---

# 👩‍💻 Author

### Noorul Maroofa

Aspiring Data Analyst passionate about:

- Business Intelligence
- Data Analytics
- Dashboard Development
- SQL Optimization
- Data Storytelling

---

# ⭐ Final Conclusion

The **Amazon Sales Intelligence Dashboard** successfully converts raw transactional data into actionable business intelligence using a complete analytics pipeline involving:

✅ Python Processing  
✅ SQL Analysis  
✅ Power Query Transformation  
✅ Star Schema Modeling  
✅ DAX Calculations  
✅ Interactive Power BI Dashboarding

This project demonstrates strong practical skills in end-to-end data analytics and business intelligence development.

---
````
