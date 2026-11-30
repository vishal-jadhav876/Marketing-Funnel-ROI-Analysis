# 📊 Marketing Funnel & ROI Analysis

### End-to-End Marketing Campaign Analysis with Python, PostgreSQL & Power BI

![Python](https://img.shields.io/badge/Python-Data%20Cleaning-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-336791)
![Power%20BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811)
![Status](https://img.shields.io/badge/Project-Completed-brightgreen)

---

## 📌 Project Overview

**Marketing Funnel & ROI Analysis** is an end-to-end data analytics project focused on exploring marketing campaign data and presenting useful information about campaign performance, customer engagement, conversion rates, acquisition costs, and return on investment (ROI).

The project uses **Python** to clean and prepare the dataset, **PostgreSQL** to store and query the data, and **Power BI** to present the analysis in an interactive dashboard.

The workflow moves from raw data to a cleaned dataset, SQL analysis, and dashboard-based reporting.

## 🎯 Project Objectives

- Prepare raw marketing campaign data for analysis.
- Check duplicate records and missing values.
- Standardize text, date, and numeric fields.
- Organize campaign data in a PostgreSQL table.
- Analyze campaign performance by campaign type.
- Compare marketing channels using clicks and ROI.
- Examine conversion rates across channels.
- Review campaign performance over time.
- Present marketing metrics in a Power BI dashboard.

## 🧰 Tools & Technologies

| Tool / Technology | How it is used |
|---|---|
| Python | Data cleaning and preprocessing |
| Pandas | Loading, transforming, and exporting CSV data |
| NumPy | Handling invalid numeric values |
| PostgreSQL | Relational database for campaign data |
| SQL | Data validation and analytical queries |
| Power BI | Interactive dashboard and data visualization |
| GitHub | Project version control and documentation |

---

## 📂 Repository Structure

```text
Marketing-Funnel-ROI-Analysis/
│
├── Dataset/
│   ├── Raw/
│   │   └── marketing_campaign_dataset.csv
│   └── Cleaned/
│       └── marketing_campaign_cleaned.csv
│
├── Python/
│   ├── data_cleaning.py
│   ├── Python_Program_Code.png
│   └── Python_Program_Output.png
│
├── PostgreSQL/
│   ├── 01_Create_Database.sql
│   ├── 02_Create_Table.sql
│   ├── 03_Data_Import.sql
│   ├── 04_Data_Validation.sql
│   ├── 04_Data_Validation.png
│   ├── 05_Data_Cleaning.sql
│   ├── 05_Data_Cleaning.png
│   ├── 06_Basic_Analysis.sql
│   ├── 07_Campaign_Analysis.sql
│   ├── 07_Campaign_Analysis.png
│   ├── 08_Channel_Performance.sql
│   ├── 09_ROI_Analysis.sql
│   ├── 09_ROI_Analysis.png
│   ├── 10_Conversion_Analysis.sql
│   ├── 11_Monthly_Trend_Analysis.sql
│   └── 11_Monthly_Trend_Analysis.png
│
├── PowerBI/
│   ├── Marketing_Dashboard.pbix
│   └── PowerBI_Analytics_Overview.png
│
└── README.md
```

---

# 1️⃣ Dataset Description

The repository includes both the original and processed CSV files.

| Dataset | File | Purpose |
|---|---|---|
| Raw data | `Dataset/Raw/marketing_campaign_dataset.csv` | Original campaign data |
| Cleaned data | `Dataset/Cleaned/marketing_campaign_cleaned.csv` | Data after Python preprocessing |

### Dataset Fields

The dataset contains the following 16 fields:

| Column | Description |
|---|---|
| `Campaign_ID` | Campaign identifier |
| `Company` | Company associated with the campaign |
| `Campaign_Type` | Type of marketing campaign |
| `Target_Audience` | Intended audience |
| `Duration` | Campaign duration |
| `Channel_Used` | Marketing channel |
| `Conversion_Rate` | Campaign conversion rate |
| `Acquisition_Cost` | Customer acquisition cost |
| `ROI` | Return on investment metric |
| `Location` | Campaign location |
| `Language` | Campaign language |
| `Clicks` | Number of clicks |
| `Impressions` | Number of impressions |
| `Engagement_Score` | Engagement score |
| `Customer_Segment` | Customer segment |
| `Date` | Campaign date |

---

# 2️⃣ Python – Data Cleaning & Preprocessing

Python is used to prepare the raw CSV data before database analysis.

### Operations performed in `data_cleaning.py`

1. Load the raw CSV file using Pandas.
2. Display the original dataset dimensions.
3. Identify duplicate rows.
4. Remove duplicate records.
5. Review missing values.
6. Remove rows where all fields are missing.
7. Trim extra spaces from text columns.
8. Remove currency symbols and commas from `Acquisition_Cost`.
9. Convert `Acquisition_Cost` to a numeric data type.
10. Remove the `" days"` text from `Duration` and convert it to numeric.
11. Convert `Date` to datetime format.
12. Convert selected campaign metrics to numeric data types.
13. Set negative values in `Clicks`, `Impressions`, and `Conversion_Rate` to missing values.
14. Review missing values and final dataset dimensions.
15. Export the cleaned data to a CSV file.

### Python Execution Output

![Python Execution Output](Python/Python_Execution_Output.png)

### Python Execution Output

![Python Program Output](Python/Python_Program_Output.png)

### Output File

`Dataset/Cleaned/marketing_campaign_cleaned.csv`

---

# 3️⃣ PostgreSQL – Database & SQL Analysis

PostgreSQL is used to create the campaign table, verify imported data, and run analytical SQL queries.

### Database Table

**Table name:** `marketing_campaigns`

The table is defined with campaign identifiers, company and campaign details, channel information, conversion rate, acquisition cost, ROI, clicks, impressions, engagement score, customer segment, and campaign date.

### SQL Scripts

| File | Purpose |
|---|---|
| `01_Create_Database.sql` | Check the current database and PostgreSQL version |
| `02_Create_Table.sql` | Create the `marketing_campaigns` table |
| `03_Data_Import.sql` | Verify record count, sample records, table columns, and date range |
| `04_Data_Validation.sql` | Check total records and duplicate campaign IDs |
| `05_Data_Cleaning.sql` | Trim text fields and handle blank company/channel values in the query output |
| `06_Basic_Analysis.sql` | Calculate campaign count, total clicks, and average ROI |
| `07_Campaign_Analysis.sql` | Compare average ROI and conversion rate by campaign type |
| `08_Channel_Performance.sql` | Compare clicks and average ROI by channel |
| `09_ROI_Analysis.sql` | Contains a channel-wise average conversion-rate query in the current script |
| `10_Conversion_Analysis.sql` | Analyze average conversion rate by channel |
| `11_Monthly_Trend_Analysis.sql` | Calculate monthly campaign count and average ROI |

> **Note:** The SQL scripts `09_ROI_Analysis.sql`, `10_Conversion_Analysis.sql`, and `11_Monthly_Trend_Analysis.sql` refer to `marketing_campaigns_clean`. Make sure this relation exists in your PostgreSQL database before running those scripts. The current `05_Data_Cleaning.sql` file contains a SELECT query; it does not create that relation.

### SQL Screenshots

#### Data Validation
![SQL Data Validation](PostgreSQL/04_Data_Validation.png)

#### Data Cleaning
![SQL Data Cleaning](PostgreSQL/05_Data_Cleaning.png)

#### Campaign Analysis
![SQL Campaign Analysis](PostgreSQL/07_Campaign_Analysis.png)

#### ROI / Channel Query
![SQL ROI Analysis](PostgreSQL/09_ROI_Analysis.png)

#### Monthly Trend Analysis
![SQL Monthly Trend Analysis](PostgreSQL/11_Monthly_Trend_Analysis.png)

---

# 4️⃣ Power BI – Interactive Dashboard

Power BI is used to visualize the marketing campaign data and make the analysis easier to explore.

### Dashboard Preview

![Power BI Marketing Analytics Dashboard](PowerBI/PowerBI_Analytics_Overview.png)

### Power BI File

`PowerBI/Marketing_Dashboard.pbix`

Open the `.pbix` file using **Power BI Desktop** to explore the report and its interactive visuals.

---

# 5️⃣ Project Workflow

```text
       Raw Marketing Dataset
                 |
                 v
       Python Data Cleaning
                 |
                 v
        Cleaned CSV Dataset
                 |
                 v
       PostgreSQL Data Table
                 |
                 v
       SQL Validation & Analysis
                 |
                 v
        Power BI Dashboard
                 |
                 v
       Marketing Performance Review
```

---

# 6️⃣ How to Run the Project

### Step 1: Clone or Download the Repository

```bash
git clone https://github.com/vishal-jadhav876/Marketing-Funnel-ROI-Analysis.git
```

Or download the repository as a ZIP file from GitHub and extract it.

### Step 2: Install Python Libraries

```bash
pip install pandas numpy
```

### Step 3: Run the Python Script

Open a terminal in the `Python` folder and run:

```bash
python data_cleaning.py
```

The script reads the raw dataset from `Dataset/Raw/` and writes the cleaned file to `Dataset/Cleaned/`. Run it from the `Python` folder so that the relative file paths work as written.

### Step 4: Run the SQL Scripts

1. Open PostgreSQL using pgAdmin or another SQL client.
2. Connect to the database you want to use.
3. Run the SQL scripts in the appropriate order.
4. Ensure the source table and any referenced cleaned relation are available before running analysis queries.

### Step 5: Open the Power BI Dashboard

Open `PowerBI/Marketing_Dashboard.pbix` in Power BI Desktop.

---

# 7️⃣ Skills Demonstrated

- Data cleaning and preprocessing
- Python programming
- Pandas and NumPy
- PostgreSQL database operations
- SQL querying and aggregation
- Data validation
- Exploratory data analysis
- Marketing campaign analysis
- ROI and conversion-rate analysis
- Power BI reporting and visualization
- Git and GitHub

---

# 8️⃣ Conclusion

This project demonstrates an end-to-end data analytics workflow using Python, PostgreSQL, SQL, and Power BI. It brings together raw campaign data, preprocessing, database queries, and dashboard reporting in one project.

The analysis is designed to help explore campaign performance, marketing channels, conversion rates, ROI, and monthly trends in a structured way.

---

# 👨‍💻 Author

**Vishal Jadhav**

Aspiring Data Analyst | Python | SQL | PostgreSQL | Power BI

- **GitHub:** [vishal-jadhav876](https://github.com/vishal-jadhav876)
- **LinkedIn:** [Vishal Jadhav](https://www.linkedin.com/in/vishal-jadhav876)

---

⭐ If you find this project useful, please consider giving the repository a star.
