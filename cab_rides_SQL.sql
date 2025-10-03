create database Cab_Analysis_db

use Cab_Analysis_db;

select * from cab_rides_analytics

  # for KPI 
  # TOTAL RIDES
SELECT COUNT(*) AS Total_Rides 
FROM cab_rides_analytics
WHERE Status='Completed'

 # TOTAL REVENUE
SELECT SUM(Fare) AS Total_Revenue 
FROM cab_rides_analytics
WHERE Status='Completed'

 # TOTAL RATING
 SELECT AVG(Driver_Rating) AS Avg_Driver_Rating, 
 AVG(Customer_Rating) AS Avg_Customer_Rating 
 FROM cab_rides_analytics
 
  # RIDES BY CITY
  SELECT City, COUNT(*) AS Total_Rides 
  FROM cab_rides_analytics
  GROUP BY City 
  ORDER BY Total_Rides DESC
  
  


