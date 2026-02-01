# HR Attrition Analysis using SQL & Power BI

## 📌 Project Overview

This project analyzes **employee attrition patterns** using HR data to support **data-driven HR policy and strategy**.  
The analysis focuses on three main dimensions: **demography**, **compensation**, and **career progression & satisfaction**.

The dataset is originally from **IBM HR Analytics**, obtained via Kaggle, and processed using **PostgreSQL** before being visualized in **Power BI**.

## 🧾 Data Source

- Dataset: _IBM HR Analytics Attrition Dataset_
- Source: Kaggle  
  https://www.kaggle.com/datasets/pavansubhasht/ibm-hr-analytics-attrition-dataset

## 🛠️ Tools & Technologies

- **PostgreSQL** – database creation, data cleaning, analysis, and views
- **SQL** – exploratory analysis and attrition metrics
- **Power BI** – dashboard and data visualization
- **GitHub** – project version control and documentation

## 🔄 Project Flow

1. Generate PostgreSQL database
2. Collect and prepare CSV dataset
3. Import data into PostgreSQL
4. Create tables and analytical views using SQL
5. Connect PostgreSQL to Power BI
6. Build interactive HR attrition dashboard

## 📊 Analysis Scope & Contents

### A. Demography

- Age
- Education level
- Gender
- Marital status

### B. Compensation

- Monthly income
- Salary hike percentage

### C. Career Progression & Satisfaction _(On Progress)_

- Years at company
- Years since last promotion
- Job satisfaction
- Work–life balance

Each section includes:

- Descriptive analysis
- Attrition patterns
- Key insights
- Recommendations for future HR policy strategy

## 🎥 Dashboard Preview

<p align="center">
  <img src="powerbi/preview/dashboard-preview.gif" width="900"/>
</p>

_Interactive Power BI dashboard demonstrating filters, page navigation, and attrition insights._

## 📈 Future Improvements

- Complete career progression & satisfaction analysis
- Add statistical testing (e.g., correlation, hypothesis testing)
- Automate data refresh
- Extend dashboard with predictive attrition indicators
