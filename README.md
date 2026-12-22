# Layoffs Data Cleaning (MySQL)

My first MySQL project: cleaning a dataset of 2,361 company layoff records to prepare it for analysis.

## Part 1: Data Cleaning
1. Removed duplicate records
2. Standardized company, industry, country and date values
3. Filled in missing industries where possible
4. Removed rows with no layoff data and dropped the helper column

## Part 2: Exploratory Analysis

## My Own Query
Beyond the tutorial, I wrote my own analysis query in `layoffs_data_exploratory_analysis.sql`:

- **Question:** Which industries were hit hardest by layoffs each year?
- **Approach:** Totaled layoffs per industry per year, ranked industries within each year using two chained CTEs and `DENSE_RANK()`, and kept the top 3 for each year.
- **Finding:** In 2020, Transportation had the most layoffs, with 29,312 total laid off. Travel followed in a close second, which makes sense given the COVID-19 outbreak at the time.

## What I learned
- How to identify which data should be deleted
- New SQL statements and techniques
- How to protect the original raw data by cleaning and preparing a copy in staging tables
- Previewing data with `SELECT` statements before modifying it, to confirm which rows will be affected

## Credits
- Tutorial: https://www.youtube.com/watch?v=4UltKCnnnTA&t=7s BY Alex The Analyst on Youtube
- Dataset: Alex The Analyst
