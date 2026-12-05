# Customer-Analysis-and-RFM-Segmentation

# IKEA Gifting – Customer Analytics & RFM Segmentation

An end-to-end Data Analytics project using **SQL Server, Python, and Power BI** to analyze customer purchasing behavior, identify high-value customers, and understand customer churn in an e-commerce business.

## Project Overview

This project simulates a real-world analytics engagement for a fictional UK-based gifting and home decor e-commerce business.

The primary objective was to identify valuable customer segments, measure customer retention, and provide actionable business recommendations using historical transaction data.

The project follows the complete data analytics workflow, starting with business requirements and data cleaning, followed by customer segmentation and interactive dashboard development.

**Note:** IKEA Gifting is a fictional business created for educational purposes and is not affiliated with the real IKEA corporation.

## Business Problem

The business lacked a structured understanding of customer value and customer retention.

The key challenges were:

- Identifying the most valuable customers.
- Detecting customers at risk of churn.
- Understanding purchasing behavior across customer segments.
- Measuring revenue contribution by customer segment.
- Supporting data-driven customer retention strategies.

## Business Objectives

1. Identify high-value customers using RFM analysis.
2. Segment customers based on purchasing behavior.
3. Identify inactive customers using a 90-day churn threshold.
4. Analyze revenue and customer trends over time.
5. Develop actionable business recommendations.

## Dataset

**Source:** Online Retail II – UCI Machine Learning Repository.

- 1,067,371 raw transaction records.
- Transaction period: December 2009 – December 2011.
- Contains invoice numbers, product descriptions, quantities, unit prices, customer IDs, invoice dates, and countries.

## Technology Stack

| Technology | Purpose |
|---|---|
| PostgreSQL | Data import, cleaning, deduplication and exploration |
| Python | RFM calculations and customer segmentation |
| Pandas | Data manipulation and analysis |
| Jupyter Notebook | Python development |
| Power BI | Interactive dashboard development |
| DAX | Business measures and KPIs |

## Project Workflow

### 1. Business Requirements

Prepared a Business Requirements Document (BRD) to define the business problem, objectives, scope, key questions and expected deliverables.

### 2. SQL – Data Cleaning and Exploration

- Imported the raw transaction dataset.
- Handled mixed date formats and invalid records.
- Removed 32,907 exact duplicate rows.
- Corrected data types.
- Performed exploratory SQL analysis.
- Validated the cleaned data.

### 3. Python – RFM Analysis

Performed customer-level analysis using Recency, Frequency and Monetary values.

- Calculated Recency, Frequency and Monetary metrics.
- Assigned customer scores from 1 to 5.
- Created six customer segments.
- Applied a 90-day inactivity threshold for churn identification.

### 4. Power BI – Dashboard Development

Developed a three-page interactive Power BI dashboard.


**Page 1 – Business Overview**
- Total customers.
- Total revenue.
- Average customer value.
- Customer churn percentage.
- Revenue by customer segment.
- Monthly, quarterly and yearly trends.

**Page 2 – RFM Analysis**
- Customer distribution by segment.
- Segment revenue contribution.
- Average RFM scores.
- Average customer value.
- Churn trends over time.

## Key Business Findings

| KPI | Result |
|---|---:|
| Total Customers | 5,881 |
| Total Revenue | $17.4M |
| Average Customer Value | $2,954 |
| Customer Churn Rate | 50.86% |
| Customer Segments | 6 |

### Customer Segmentation Results

| Segment | Customers | Revenue |
|---|---:|---:|
| Champions | 1,291 | $11.84M |
| Loyal | 1,416 | $2.70M |
| At Risk | 821 | $1.59M |
| Lost | 1,524 | $0.65M |
| New | 442 | $0.39M |
| Needs Attention | 387 | $0.20M |

### Key Insights

1. Champions represent approximately 22% of customers but contribute approximately 68% of total revenue.
2. The overall churn rate is 50.86%, indicating a significant customer retention challenge.
3. Lost customers represent the largest segment by customer count.
4. Champions and Loyal customers together generate approximately 84% of total revenue.
5. Quarterly analysis shows Q2 as the highest-revenue quarter, with approximately $6.2M.

## Business Recommendations

- **Champions:** Introduce VIP programs, exclusive benefits and personalized rewards.
- **Loyal:** Encourage repeat purchases through loyalty incentives.
- **At Risk:** Launch targeted retention and re-engagement campaigns.
- **New:** Provide welcome offers and encourage second purchases.
- **Needs Attention:** Improve engagement through personalized recommendations.
- **Lost:** Use cost-effective win-back campaigns to reactivate inactive customers.

## Key Skills Demonstrated

- SQL querying and data cleaning
- Data validation and deduplication
- Python and Pandas
- RFM customer segmentation
- Customer churn analysis
- Exploratory Data Analysis
- Power BI dashboard development
- DAX measures and KPI reporting
- Business insights and recommendations

## Project Limitations

- Churn identification uses a fixed 90-day inactivity threshold.
- No predictive machine learning churn model was developed.
- Analysis is based on historical transaction data.
- Marketing recommendations were proposed but not executed.

## Conclusion

This project demonstrates how SQL, Python and Power BI can be combined to transform raw transactional data into meaningful customer insights.

The analysis identifies high-value customers, highlights customer retention challenges, and provides actionable recommendations to support data-driven business decisions.

