CREATE DATABASE modelling;

USE modelling;

select * from churn_modelling;


select count(*) from churn_modelling;

SELECT * FROM churn_modelling LIMIT 7;

select * from churn_modelling where customerid like "%6360";

select geography, sum(balance) from churn_modelling group by geography;

SELECT * FROM churn_modelling ORDER BY creditscore desc limit 5;

SELECT * FROM churn_modelling ORDER BY estimatedsalary desc limit 3;

select geography, avg(creditscore) from churn_modelling group by geography;

SELECT * FROM churn_modelling where tenure=10;

SELECT * FROM churn_modelling
where gender='male' order by age desc limit 1;

SELECT * FROM churn_modelling
WHERE gender='FEMALE' order by age desc limit 1;

SELECT gender,avg(CreditScore) AS avg_crscore FROM churn_modelling group by gender;

SELECT CUSTOMERID, NUMOFPRODUCTS FROM churn_modelling order by NumOfProducts DESC;

select isactivemember,count(*) from churn_modelling group by IsActiveMember;

SELECT hascrcard, count(*) FROM churn_modelling 
GROUP BY HasCrCard;

SELECT exited, count(*) FROM churn_modelling 
GROUP BY exited;

SELECT tenure, count(*) as count_cust FROM churn_modelling 
GROUP BY tenure order by tenure;

SELECT CustomerId, surname, Balance FROM churn_modelling
WHERE balance > (select avg(balance) from churn_modelling);

select CustomerId, surname,Estimatedsalary from churn_modelling
WHERE EstimatedSalary < (select avg(EstimatedSalary) from churn_modelling);

select isactivemember, balance from churn_modelling
where IsActiveMember="1";

select gender, sum(numofproducts) from churn_modelling group by Gender;

select *,max(balance) over(partition by geography) as max_balance from churn_modelling;

select *,avg(EstimatedSalary) over(partition by geography) as avg_salary from churn_modelling;

select *,
case
when creditscore >= 800 then "excelent"
when creditscore >= 600 then "good"
when creditscore >= 500 then "medium"
else "bad"
end as crscore_quality
from churn_modelling;

select *,
case
when exited=0 then "left"
when exited=1 then "stay"
end as stay_left
from churn_modelling;

select *,
case
when IsActiveMember=0 then "inactive"
when IsActiveMember=1 then "active"
end as active_stutas
from churn_modelling;

select *, row_number() over(partition by geography) as row_num from churn_modelling;

select geography, sum(creditscore) from churn_modelling group by Geography;

select geography, avg(creditscore)
from churn_modelling
group by Geography
having avg(CreditScore) > 650;

select geography, avg(creditscore)
from churn_modelling
group by Geography;