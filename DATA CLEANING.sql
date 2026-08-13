---Data Cleaning

/*   Before embarking on any analysis, it is essential to ensure the dataset is clean and reliable.
The data cleaning process involves handling missing values, correcting inconsistencies,
and formatting the data for analysis. In this project,
we carefully cleaned the dataset to ensure the accuracy and integrity of our findings.   */


---- Finding the total number of customers

 SELECT DISTINCT COUNT(CustomerID) as TotalNumberOfCustomers --5630 customers
FROM ecommerce_churn

----Checking for duplicate rows
SELECT CustomerID,
		COUNT(CustomerID) AS count
FROM ecommerce_churn
GROUP BY CustomerID
HAVING COUNT(CustomerID) > 1 ----there is no duplicate customer


----- Checking for null values


SELECT 'Tenure' as ColumnName, COUNT(*) AS NullCount 
FROM ecommerce_churn
WHERE Tenure IS NULL 
UNION
SELECT 'WarehouseToHome' as ColumnName, COUNT(*) AS NullCount 
FROM ecommerce_churn
WHERE warehousetohome IS NULL 
UNION
SELECT 'HourSpendonApp' as ColumnName, COUNT(*) AS NullCount 
FROM ecommerce_churn
WHERE hourspendonapp IS NULL
UNION
SELECT 'OrderAmountHikeFromLastYear' as ColumnName, COUNT(*) AS NullCount 
FROM ecommerce_churn
WHERE orderamounthikefromlastyear IS NULL 
UNION
SELECT 'CouponUsed' as ColumnName, COUNT(*) AS NullCount 
FROM ecommerce_churn
WHERE couponused IS NULL 
UNION
SELECT 'OrderCount' as ColumnName, COUNT(*) AS NullCount 
FROM ecommerce_churn
WHERE ordercount IS NULL 
UNION
SELECT 'DaySinceLastOrder' as ColumnName, COUNT(*) AS NullCount 
FROM ecommerce_churn
WHERE daysincelastorder IS NULL 


/*
OUTPUT : 

CouponUsed 256
DaySinceLastOrder	307
HourSpendonApp	255
OrderAmountHikeFromLastYear	265
OrderCount	258
Tenure	264
WarehouseToHome	251

*/




-----Handling null values

UPDATE ecommerce_churn
SET Hourspendonapp = (SELECT AVG(Hourspendonapp) FROM ecommerce_churn)
WHERE Hourspendonapp IS NULL 

UPDATE ecommerce_churn
SET tenure = (SELECT AVG(tenure) FROM ecommerce_churn)
WHERE tenure IS NULL 

UPDATE ecommerce_churn
SET orderamounthikefromlastyear = (SELECT AVG(orderamounthikefromlastyear) FROM ecommerce_churn)
WHERE orderamounthikefromlastyear IS NULL 

UPDATE ecommerce_churn
SET WarehouseToHome = (SELECT  AVG(WarehouseToHome) FROM ecommerce_churn)
WHERE WarehouseToHome IS NULL 

UPDATE ecommerce_churn
SET couponused = (SELECT AVG(couponused) FROM ecommerce_churn)
WHERE couponused IS NULL 

UPDATE ecommerce_churn
SET ordercount = (SELECT AVG(ordercount) FROM ecommerce_churn)
WHERE ordercount IS NULL 

UPDATE ecommerce_churn
SET daysincelastorder = (SELECT AVG(daysincelastorder) FROM ecommerce_churn)
WHERE daysincelastorder IS NULL 

/* 
OUTPUT : 

CouponUsed	0
DaySinceLastOrder	0
HourSpendonApp	0
OrderAmountHikeFromLastYear	0
OrderCount	0
Tenure	0
WarehouseToHome	0

*/

--------------------------------

/*
	 Creating a new column from an already existing “churn” column

 we noticed that the churn column contained 0 and 1 values.
0 means that a customer did not churn, while 1 means that a customer churned.
so we will create a new column called ‘CustomerStatus’
that shows “Stayed” when a customer did not churn and “Churned” when a customer churned.

*/

ALTER TABLE ecommerce_churn
ADD CustomerStatus NVARCHAR(50)


UPDATE ecommerce_churn
SET CustomerStatus = 
CASE 
	WHEN Churn = 1 THEN 'Churned'
	WHEN Churn = 0 THEN 'Stayed'

END



/*

5. Creating a new column from an already existing “complain” column

 we noticed that the complain column also contained 0 and 1.
‘0’ means that the customer did not record any complaints, while ‘1’ means the customer recorded a complaint.
 we will create a new column called ‘ComplainRecieved’
that shows “No” when a customer did not complain and “Yes” when a customer complained.

*/


ALTER TABLE ecommerce_churn
ADD ComplainRecieved NVARCHAR(10)

UPDATE ecommerce_churn
SET ComplainRecieved =  
CASE 
    WHEN complain = 1 THEN 'Yes'
    WHEN complain = 0 THEN 'No'
END


------------------
SELECT	TOP 10 ComplainRecieved
FROM ecommerce_churn;

---------Results
/*

Yes
Yes
Yes
No
No
Yes
No
Yes
Yes
No

*/



----Fixing redundancy in “PreferedLoginDevice” Column
select distinct preferredlogindevice 
from ecommerce_churn ;

/*  OUTPUT : 
Computer
Phone
Mobile Phone
*/

UPDATE ecommerce_churn
SET PreferredLoginDevice = 'Phone'
WHERE PreferredLoginDevice = 'Mobile Phone'




------ Fixing redundancy in “PreferedOrderCat” Column
UPDATE ecommerce_churn
SET preferedordercat = 'Mobile Phone'
WHERE Preferedordercat = 'Mobile'



-----Fixing redundancy in “PreferredPaymentMode” Column
UPDATE ecommerce_churn
SET PreferredPaymentMode  = 'Cash on Delivery'
WHERE PreferredPaymentMode  = 'COD'




---------Fixing wrongly entered values in “WarehouseToHome” column
SELECT DISTINCT warehousetohome
FROM ecommerce_churn
ORDER BY warehousetohome DESC 

/*29
127
126
36
35
34
33
32
31
29
30 
 126 and 127 values; they are definitely outliers and most likely wrongly entered
 */

 ---FIXING outliers

 UPDATE ecommerce_churn
SET warehousetohome = '27'
WHERE warehousetohome = '127'

UPDATE ecommerce_churn
SET warehousetohome = '26'
WHERE warehousetohome = '126'


