import pandas as pd

df = pd.read_csv("../data/Superstore.csv")

# Handle missing values
df.dropna(inplace=True)

# Convert date column
df["Order Date"] = pd.to_datetime(df["Order Date"])

# Create new features
df["Year"] = df["Order Date"].dt.year
df["Month"] = df["Order Date"].dt.month

# Profit Margin
df["Profit Margin"] = df["Profit"] / df["Sales"]

# Save cleaned data
df.to_csv("../data/cleaned_data.csv", index=False)
