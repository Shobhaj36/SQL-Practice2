DROP TABLE IF EXISTS dbo.Jomato;

CREATE TABLE dbo.Jomato (
    OrderId        nvarchar(max),
    RestaurantName nvarchar(max),
    RestaurantType nvarchar(max),
    Rating         nvarchar(max),
    No_of_Rating   nvarchar(max),
    AverageCost    nvarchar(max),
    OnlineOrder    nvarchar(max),
    TableBooking   nvarchar(max),
    CuisinesType   nvarchar(max),
    Area           nvarchar(max),
    LocalAddress   nvarchar(max),
    Delivery_time  nvarchar(max)
);

BULK INSERT dbo.Jomato
FROM 'C:\Users\shobh\Downloads\Jomato-1-1-1-1\Jomato.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    CODEPAGE = '65001',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

SELECT * FROM dbo.Jomato;

/*1. Create a user-defined functions to stuff the Chicken into ‘Quick Bites’. Eg: ‘Quick
Chicken Bites’.*/


CREATE FUNCTION dbo.AddChicken ( @RestaurantType VARCHAR(100))
RETURNS VARCHAR(150)
AS
BEGIN
    RETURN STUFF(@RestaurantType, 7, 0, 'Chicken ');
END;

SELECT dbo.AddChicken('Quick Bites') AS RestaurantType;

--2. Use the function to display the restaurant name and cuisine type which has the maximum number of rating.

SELECT TOP 1 RestaurantName, CuisinesType, dbo.AddChicken(RestaurantType) AS ModifiedRestaurantType, No_of_Rating FROM dbo.Jomato ORDER BY No_of_Rating DESC;


/*3. Create a Rating Status column to display the rating as ‘Excellent’ if it has more the 4
start rating, ‘Good’ if it has above 3.5 and below 5 star rating, ‘Average’ if it is above 3
and below 3.5 and ‘Bad’ if it is below 3 star rating */

SELECT RestaurantName, Rating,
    CASE
        WHEN TRY_CONVERT(DECIMAL(3,1), Rating) > 4
            THEN 'Excellent'

        WHEN TRY_CONVERT(DECIMAL(3,1), Rating) > 3.5
            THEN 'Good'

        WHEN TRY_CONVERT(DECIMAL(3,1), Rating) > 3
            THEN 'Average'

        WHEN TRY_CONVERT(DECIMAL(3,1), Rating) < 3
            THEN 'Bad'

        ELSE 'Not Classified'
    END AS RatingStatus
FROM dbo.Jomato;

/* 4. Find the Ceil, floor and absolute values of the rating column and display the current date
and separately display the year, month_name and day.*/

SELECT Rating, CEILING(Rating) AS CeilingValue, FLOOR(Rating) AS FloorValue, ABS(Rating) AS AbsoluteValue FROM dbo.Jomato;
SELECT GETDATE() AS CurrentDate;
SELECT YEAR(GETDATE()) AS CurrentYear, DATENAME(MONTH, GETDATE()) AS MonthName, DAY(GETDATE()) AS CurrentDay;

/*5. Display the restaurant type and total average cost using rollup.*/

SELECT RestaurantType, SUM(TRY_CONVERT(DECIMAL(10,2),AverageCost)) AS TotalAverageCost FROM dbo.Jomato GROUP BY ROLLUP(RestaurantType);

