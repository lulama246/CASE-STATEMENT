-- Databricks notebook source

SELECT*
FROM databasetest.default.retail_sales_dataset
LIMIT 100;

--Age >=60 "Gogo"
--Age 30 AND 59 "Parent"
--Age Between 18 and 29 Then "Youth"
--Age <18 "kids in tech"

SELECT 
      age,
      CASE
          WHEN age >= 60 THEN "Gogo"
          WHEN age BETWEEN 30 AND  59 THEN "Parent"
          WHEN age BETWEEN 18 AND 29 THEN "Youth"
          WHEN age < 18 THEN "kids in tech"
      END AS age_group,
      `Total Amount`,
      CASE
          WHEN`Total Amount` >= 1000 THEN '0.1 Hight Spend'
          WHEN `Total Amount` BETWEEN 500 AND 999.99 THEN '0.2 Medium Spend'
          WHEN `Total Amount` < 500 THEN '0.3 low Spend'
      END AS spend_group
FROM databasetest.default.retail_sales_dataset;
     

