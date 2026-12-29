CREATE DATABASE aireline_analytics;
use aireline_analytics;

show tables;

select *
from cleaned_flights;

select *
from cleaned_airlines;

select *
from cleaned_airportes;

-- 1: Write an SQL query to find the total number of flights in the cleaned_flights table.
select count(*)
from cleaned_flights;

-- 2: Write an SQL query to find the total number of unique airlines in the cleaned_flights table.
select count(distinct AIRLINE)
from cleaned_flights;

-- 3: Write an SQL query to find the total number of unique origin airports in cleaned_flights.
select count(distinct ORIGIN_AIRPORT)
from cleaned_flights;

-- 4: Write an SQL query to find the total number of cancelled flights in cleaned_flights.
SELECT COUNT(*)
FROM cleaned_flights
WHERE CANCELLED = 1;

-- 5: Write an SQL query to find the total number of diverted flights in cleaned_flights.
SELECT COUNT(*)
FROM cleaned_flights
WHERE DIVERTED = 1;

-- 6: Write an SQL query to find the total number of flights that arrived more than 15 minutes late in cleaned_flights
select count(*)
from cleaned_flights
where ARRIVAL_DELAY >= 15;

-- 7: Find the average arrival delay of all completed flights. Exclude cancelled and diverted flights.
select round(avg(ARRIVAL_DELAY),2)
from cleaned_flights
where CANCELLED = 0 and DIVERTED = 0;

--  8: Write an SQL query to find the total number of flights operated by each airline.
select  AIRLINE,count(*)
from cleaned_flights
group by AIRLINE;

-- 9: Write an SQL query to find the average arrival delay for each airline. Exclude cancelled and diverted flights
SELECT AIRLINE, ROUND(AVG(ARRIVAL_DELAY), 2)
FROM cleaned_flights
WHERE CANCELLED = 0 AND DIVERTED = 0
GROUP BY AIRLINE;

-- 10: Write an SQL query to find the top 5 airlines with the highest average arrival delay. Exclude cancelled and diverted flights.
SELECT AIRLINE, ROUND(AVG(ARRIVAL_DELAY), 2)
FROM cleaned_flights
GROUP BY AIRLINE
order by ROUND(AVG(ARRIVAL_DELAY), 2) desc
limit 5;

-- 11: Write an SQL query to find the on-time percentage for each airline. Consider flights with ARRIVAL_DELAY <= 15 on time. Exclude cancelled and diverted flights.
SELECT AIRLINE,
       ROUND(100.0 * SUM(CASE WHEN ARRIVAL_DELAY <= 15 THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS on_time_percentage
FROM cleaned_flights
WHERE CANCELLED = 0
  AND DIVERTED = 0
  AND ARRIVAL_DELAY IS NOT NULL
GROUP BY AIRLINE;

-- 12 Find the top 10 busiest origin airports based on the total number of flights.
select ORIGIN_AIRPORT,COUNT(*)
FROM cleaned_flights
GROUP BY  ORIGIN_AIRPORT
ORDER BY COUNT(*)
LIMIT 10;