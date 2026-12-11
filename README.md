# Jomato SQL Practice

SQL practice exercises on a restaurant dataset (**Jomato**), written for **Microsoft SQL Server (T-SQL)** and run in **SQL Server Management Studio (SSMS)**.
The scripts cover user-defined functions, stored procedures, transactions, window functions, CTEs, loops, views, triggers, and `ROLLUP`.

## Setup

1. Install SQL Server and SSMS.
2. Create a database (e.g. `abc`) and select it in SSMS.
3. Download `Jomato.csv`.
4. Open `SQL_Practice2.sql` and change the path in `BULK INSERT` to your file location:
   ```sql
   BULK INSERT dbo.Jomato
   FROM 'C:\path\to\Jomato.csv'
   WITH (
       FORMAT = 'CSV',
       FIRSTROW = 2,
       CODEPAGE = '65001',
       FIELDTERMINATOR = ',',
       ROWTERMINATOR = '0x0a',
       TABLOCK
   );
   ```
5. Run `SQL_Practice2.sql`

## Practice Questions

1. Create a user-defined function that stuffs "Chicken" into "Quick Bites" (e.g. "Quick Chicken Bites").
2. Use the function to display the restaurant name and cuisine type with the maximum number of ratings.
3. Create a Rating Status column: Excellent (above 4), Good (above 3.5), Average (above 3), Bad (below 3).
4. Find the ceiling, floor and absolute values of the rating column, and display the current date with the year, month name and day separately.
5. Display the restaurant type and total average cost using `ROLLUP`.

## Tools Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
