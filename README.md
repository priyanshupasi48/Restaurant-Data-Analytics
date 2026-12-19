# 🍽️ Restaurant Data Analysis | Python • SQL • Power BI



## 📌 Project Overview

The **Restaurant Data Analysis Project** is an end-to-end data analytics project focused on exploring restaurant industry data to uncover meaningful business insights.

The project involves data cleaning, transformation, exploratory data analysis (EDA), SQL-based business analysis, and interactive dashboard development using Power BI.

The primary objective is to understand restaurant performance, customer preferences, cuisine popularity, pricing trends, ratings, and the availability of services such as online delivery and table booking.

This project demonstrates practical data analytics skills and the ability to transform raw data into actionable business insights.

## 🎯 Project Objectives

- Analyze restaurant distribution across different cities and locations.
- Identify the most popular cuisines and cuisine combinations.
- Understand restaurant ratings and customer voting patterns.
- Identify top-rated and most-voted restaurants.
- Analyze restaurant pricing and price ranges.
- Investigate the relationship between price range and online delivery.
- Analyze the availability of table booking services.
- Identify popular restaurant chains and their outlet distribution.
- Build an interactive Power BI dashboard for business decision-making.

## 🛠️ Tools & Technologies

| Tool |                 | Purpose |

| Python                |  Data cleaning and analysis  
| Pandas                |  Data manipulation 
| NumPy                 |  Numerical operations 
| Matplotlib            |  Data visualization 
| Seaborn               |  Statistical visualization
| Jupyter Notebook      |  Exploratory Data Analysis 
| MySQL                 |  Data querying and business analysis 
| Power BI              |  Interactive dashboard development 
| Excel / CSV           |  Dataset handling 
| Git & GitHub          |  Project version control 

## 📂 Dataset Information

**Dataset Name:** `Restaurant_data.csv`

**Cleaned Dataset:** `Restaurant_data_cleaned.csv`

The dataset contains approximately 9,592 restaurant records and 21 original columns.

### Dataset Columns

| Column                     | Description |

| Restaurant ID              | Unique restaurant identifier 
| Restaurant Name            | Name of the restaurant 
| Country Code               | Country identification code 
| City                       | Restaurant city 
| Address                    | Restaurant address 
| Locality                   | Restaurant locality 
| Locality Verbose           | Detailed locality information 
| Longitude                  | Geographic longitude 
| Latitude                   | Geographic latitude 
| Cuisines                   | Types of cuisines offered 
| Average Cost for two       | Average dining cost for two people 
| Currency                   | Local currency 
| Has Table booking          | Table booking availability 
| Has Online delivery        | Online delivery availability 
| Is delivering now          | Current delivery availability 
| Switch to order menu       | Order menu availability 
| Price range                | Restaurant price category 
| Aggregate rating           | Overall restaurant rating 
| Rating color               | Rating category color 
| Rating text                | Rating description 
| Votes                      | Total customer votes 

## 🔄 Project Workflow

### 1. Data Collection
- Imported the original restaurant dataset.
- Examined the dataset structure and dimensions.
- Identified data types and column information.

### 2. Data Cleaning & Preprocessing (Python)
- Handled missing values.
- Removed duplicate records where applicable.
- Corrected text encoding issues.
- Standardized column names and categorical values.
- Checked inconsistent data.
- Prepared the cleaned dataset for further analysis.

**Output:** `Restaurant_data_cleaned.csv`

### 3. Exploratory Data Analysis (EDA)

Performed detailed analysis using Python, Pandas, Matplotlib, and Seaborn.

**Analysis Tasks:**

- Restaurant distribution by city and locality.
- Top 10 most popular cuisines.
- Restaurant ratings distribution.
- Most common rating categories.
- Cuisine combination analysis.
- Geographic distribution of restaurants.
- Restaurant chain and outlet analysis.
- Votes analysis.
- Price range vs. online delivery.
- Price range vs. table booking.

### 4. SQL Business Analysis (MySQL)

Imported the cleaned dataset into MySQL.

**Database Name:** `restaurant_db`

**Table Name:** `restaurant_data_cleaned`

