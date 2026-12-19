
# ==============================================================
# RESTAURANT DATA ANALYSIS PROJECT
# COMPLETE PROFESSIONAL DATA CLEANING
#
# Original Dataset: Restaurant_data.csv
# Dataset Size: 9,592 Rows | 21 Columns
# Libraries: Pandas, NumPy, Chardet
# ==============================================================

import pandas as pd
import numpy as np
import os
import chardet
import re
import unicodedata

# ==============================================================
# 1. PROJECT PATHS
# ==============================================================

# Project root directory
BASE_DIR = os.path.dirname(
    os.path.dirname(os.path.abspath(__file__))
)

# Original CSV file
RAW_PATH = os.path.join(
    BASE_DIR,
    "data",
    "raw",
    "Restaurant_data.csv"
)

# Output folders
PROCESSED_DIR = os.path.join(
    BASE_DIR, "data", "processed"
)

REPORT_DIR = os.path.join(
    BASE_DIR, "reports"
)

# Create folders automatically
os.makedirs(PROCESSED_DIR, exist_ok=True)
os.makedirs(REPORT_DIR, exist_ok=True)

# Output files
OUTPUT_PATH = os.path.join(
    PROCESSED_DIR,
    "Restaurant_data_Cleaned.csv"
)

REPORT_PATH = os.path.join(
    REPORT_DIR,
    "data_quality_report.txt"
)

# ==============================================================
# 2. CHECK FILE EXISTENCE
# ==============================================================

print("\n========== CHECKING FILE ==========")

print("Input Path:", RAW_PATH)

if not os.path.exists(RAW_PATH):
    raise FileNotFoundError(
        f"\nCSV FILE NOT FOUND!\n"
        f"Expected Location: {RAW_PATH}\n"
        "Please place Restaurant_data.csv inside data/raw/"
    )

print("Restaurant_data.csv Found Successfully!")

# ==============================================================
# 3. DETECT CSV ENCODING
# ==============================================================

print("\n========== ENCODING DETECTION ==========")

with open(RAW_PATH, "rb") as file:
    raw_data = file.read()

encoding_result = chardet.detect(raw_data)

print("Detected Encoding:", encoding_result["encoding"])
print("Confidence:", encoding_result["confidence"])

# Try different encodings
encodings = [
    "utf-8-sig",
    "utf-8",
    "cp1252",
    "latin1"
]

df = None
used_encoding = None

for encoding in encodings:

    try:
        df = pd.read_csv(
            RAW_PATH,
            encoding=encoding,
            encoding_errors="strict"
        )

        used_encoding = encoding
        break

    except UnicodeDecodeError:
        continue

if df is None:
    raise ValueError("Unable to decode the CSV file.")

print("Successfully Loaded Using:", used_encoding)

# ==============================================================
# 4. INITIAL DATASET INSPECTION
# ==============================================================

original_rows = len(df)
original_columns = len(df.columns)

print("\n========== INITIAL DATASET INFORMATION ==========")

print("Dataset Shape:", df.shape)

print("\nColumn Names:")
print(df.columns.tolist())

print("\nFirst 5 Rows:")
print(df.head())

print("\nDataset Information:")
df.info()

# ==============================================================
# 5. STANDARDIZE COLUMN NAMES
# ==============================================================

df.columns = (
    df.columns
    .str.strip()
    .str.lower()
    .str.replace(r"[^a-z0-9]+", "_", regex=True)
    .str.strip("_")
)

print("\nStandardized Column Names:")
print(df.columns.tolist())

# ==============================================================
# 6. REMOVE DUPLICATE ROWS
# ==============================================================

duplicate_count = df.duplicated().sum()

df.drop_duplicates(inplace=True)

print("\nDuplicate Rows Removed:", duplicate_count)

# ==============================================================
# 7. CLEAN UNICODE AND TEXT VALUES
# ==============================================================

text_columns = df.select_dtypes(
    include=["object", "string"]
).columns.tolist()

