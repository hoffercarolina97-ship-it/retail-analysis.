# Retail Customer Analysis Project

## Project Description
This project analyzes retail sales data to understand **customer behavior**, their **total spending**, and **annual retention**.  
Objective: provide **actionable insights** for business decisions and marketing strategies.

## Data Source
- Dataset: `retail_sales_dataset`  
- Relevant columns:  
  - `Customer ID`  
  - `Date_Converted`  
  - `Total Amount`  

---

## 1. First Purchase and Total Spending per Customer

The first purchase date, total number of orders, and total spending per customer were analyzed.

| Customer ID | First Purchase | Total Orders | Total Spending |
|------------|----------------|--------------|----------------|
| CUST180    | 2023-01-01     | 1            | 900            |
| CUST522    | 2023-01-01     | 1            | 1500           |
| CUST559    | 2023-01-01     | 1            | 1200           |
| CUST163    | 2023-01-02     | 1            | 150            |
| CUST303    | 2023-01-02     | 1            | 90             |
| CUST421    | 2023-01-02     | 1            | 1500           |
| CUST979    | 2023-01-02     | 1            | 25             |
| CUST610    | 2023-01-03     | 1            | 600            |
| CUST032    | 2023-01-04     | 1            | 90             |
| CUST231    | 2023-01-04     | 1            | 150            |
| CUST683    | 2023-01-04     | 1            | 1000           |
| CUST367    | 2023-01-05     | 1            | 50             |
| CUST391    | 2023-01-05     | 1            | 50             |
| CUST432    | 2023-01-05     | 1            | 1000           |
| CUST150    | 2023-01-06     | 1            | 120            |

**Insight:**  
Most customers made **only one purchase** early in the year. Some customers spent significantly on their first purchase (e.g., CUST522, CUST421), identifying them as **potential premium customers**.

---

## 2. Annual Retention

Annual customer retention was calculated as follows:

| Year | Retained Customers |
|------|------------------|
| 2023 | 998              |
| 2024 | 2                |

**Insight:**  
Retention drops dramatically from 998 to **only 2 customers**, indicating serious challenges in customer loyalty. Strategies to improve retention should be prioritized.

---

## Key Conclusions

1. **High-value first-time customers:** Some customers spend significantly on their first purchase → opportunity for premium loyalty campaigns.  
2. **Low retention:** Most customers do not return the following year → risk to recurring revenue.  
3. **Recommended strategies:**  
   - Loyalty programs  
   - Personalized promotions  
   - Post-purchase engagement  

---

## Next Steps

- Analyze purchasing patterns by **customer segments**.  
- Calculate **Customer Lifetime Value (CLV)**.  
- Investigate the causes of low retention and propose corrective actions.