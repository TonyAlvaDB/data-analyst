# Week 1 - EDA

## Day 2

### 16:42

So... I know that in the file's README I said that I was going to do a lot of thigs in the first 7 weeks. However, I already know a lot of SQL. The thing that I need to do is practice a lot. So, I decided that for the next 7 weeks, I'll do EDA. 

What I'm thinking is: do I need an actual week to see only questions? Or, do I need an actual week just to see CASE WHEN? I already know this things, so I'm going to use this time to practice. 

What I'll change is that, instead of taking 1 week in each of those topics, I'll check different ways to do EDA and practice with that, just to improve my level on SQL. 

At this time I'm in the CTE level of SQL. I do not think that I know it all, because I do not. But I know enough for a Data Analyst. 

So, I'm going to re-watch [this video](https://youtu.be/6cJ5Ji8zSDg?si=58tAqIa9JeBifG1m). I already watched this a few weeks ago, and the video proposes a very interesting way to do EDA. I also like this video because it uses all kinds of querys, from a simple GROUP BY to window functions. 

### 16:57

I decided to use [this](https://www.kaggle.com/datasets/mikhail1681/walmart-sales) dataset for this first EDA. It's a very simple dataset, but it will work for this. 

Now, the first part is to see what kind of data we have. Which columns are dimensions and which columns are measures. How do we know this?
- Dimension: Strings and numbers that does not make sense to aggregate (for example, ID numbers)
- Measures: Numbers that make sense to aggregate (for example sales)

In this specific dataset we have 8 columns, we have 3 dimensions (Store, Date, Holiday_Flag) and 4 measures (Weekly_Sales, Temperature, Fuel_Price, CPI, Unemployement). We can also have another measure if we calculate date ranges if needed.

This is important because in EDA we can GROUP BY data by the dimensions, and then use the measures to make calculations.

### 17:06

The first thing that we can do when we get a database is explore the database

1. We explore the tables
2. We explore the columns

As stated above, this dataset is just 1 table, and we have 7 different columns. Wehave 3 dimensions and 4 measures. Right now we have no views, it's a simple dataset.

<img width="619" height="123" alt="image" src="https://github.com/user-attachments/assets/4a27088a-1871-457a-be81-21f110309dd7" />


### 17:07

The second thing that we can do is a Dimensions Exploration. So, here we are trying to identify the unique values (or categories) in each dimension. The goal is to recognize how the data might be grouped or segmented.

For this we can use the DISTINCT keyword

It's important to know how the data is organized.

For this dataset we have 3 dimensions. We have Store (which is a int value, goes from 1 to 45), then Date (this is a Date value and we have values from 2010 to 2012) and finally Holliday_Flag (which is a boolean value)

```sql
SELECT DISTINCT 
	Store
FROM walmart_sales.walmart_sales;
```

### 17:11

The third step is to explore dates. Here we are identifying the earliest and latest dates (boundaries). This is to understand the scope of data and the timespan.

For this we can use the MIN/MAX[date]. Then we use the DATEDIFF function to have the timespan

In this case, the Date column was saved as a string, so we can use STR_TO_DATE function to operate this column. 

```sql
SELECT 
	MIN(STR_TO_DATE(Date, "%d-%m-%Y")) AS min_date
FROM walmart_sales.walmart_sales;

SELECT 
	DATEDIFF(MAX(STR_TO_DATE(Date, "%d-%m-%Y")), MIN(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_dates
FROM walmart_sales.walmart_sales;

SELECT 
	TIMESTAMPDIFF(DAY, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_days,
	TIMESTAMPDIFF(WEEK, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_week,
    TIMESTAMPDIFF(MONTH, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_month,
	TIMESTAMPDIFF(YEAR, MIN(STR_TO_DATE(Date, "%d-%m-%Y")), MAX(STR_TO_DATE(Date, "%d-%m-%Y"))) AS datediff_year
FROM walmart_sales.walmart_sales;
```
<img width="410" height="105" alt="image" src="https://github.com/user-attachments/assets/e4b1b8f7-7f97-4575-b786-b21fa3921133" />


### 17:34
The fourth step is to explore measures. In here we are going to calculate the key metrics of the business (Big Numbers) - Highest level of aggregation | lowest level of details

The formula for this is aggregatefunction[measure]. For example SUM(Weekly_Sales)

### 17:50
So, we can do some very interesting things in this step. We can get the MAX, MIN, SUM, AVG, COUNT on kind of everything, but let's just see measures in this step. 
An interesting way to present this is like a report using UNION.
```sql
SELECT
	'Weekly Sales Sum',
    ROUND(SUM(Weekly_Sales), 2) AS measure
FROM walmart_sales.walmart_sales
UNION
SELECT
	'Weekly Sales Average',
    ROUND(AVG(Weekly_Sales), 2)
FROM walmart_sales.walmart_sales;
```

And like this we get a nice report. We can use infinite number of unions to get a report

<img width="263" height="120" alt="image" src="https://github.com/user-attachments/assets/5e610e5d-11d4-40ee-b004-5d747c1beca6" />


### 17:53
I'm getting someting to eat. I need to have like 221 carbs in dinner. Send help

### 18:06
I'm making soup. It will take a long tome so I'm back.

### 18:07
Now, we are going to do magnitude analizing. Here we will compare measure values by categories. It help us understand the importance of different categories.  

The formula for this is aggregatefunction by dimension. For example total Weekly_Sales by Store

```sql
SELECT
	Store,
	ROUND(SUM(Weekly_Sales), 2) AS total_weekly_sales_by_store
FROM walmart_sales.walmart_sales
GROUP BY Store
ORDER BY 2 DESC
;
```

It's important to add first the dimension, and then the aggregate. This is so the report is in order. We can also use UNION to do a report

<img width="279" height="201" alt="image" src="https://github.com/user-attachments/assets/f1af644b-e5b7-447b-b598-3e0e1596aa33" />


### 18:43
The last thing is ranking analyzing. In this one we are going to order the alues of dimensions by measure in order to get the top n performers and bottom n performers.

For this we need to Rank dimension by an agregate measure. For example Top 5 Sore by Total Weekly Sales

For this we can be simple and use GROUP BY combined with LIMIT, but it's better to use window functions

```sql
SELECT
	Store,
    ROUND(SUM(Weekly_Sales), 2) total_weekly_sales,
    ROW_NUMBER() OVER(ORDER BY ROUND(SUM(Weekly_Sales), 2) DESC) AS rank_by_total_sales
FROM walmart_sales.walmart_sales
GROUP BY Store
LIMIT 5
;
```

<img width="354" height="133" alt="image" src="https://github.com/user-attachments/assets/7ce3f938-5234-496a-9991-dada54fe732b" />

### 19:17

And that is it for the first type of EDA I see in this roadmap.

## Here's a Kiwi
<img width="611" height="502" alt="image" src="https://github.com/user-attachments/assets/bd852512-f4b2-448a-b1db-b9c06c3f9b4a" />

