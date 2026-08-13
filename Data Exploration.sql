----What is the overall customer churn rate?
SELECT TotalNumberofCustomers,
		TotalNumberofChurnedCustomers,

		CAST((TotalNumberofChurnedCustomers * 1.0/ TotalNumberofCustomers * 1.0 ) *100 AS DECIMAL(10,2) )	AS churned_rate
FROM
(
SELECT COUNT(*) AS TotalNumberofCustomers
FROM ecommerce_churn ) AS Total,
(
SELECT COUNT(*) AS TotalNumberofChurnedCustomers
FROM ecommerce_churn
WHERE CustomerStatus ='Churned' ) Churned

/* The churn rate of 16.84% indicates that a significant portion of customers in the dataset have ended their association with the company. */


----How does the churn rate vary based on the preferred login device?
SELECT   PreferredLoginDevice ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY PreferredLoginDevice


/* OUTPUT :

Computer = 19.83
Phone = 15.62

Customers who prefer logging in using a computer have a slightly higher churn rate 
compared to customers who prefer logging in using their phones. */


--------What is the distribution of customers across different city tiers?
SELECT   CityTier ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY CityTier


----- Is there any correlation between the warehouse-to-home distance and customer churn?

ALTER TABLE ecommerce_churn
ADD warehousetohomerange NVARCHAR(50);

----------------------------------------

UPDATE ecommerce_churn
SET warehousetohomerange =
CASE 
    WHEN warehousetohome <= 10 THEN 'Very close distance'
    WHEN warehousetohome > 10 AND warehousetohome <= 20 THEN 'Close distance'
    WHEN warehousetohome > 20 AND warehousetohome <= 30 THEN 'Moderate distance'
    WHEN warehousetohome > 30 THEN 'Far distance'
END;

------------------------------------


SELECT  warehousetohomerange ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY warehousetohomerange



/* 
OUTPUT:
-------


Very close distance	- 13.51
Close distance	- 17.60
Far distance - 20.90
Moderate distance - 20.14

The distance between the warehouse and the customer’s home seems to have some influence on customer churn rates.

*/


-----Which is the most preferred payment mode among churned customers?

SELECT  preferredpaymentmode ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY preferredpaymentmode
ORDER BY ChurnRate DESC

/* 
The most preferred payment mode among churned customers is cash on delivery.
On the other hand, payment modes like “Credit Card” and “Debit Card” have relatively lower churn rates.
*/


----What is the typical tenure for churned customers?
ALTER TABLE ecommerce_churn
ADD TenureRange NVARCHAR(50);

UPDATE ecommerce_churn
SET TenureRange =
CASE 
    WHEN tenure <= 6 THEN '6 Months'
    WHEN tenure > 6 AND tenure <= 12 THEN '1 Year'
    WHEN tenure > 12 AND tenure <= 24 THEN '2 Years'
    WHEN tenure > 24 THEN 'more than 2 years'
END;

SELECT  TenureRange ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY TenureRange
ORDER BY ChurnRate DESC ;


/* 
This shows that customers who have been with the company for longer periods,
specifically more than 2 years in this case, 
have shown a lower likelihood of churn compared to customers in shorter tenure groups.
*/ 


------- Is there any difference in churn rate between male and female customers?

SELECT  Gender ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY Gender
ORDER BY ChurnRate DESC ;


/* 
Both male and female customers exhibit churn rates,
with males having a slightly higher churn rate compared to females
*/


----How does the average time spent on the app differ for churned and non-churned customers?


SELECT customerstatus, avg(hourspendonapp) AS AverageHourSpentonApp
FROM ecommerce_churn
GROUP BY customerstatus


---- Does the number of registered devices impact the likelihood of churn?

SELECT  NumberofDeviceRegistered ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY NumberofDeviceRegistered
ORDER BY ChurnRate DESC ;


----Which order category is most preferred among churned customers?

SELECT  preferedordercat,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY preferedordercat
ORDER BY ChurnRate DESC ;


------Is there any relationship between customer satisfaction scores and churn?

SELECT  satisfactionscore ,
		COUNT(*) AS TotalCustomers,
		SUM(CAST(Churn AS Integer)) AS ChurnedCustomers,
		ROUND((SUM(CAST(Churn AS Integer)) * 1.00 /  COUNT(*) )*100 ,2) AS ChurnRate
FROM ecommerce_churn
GROUP BY satisfactionscore
ORDER BY ChurnRate DESC ;