# Olist Delivery Delay Analysis

## Business problem
Late deliveries may be lowering customer satisfaction. Where do delays happen, and what should the company fix first?

## Key findings
- 6.8% of delivered orders were late.
- Late orders averaged a 2.27 review score vs 4.29 for other orders.
- Late orders spent 27.9 days with the carrier vs 8.0.
- Rio de Janeiro (RJ) had 1,495 late orders (12.1% late rate).
- The late rate peaked at 19.0% in March 2018.

![Review score by delivery status](images/score_by_delivery.png)
![Power BI dashboard](images/dashboard.png)

## Recommendations
See [recommendations](docs/recommendations.md).

## Business analysis
- [Requirements](docs/requirements.md)
- [Process: As-Is and To-Be](docs/process.md)

![Jira board](images/jira_board.png)

## Tools
Excel, PostgreSQL, Python (pandas, matplotlib), Power BI, Jira, VS Code

## How to run
1. Download the dataset into `data/raw/`.
2. `pip install pandas matplotlib sqlalchemy "psycopg[binary]"`
3. Create a PostgreSQL database and set `DATABASE_URL`.
4. Run `python python/01_load.py`, then `python python/02_analyze.py`.

## Data
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), CC BY-NC-SA 4.0.