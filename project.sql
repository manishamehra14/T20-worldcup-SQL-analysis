DROP DATABASE if exists SPORTS
CREATE DATABASE SPORTS;
USE SPORTS;
drop table cricket;

ALTER Table Circket_dataset rename to Cricket_dataset;
select* from Cricket_dataset;

-- data exploration
-- count of rows
SELECT count(*) from  Cricket_dataset;

-- sample data
SELECT * FROM  Cricket_dataset
LIMIT 10;

-- NULL values
SELECT * from  Cricket_dataset
where TEAM IS NULL
OR
OPPONENT IS NULL
OR
PLAYER IS NULL
OR
VENUE IS NULL
OR
RESULT IS NULL;

-- DIFFERENT VENUE 
SELECT DISTINCT VENUE
from Cricket_dataset
order by venue;
select * from Cricket_dataset;

-- top 10 Batting Leaders
Select player,
sum(runs) 
from Cricket_dataset
Group by player
limit 10;

-- top ten balling leaders 
select player,
sum(wickets)
From Cricket_dataset
group by player
order by sum(wickets) desc
limit 10;

-- team performance
select team,count(result)
from Cricket_dataset
where result='win'
group by team
order by count(result) desc;




