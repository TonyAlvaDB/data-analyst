SELECT 
	*
FROM walmart_sales.walmart_sales;

# Dimension Exploration
# We explore the Store column
SELECT DISTINCT 
	Store
FROM walmart_sales.walmart_sales;

# Then the date column
SELECT DISTINCT 
	Date
FROM walmart_sales.walmart_sales;

# Finally the Holiday_Flag column
SELECT DISTINCT 
	Holiday_Flag
FROM walmart_sales.walmart_sales;

# Dates Exploration
# Max date on this dataset is 2012-10-26
SELECT 
	MAX(STR_TO_DATE(Date, "%d-%m-%Y")) AS max_date
FROM walmart_sales.walmart_sales;

#Min date on this dataset is 2010-02-05
SELECT 
	MIN(STR_TO_DATE(Date, "%d-%m-%Y")) AS min_date
FROM walmart_sales.walmart_sales;

#Timespan is 994 days
#See that we put max first in here
SELECT 
	DATEDIFF(MAX(STR_TO_DATE(Date, "%d-%m-%Y")), MIN(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_dates
FROM walmart_sales.walmart_sales;

#Another way to see date diffs is using TIMESTAMPDIFF
#Like this we can see that we have 994 days, 142 weeks, 32 months and 2 years of timespan
#See that we put min first here. 
SELECT 
	TIMESTAMPDIFF(DAY, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_days,
	TIMESTAMPDIFF(WEEK, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_week,
    TIMESTAMPDIFF(MONTH, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_month,
	TIMESTAMPDIFF(YEAR, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_year
FROM walmart_sales.walmart_sales;

# In this dataset we do not have any birthdates, but if we want to know the birth date of a customer it would be like this
SELECT
	TIMESTAMPDIFF(YEAR, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), CURRENT_DATE()) AS oldest_birthdate,
    TIMESTAMPDIFF(YEAR, MAX(STR_TO_DATE(Date, "%d-%m-%Y")), CURRENT_DATE()) AS youngest_birthdate
FROM walmart_sales.walmart_sales;

#Measure Exploration
#In this step we are going to use aggregate functions in the measures to get the big numbers of the dataset
#With this we can see that the sum of weekly sales is 6737218987.11
SELECT
	ROUND(SUM(Weekly_Sales), 2) AS weekly_sales_sum
FROM walmart_sales.walmart_sales;

#With this we see that the avg of weekly sales is 1046964.88
SELECT
	ROUND(AVG(Weekly_Sales), 2) AS avg_weekly_sales
FROM walmart_sales.walmart_sales;

# With this we can see how many entries there are in this database. We can get the full and distinct values
SELECT
	COUNT(Store) as number_of_entries
FROM walmart_sales.walmart_sales;
SELECT
	COUNT(DISTINCT Store) as number_of_distinct_stores
FROM walmart_sales.walmart_sales;

# Like this we can see how many distinct weeks we have in the dataset.
SELECT
	COUNT(DISTINCT Date) AS number_of_unique_weeks
FROM walmart_sales.walmart_sales;

# Like this we can see the MAX, MIN and AVG temperature on this dataset.
SELECT
	MAX(Temperature) AS max_temperature,
    MIN(Temperature) AS min_temperature,
    AVG(Temperature) AS avg_temperature
FROM walmart_sales.walmart_sales