Performed SQL analysis using:

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions (COUNT, SUM, AVG, MIN, MAX)
- CASE statements
- Subqueries
- Common Table Expressions (CTEs)
- String functions
- Data filtering and grouping
- Ranking and top-N analysis

The SQL analysis helped answer important business questions and extract insights from restaurant data.

### 5. Power BI Dashboard Development

Developed an interactive restaurant analytics dashboard to present important business metrics and insights.

**Dashboard Features:**

- Interactive KPI cards.
- Restaurant distribution analysis.
- Top 10 cuisines visualization.
- Restaurant ratings analysis.
- City-wise restaurant distribution.
- Online delivery analysis.
- Table booking analysis.
- Price range comparison.
- Customer votes analysis.
- Interactive slicers .
- Geographic restaurant mapping.

## 📊 Key Business Insights

The following are some important findings from the exploratory analysis:

1. **Cuisine Popularity:** North Indian cuisine emerged as the most common cuisine, with approximately 3,960 records (41.46%).

2. **Chinese Cuisine:** Chinese cuisine was another popular category, with approximately 2,735 records (28.64%).

3. **Fast Food:** Fast Food appeared frequently, accounting for approximately 1,986 records (20.79%).

4. **Customer Ratings:** Restaurant ratings help identify customer satisfaction patterns and differences in restaurant performance.

5. **Restaurant Locations:** Geographic analysis helps identify areas with a higher concentration of restaurants.

6. **Customer Votes:** Vote analysis helps understand customer engagement and its relationship with restaurant ratings.

7. **Pricing & Services:** Comparing price ranges with online delivery and table booking helps identify differences in service availability across restaurant categories.



## 📈 Business Questions Answered

- Which cities have the highest number of restaurants?
- Which cuisines are most popular?
- What are the most common restaurant ratings?
- Which restaurants receive the highest number of customer votes?
- Which restaurant chains have the most outlets?
- Do restaurants with higher ratings receive more votes?
- Are expensive restaurants more likely to provide table booking?
- Does online delivery availability vary by price range?
- Which locations have the highest restaurant concentration?

## 📁 Project Folder Structure

Restaurant Data Analysis/
│
├── data/
│   ├── processed/
│   │   └── Restaurant_data_Cleaned.csv
│   └── raw/
│       └── Restaurant_data.csv
│
├── notebook/
│   ├── Restaurant_analysis_1.ipynb
│   ├── Restaurant_analysis_2.ipynb
│   └── Restaurant_EDA.ipynb
│
├── powerbi/
│   ├── Restaurant_Dashboard01.png
│   ├── Restaurant_Dashboard02.png
│   └── Restaurant_Dashboard03.png
│
├── python/
│   └── data_cleaning.py
│
├── reports/
│
├── sql/
│   ├── data_quality_checks.sql
│   ├── 01_analysis.sql
│   ├── 02_analysis.sql
│   ├── 03_analysis.sql
│   ├── 04_analysis.sql
│   ├── 05_analysis.sql
│   ├── 06_analysis.sql
│   └── 07_analysis.sql
│   ├── 08_analysis.sql
│
├── README.md
└── tasks.txt



## 🚀 Skills Demonstrated

- Data Cleaning & Data Preprocessing
- Exploratory Data Analysis (EDA)
- Data Manipulation
- SQL Query Writing
- Business Problem Solving
- Data Visualization
- KPI Development
- Interactive Dashboard Design
- Geographic Data Analysis
- Analytical Thinking
- Data Storytelling

## 🔮 Future Improvements

- Integrate real-time restaurant data.
- Build a restaurant recommendation system.
- Perform advanced customer preference analysis.
- Develop predictive models for restaurant ratings.
- Create automated data refresh pipelines.
- Deploy an interactive analytics application.

## 👨‍💻 Author

Priyanshu
Aspiring Data Analyst | Python | SQL | Power BI | Excel

Interested in transforming raw data into meaningful business insights through data analytics and visualization.

### Connect With Me

- **GitHub:** --> https://github.com/priyanshupasi48
- **LinkedIn:** --> www.linkedin.com/in/priyanshu-pasi-739337409
- **Email:** --> priyanshupasi078@gmail.com

---

⭐ If you find this project useful, consider giving this repository a star!

**Thank you for visiting my Restaurant Data Analysis Project!**