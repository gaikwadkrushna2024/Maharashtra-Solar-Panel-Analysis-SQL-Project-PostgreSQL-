select * from solar_data




UPDATE solar_data
SET person_name = TRIM(person_name),
    maharashtra_city = TRIM(maharashtra_city),
    loan_provider = TRIM(loan_provider);





DELETE FROM solar_data
WHERE person_name IS NULL
   OR solar_panel_capacity IS NULL
   OR total_installation_price IS NULL
   OR government_subsidy IS NULL
   OR net_cost_after_subsidy IS NULL
   OR maharashtra_city IS NULL
   OR warranty_period IS NULL
   OR annual_savings IS NULL
   OR payback_period IS NULL
   OR loan_taken IS NULL
   OR loan_interest_rate IS NULL
   OR loan_provider IS NULL
   OR installation_date IS NULL
   OR subsidy_scheme IS NULL
   OR inverter_type IS NULL;


   
 /*1 Which cities in Maharashtra have installed the most solar panel capacity?*/


SELECT maharashtra_city,
       SUM(solar_panel_capacity) AS total_capacity_kw
FROM solar_data
WHERE maharashtra_city IS NOT NULL
GROUP BY maharashtra_city
ORDER BY total_capacity_kw DESC;



/*2 What are the monthly trends in solar installations over time? write query for it ? */



SELECT DATE_TRUNC('month', installation_date) AS install_month,
       COUNT(*) AS total_installations,
       SUM(solar_panel_capacity) AS total_capacity_kw
FROM solar_data
WHERE installation_date IS NOT NULL
GROUP BY install_month
ORDER BY install_month;



/*3 - Which months show peak adoption of solar panels? */ 



SELECT TO_CHAR(installation_date, 'YYYY-MM') AS install_month,
       COUNT(*) AS total_installations,
       SUM(solar_panel_capacity) AS total_capacity_kw
FROM solar_data
WHERE installation_date IS NOT NULL
GROUP BY install_month
ORDER BY total_installations DESC;


/* 4 Which subsidy scheme provides the highest average financial benefit ?*/


SELECT subsidy_scheme,
       ROUND(AVG(government_subsidy), 2) AS avg_subsidy_amount,
       COUNT(*) AS total_beneficiaries
FROM solar_data
WHERE government_subsidy IS NOT NULL AND subsidy_scheme IS NOT NULL
GROUP BY subsidy_scheme
ORDER BY avg_subsidy_amount DESC;


 /* 5 What is the total installed solar capacity across Maharashtra? */ 

SELECT SUM(solar_panel_capacity) AS total_installed_capacity_kw
FROM solar_data
WHERE maharashtra_city IS NOT NULL;


/* 6  How does payback period vary across cities or schemes? */


 
SELECT maharashtra_city,
       subsidy_scheme,
       ROUND(AVG(payback_period), 2) AS avg_payback_years,
       COUNT(*) AS total_installations
FROM solar_data
WHERE payback_period IS NOT NULL
  AND maharashtra_city IS NOT NULL
  AND subsidy_scheme IS NOT NULL
GROUP BY maharashtra_city, subsidy_scheme
ORDER BY avg_payback_years;


or 

SELECT maharashtra_city,
       subsidy_scheme,
       ROUND(AVG(payback_period)::numeric, 2) AS avg_payback_years,
       COUNT(*) AS total_installations
FROM solar_data
WHERE payback_period IS NOT NULL
  AND maharashtra_city IS NOT NULL
  AND subsidy_scheme IS NOT NULL
GROUP BY maharashtra_city, subsidy_scheme
ORDER BY avg_payback_years;


select * from solar_data


/*7 Which loan providers have issued the fewest 
solar loans in Maharashtra, and how many 
installations have they supported?*/


select count(*) as bank_provided_loan_count , loan_provider from solar_data 
group by loan_provider
order by bank_provided_loan_count
limit 5 ;


select * from solar_data


/* 8 Which individuals achieved the highest annual 
savings from their solar installations,
and what are their corresponding payback periods?*/

SELECT person_name,
       maharashtra_city,
       annual_savings,
       payback_period
FROM solar_data
WHERE annual_savings IS NOT NULL
ORDER BY annual_savings DESC
LIMIT 5;



--  9 Count how many installations use each inverter type
SELECT inverter_type,
       COUNT(*) AS total_installations
FROM solar_data
GROUP BY inverter_type
ORDER BY total_installations DESC;

-- or


SELECT inverter_type,
       COUNT(*) AS total_installations
FROM solar_data
WHERE inverter_type IS NOT NULL
GROUP BY inverter_type
ORDER BY total_installations DESC;

 /* 10  What is the average annual savings from
 solar installations across different cities in Maharashtra? */




SELECT maharashtra_city,
       ROUND(AVG(annual_savings)::numeric, 2) AS avg_savings
FROM solar_data
GROUP BY maharashtra_city
ORDER BY avg_savings DESC;




