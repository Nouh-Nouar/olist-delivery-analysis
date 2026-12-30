import os
import pandas as pd
from sqlalchemy import create_engine, text

engine = create_engine(os.environ["DATABASE_URL"])

with engine.begin() as con:
    con.execute(text("DROP VIEW IF EXISTS delivery"))

dates = ["order_purchase_timestamp", "order_delivered_customer_date",
         "order_estimated_delivery_date"]
for name in ["orders", "order_items", "order_reviews", "customers"]:
    df = pd.read_csv(f"data/raw/olist_{name}_dataset.csv",
                     parse_dates=dates if name == "orders" else False)
    df.to_sql(name, engine, if_exists="replace", index=False)
    print(name, df.shape)