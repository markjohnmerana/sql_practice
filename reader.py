"""import os
import pandas as pd

df = pd.read_excel("mock_sales_dataset.xlsx")

print(df.head)"""

"""
import pandas as pd

df = pd.read_excel("mock_sales_dataset.xlsx", sheet_name="Sheet1")

print(df.head())
print(df.keys())
print(df.isnull().sum())"""

"""df_clean = df.dropna()

df_clean.to_excel("cleaned_mock_sales_dataset.xlsx", index=False)
"""



"""
import pandas as pd

df = pd.read_excel("mock_sales_dataset.xlsx", sheet_name="Sheet1")

print(df.head())
print(df.info())
print(df.keys())
print(df.isnull().sum())

df_cleaned = df.dropna()

df_cleaned.to_csv("cleaned_final.csv", index=False)
print("cleaned data saved")"""











"""
import pandas as pd

df = pd.read_csv("cleaned.csv")

print(df.head())
print(df.info())
print(df.keys())
print(df.isnull().sum())

#df["Sales_Amount"] = df["Sales_Amount"].fillna(df["Sales_Amount"].mean())
#df["Quantity"] = df["Quantity"].fillna(df["Quantity"].mean())

numeric_cols = ["Sales_Amount", "Quantity"]

for col in numeric_cols:
    df[col] = df[col].fillna(df[col].mean())

df = df.dropna(subset=["Order_Date", "Order_ID"])

df.to_csv("cleaned_data_final.csv", index=False)

print("Data cleaning is done")"""












import pandas as pd

df = pd.read_csv("cleaned.csv")

print("==========================HEAD=======================")
print(df.head())
print("==========================INFO=======================")
print(df.info())
print("==========================KEYS=======================")
print(df.keys())
print("==========================NULL VALUES CHECKING=======================")
print(df.isnull().sum())

print("==========================NULL VALUES TRANSFORM=======================")

numeric_cols = ["Sales_Amount", "Quantity"]

for col in numeric_cols:
    df[col] = df[col].fillna(df[col].mean())

df = df.dropna(subset=["Order_ID", "Order_Date"])

df.to_csv("cleaned_data_forfinal", index=False)

print("Cleaning complete")


numerical_cols = ["Sales Amount", "Quantity"]

for cols in numerical_cols:
    df[cols] = df[cols].fillna(df[cols].mean())

df = df.dropna(subset=["Order_ID", "Order_Date"])

df.to_csv()