def clean_text(value):

    if pd.isna(value):
        return np.nan

    value = str(value)

    # Preserve international characters
    value = unicodedata.normalize("NFC", value)

    # Remove unwanted control characters
    value = "".join(
        char for char in value
        if unicodedata.category(char)[0] != "C"
        or char in "\t\n"
    )

    # Remove extra spaces
    value = value.strip()

    value = re.sub(r"\s+", " ", value)

    return value


for col in text_columns:
    df[col] = df[col].apply(clean_text)

print("\nUnicode and Text Cleaning Completed!")

# ==============================================================
# 8. HANDLE EMPTY STRINGS AND MISSING VALUES
# ==============================================================

df.replace(
    r"^\s*$",
    np.nan,
    regex=True,
    inplace=True
)

df.replace(
    ["NA", "N/A", "NULL", "null", "None"],
    np.nan,
    inplace=True
)

missing_before = df.isnull().sum()

print("\nMissing Values Before Cleaning:")
print(missing_before)

# ==============================================================
# 9. CONVERT NUMERIC COLUMNS
# ==============================================================

numeric_columns = [
    "restaurant_id",
    "country_code",
    "longitude",
    "latitude",
    "average_cost_for_two",
    "price_range",
    "aggregate_rating",
    "votes"
]

for col in numeric_columns:

    if col in df.columns:

        df[col] = pd.to_numeric(
            df[col],
            errors="coerce"
        )

print("\nNumeric Conversion Completed!")

# ==============================================================
# 10. STANDARDIZE YES/NO COLUMNS
# ==============================================================

boolean_columns = [
    "has_table_booking",
    "has_online_delivery",
    "is_delivering_now",
    "switch_to_order_menu"
]

boolean_mapping = {
    "yes": "Yes",
    "no": "No",
    "true": "Yes",
    "false": "No",
    "1": "Yes",
    "0": "No"
}

for col in boolean_columns:

    if col in df.columns:

        df[col] = (
            df[col]
            .astype("string")
            .str.strip()
            .str.lower()
            .map(boolean_mapping)
        )

print("\nBoolean Columns Standardized!")

# ==============================================================
# 11. CLEAN CATEGORICAL COLUMNS
# ==============================================================

categorical_columns = [
    "restaurant_name",
    "city",
    "address",
    "locality",
    "locality_verbose",
    "cuisines",
    "currency",
    "rating_color",
    "rating_text"
]

for col in categorical_columns:

    if col in df.columns:

        df[col] = (
            df[col]
            .astype("string")
            .str.strip()
        )

# ==============================================================
# 12. VALIDATE LATITUDE AND LONGITUDE
# ==============================================================

if "latitude" in df.columns:

    df.loc[
        ~df["latitude"].between(-90, 90),
        "latitude"
    ] = np.nan

if "longitude" in df.columns:

    df.loc[
        ~df["longitude"].between(-180, 180),
        "longitude"
    ] = np.nan

# ==============================================================
# 13. HANDLE INVALID NUMERIC VALUES
# ==============================================================

# Negative average cost
if "average_cost_for_two" in df.columns:

    df.loc[
        df["average_cost_for_two"] < 0,
        "average_cost_for_two"
    ] = np.nan

# Rating must be between 0 and 5
if "aggregate_rating" in df.columns:

    df.loc[
        ~df["aggregate_rating"].between(0, 5),
        "aggregate_rating"
    ] = np.nan

# Price range must be between 1 and 4
if "price_range" in df.columns:

    df.loc[
        ~df["price_range"].between(1, 4),
        "price_range"
    ] = np.nan

# Votes cannot be negative
if "votes" in df.columns:

    df.loc[
        df["votes"] < 0,
        "votes"
    ] = np.nan

print("\nInvalid Numeric Values Checked!")

# ==============================================================
# 14. HANDLE MISSING VALUES
# ==============================================================

# Fill categorical columns
categorical_fill = [
    "restaurant_name",
    "city",
    "address",
    "locality",
    "locality_verbose",
    "cuisines",
    "currency",
    "rating_color",
    "rating_text"
]

for col in categorical_fill:

    if col in df.columns:
        df[col] = df[col].fillna("Unknown")

