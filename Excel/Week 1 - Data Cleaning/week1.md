# Week 1 - Data Cleaning

## Day 1

### 16:58
Today I'm starting this journey! Today I'm downloading the [dataset](https://www.kaggle.com/datasets/ahmedmohamed2003/retail-store-sales-dirty-for-data-cleaning) and reading [this article](https://medium.com/@chikachieze08/data-cleaning-and-transformation-in-excel-2f0599a54216). The article does not seem to be the best, but is an introduction and a way to clean data. I'll update as soon as I finish the reading.

### 17:06
After reading the article for a while, I think that it's like too dependent of the datasheet the writer lady downloaded. So, I'll see [this video](https://www.youtube.com/watch?v=jxq4-KSB_OA) instead of the article. 

### 17:11
I saw a little bit of the video and think that it's not good for me. What I'll do is check what other people did in the kaggle page of this dataset. There is a "Code" section, so I'll take a look there to see what other people did, the decisions they made and try to figure it out.

### 18:02
So, I finished the data cleaning on this dataset. What I did is this:

1. I first noticed that [Price Per Unit] * [Quantity] != [Total Spent]. So I went into the CVS file, and I saw that Price Per Unit was separated with a **dot**. So, I created another column to make a simple calculation: [Price Per Unit] / 10. With this, the calculation is now accurate
2. Then, I saw that there are some values on that same [Price Per Unit] column that are missing. So, I made a simple calculation: [Total Spent] / [Quantity]. Now, we have all of the [Price Per Unit] values. 
3. Now the hard part: [Item]. What I did here assume that we would have unique [Category] and [Price] combinations. I assumed correctly. So, I just filled the [Item] using an if and XLOOKUP
4. Then I had to make decisions. We have 3 columns that contain empty or blank information that I was unable to fill with the data I have in this dataset: [Quantity], [Total Spent] and [Discount Applied]. It was interesting to find out that every row with a blank [Quantity] had also a blanl [Total Spent]. For this I found 604 rows, so I decided to delete the entire row, as that is a very usefull information to have and, if I do not have it it's not necessary to have the row. Then, for the [Discount Applied] I had over 4000 blank rows. With the information I have is not possible to fill that piece of information. So, I decided to put "Unknown" in every blank row.

### Here's the before (12575 rows)
<img width="1291" height="445" alt="image" src="https://github.com/user-attachments/assets/94c493f0-2c93-4d39-b344-3c75189e0667" />

### Here's the after (11971 rows)
<img width="1319" height="477" alt="image" src="https://github.com/user-attachments/assets/4b76fc48-2bfa-46aa-bbab-7c63825c2d3e" />

I deleted 604 rows, representing 4.8% of the total of rows on the original file

### 18:22
Now, I'll see [this vide](https://www.youtube.com/watch?v=WpX2F2BS3Qc) about data cleaning to reinforce the concepts and see another perspective.

### 18:26
I stopped the video to put this snip here. It's the Data Cleaning Cycle. It's very important to remember this. Es un ciclo porque se debe seguir haciendo, no es un proceso que se termina

<img width="508" height="389" alt="image" src="https://github.com/user-attachments/assets/d345ec0a-a62a-401a-9250-2e9c3215f439" />

### 18:31
Video was amazing. It explained what Data Cleaning is. It's just taking the data and cleaning mistakes, incorrect information and else. The important part of this is the last point, the Data Cleaning Cycle. It's like a guide that we can use to clean the data. It's not perfect, we can use it like this or change the order of things, but the important part is that it's a cycle, you start over again and again. Now I'll watch [this video](https://www.youtube.com/watch?v=xRJg4PMdyjw) that's about a data cleaning framework

### 18:50
This video explains like a guideline to clean a dataset. It proposes a few steps:
1. Understanding the dataset: Make a mental map of the dataset. Things like the structure of the dataset (What is the shape?, What are the different data types?). Or looking the rows and columns (What does each row represent?, What does each column represent? Are there any strange values?). Also basic summaries (What are the distribution of the number columns?, What are the unique values of the text columns?)
2. Identify the problems: Now that we understood the dataset, we can see the problems that the dataset might have. For example, data types (Are those the right datatypes?). Columns and Rows(Are there missing values?, Is there a duplicated data?). Values(Are there values that look unusual or worth investigating?, Are there any inconsistencies in categorical data?)
3. Decide and solutions: Here we will plan on what to do to solve the problems we identified. Thinks like: What data types should the columns be? How are you going to handle outliers? Do you need to standarize any categorical or string values? Are you going to dropp missing values or try to impute values? How are you going to hande duplicate values?
4. Clean and standarize your dataset: Here we will put that plan in action using excel, SQL, Python, etc
5. Validate the data: Make sure that the data is not broken by accident. We can do the same step 1 and compare the number of rows, columns, distribution, unique valies, compare values with business logic.

With this I think it's good for today. It was almost 2 hours. 

## Anna's Hummingbird
<img width="958" height="1024" alt="image" src="https://github.com/user-attachments/assets/8989f50e-17a3-482f-87d8-550b8b9a9f02" />

