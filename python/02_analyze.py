import os
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt
from sqlalchemy import create_engine

engine = create_engine(os.environ["DATABASE_URL"])
with engine.begin() as con:
    con.exec_driver_sql(Path("sql/01_orders_view.sql").read_text(encoding="utf-8"))
df = pd.read_sql("SELECT * FROM delivery", engine)
df[["delivery_days", "score"]] = df[["delivery_days", "score"]].astype(float)

print("Late rate %:", round(df["is_late"].mean() * 100, 2))

Path("images").mkdir(exist_ok=True)
df.groupby("is_late")["score"].mean().rename({0: "Not late", 1: "Late"}).plot.bar(rot=0)
plt.xlabel("")
plt.ylabel("Average review score")
plt.title("Late orders get lower review scores")
plt.tight_layout()
plt.savefig("images/score_by_delivery.png")

Path("data/processed").mkdir(parents=True, exist_ok=True)
df.to_csv("data/processed/delivery.csv", index=False)