# Fill numeric columns using median
median_columns = [
    "average_cost_for_two",
    "price_range",
    "aggregate_rating",
    "votes"
]

for col in median_columns:

    if col in df.columns:

        if df[col].notna().any():

            df[col] = df[col].fillna(
                df[col].median()
            )

# Keep missing IDs, country codes and coordinates
# as missing rather than inventing values.

print("\nMissing Values Handled!")

# ==============================================================
# 15. OPTIMIZE DATA TYPES
# ==============================================================

integer_columns = [
    "restaurant_id",
    "country_code",
    "votes",
    "price_range"
]

for col in integer_columns:

    if col in df.columns:

        df[col] = df[col].astype("Int64")

print("\nData Types Optimized!")

# ==============================================================
# 16. RESTAURANT ID QUALITY CHECK
# ==============================================================

if "restaurant_id" in df.columns:

    print("\nUnique Restaurant IDs:")
    print(df["restaurant_id"].nunique())

    print("\nDuplicate Restaurant IDs:")
    print(df["restaurant_id"].duplicated().sum())

# ==============================================================
# 17. FINAL DATA QUALITY CHECKS
# ==============================================================

print("\n========== FINAL DATA QUALITY REPORT ==========")

print("\nFinal Shape:")
print(df.shape)

print("\nMissing Values:")
print(df.isnull().sum())

print("\nDuplicate Rows:")
print(df.duplicated().sum())

print("\nFinal Data Types:")
print(df.dtypes)

print("\nStatistical Summary:")
print(df.describe(include="all").T)

# ==============================================================
# 18. CHECK QUESTION MARK CHARACTERS
# ==============================================================

print("\n========== QUESTION MARK CHECK ==========")

question_mark_report = {}

for col in text_columns:

    if col in df.columns:

        question_mark_report[col] = (
            df[col]
            .astype("string")
            .str.contains(
                r"\?",
                regex=True,
                na=False
            )
            .sum()
        )

print(pd.Series(question_mark_report))

# ==============================================================
# 19. EXPORT CLEANED DATASET
# ==============================================================

df.to_csv(
    OUTPUT_PATH,
    index=False,
    encoding="utf-8-sig"
)

print("\nCleaned Dataset Exported Successfully!")

print("Saved Location:")
print(OUTPUT_PATH)

# ==============================================================
# 20. GENERATE DATA QUALITY REPORT
# ==============================================================

with open(
    REPORT_PATH,
    "w",
    encoding="utf-8"
) as file:

    file.write("RESTAURANT DATA CLEANING REPORT\n")
    file.write("=" * 60 + "\n\n")

    file.write(f"Original Rows: {original_rows}\n")
    file.write(f"Original Columns: {original_columns}\n")

    file.write(f"Final Rows: {len(df)}\n")
    file.write(f"Final Columns: {len(df.columns)}\n")

    file.write(f"Encoding Used: {used_encoding}\n")
    file.write(f"Duplicates Removed: {duplicate_count}\n")

    file.write("\nMissing Values Before Cleaning:\n")
    file.write(missing_before.to_string())

    file.write("\n\nMissing Values After Cleaning:\n")
    file.write(df.isnull().sum().to_string())

    file.write("\n\nData Types:\n")
    file.write(df.dtypes.to_string())

    file.write("\n\nQuestion Mark Counts:\n")
    file.write(
        pd.Series(question_mark_report).to_string()
    )

    file.write("\n\nFinal Duplicate Count:\n")
    file.write(str(df.duplicated().sum()))

print("\nData Quality Report Generated!")
print("Report Location:")
print(REPORT_PATH)

# ==============================================================
# 21. COMPLETION MESSAGE
# ==============================================================

print("\n" + "=" * 60)
print("RESTAURANT DATA CLEANING COMPLETED SUCCESSFULLY!")
print("=" * 60)

print("Original Dataset:", original_rows, "Rows")
print("Cleaned Dataset:", len(df), "Rows")
print("Total Columns:", len(df.columns))

print("\nOutput Files:")
print("1. Restaurant_data_Cleaned.csv")
print("2. data_quality_report.txt")
