import pandas as pd

df = pd.read_csv("data/raw/sales.csv", encoding="ISO-8859-1")

df["Order Date"] = pd.to_datetime(df["Order Date"])
df["Ship Date"] = pd.to_datetime(df["Ship Date"])

df["shipping_days"] = (df["Ship Date"] - df["Order Date"]).dt.days
df["order_month"] = df["Order Date"].dt.to_period("M").astype(str)

print(df.head())