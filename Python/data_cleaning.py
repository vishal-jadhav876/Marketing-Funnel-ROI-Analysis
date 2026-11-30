import pandas as pd
import numpy as np
import os

# 1. File Paths
input_file = "../Dataset/Raw/marketing_campaign_dataset.csv"

output_folder = "../Dataset/Cleaned"

output_file = os.path.join(
    output_folder,
    "marketing_campaign_cleaned.csv"
)

# Create output folder if not exists
os.makedirs(output_folder, exist_ok=True)

# 2. Load Dataset
print("Loading Dataset...")

df = pd.read_csv(input_file)

print("\nOriginal Dataset Shape:", df.shape)

# 3. Create Backup
original_rows = len(df)

# 4. Remove Duplicate Records
duplicates = df.duplicated().sum()

print("\nDuplicate Records:", duplicates)

df = df.drop_duplicates()

# 5. Handle Missing Values
print("\nMissing Values Before Cleaning:")
print(df.isnull().sum())

# Remove rows where all values are missing
df = df.dropna(how="all")

# 6. Remove Extra Spaces
for column in df.select_dtypes(include="object").columns:
    df[column] = df[column].str.strip()

# 7. Clean Acquisition Cost
df["Acquisition_Cost"] = (
    df["Acquisition_Cost"]
    .astype(str)
    .str.replace("$", "", regex=False)
    .str.replace(",", "", regex=False)
)

df["Acquisition_Cost"] = pd.to_numeric(
    df["Acquisition_Cost"],
    errors="coerce"
)

# 8. Clean Duration
df["Duration"] = (
    df["Duration"]
    .astype(str)
    .str.replace(" days", "", regex=False)
)

df["Duration"] = pd.to_numeric(
    df["Duration"],
    errors="coerce"
)

# 9. Convert Date Column
df["Date"] = pd.to_datetime(
    df["Date"],
    errors="coerce"
)

# 10. Convert Numeric Columns
numeric_columns = [
    "Campaign_ID",
    "Conversion_Rate",
    "ROI",
    "Clicks",
    "Impressions",
    "Engagement_Score"
]

for column in numeric_columns:
    df[column] = pd.to_numeric(
        df[column],
        errors="coerce"
    )

# 11. Check Invalid Values
df.loc[df["Clicks"] < 0, "Clicks"] = np.nan

df.loc[df["Impressions"] < 0, "Impressions"] = np.nan

df.loc[df["Conversion_Rate"] < 0, "Conversion_Rate"] = np.nan

# 12. Check Missing Values After Cleaning
print("\nMissing Values After Cleaning:")
print(df.isnull().sum())

# 13. Final Dataset Information
print("\nCleaned Dataset Shape:", df.shape)

print("\nData Types:")
print(df.dtypes)

# 14. Save Cleaned Dataset
df.to_csv(output_file, index=False)

print("\n================================")
print("DATA CLEANING COMPLETED!")
print("================================")

print("Original Rows:", original_rows)
print("Final Rows:", len(df))
print("Duplicates Removed:", duplicates)

print("\nCleaned File Saved At:")
print(output_file)