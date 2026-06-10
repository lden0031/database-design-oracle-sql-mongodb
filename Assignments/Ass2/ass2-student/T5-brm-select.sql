--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T5-brm-select.sql

--Student ID: 35894342 
--Student Name: Lingsha Deng

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

/* (a) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT c.cust_no,
       nvl(
           cust_bname,
           trim(cust_gname
                || ' ' || cust_fname)
       ) AS customer_name,
       COUNT(quote_no) AS num_quotes,
       to_char(
           avg(quote_cost),
           '$999,990.99'
       ) AS avg_quoted_cost
  FROM customer c
  JOIN quote q
ON c.cust_no = q.cust_no
 GROUP BY c.cust_no,
          nvl(
              cust_bname,
              cust_gname
              || ' '
              || cust_fname
          )
HAVING AVG(quote_cost) > (
        SELECT AVG(quote_cost)
          FROM quote
    )
   AND COUNT(quote_no) > 1
 ORDER BY AVG(quote_cost) DESC,
          c.cust_no;

/* (b) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
SELECT e.emp_no,
       TRIM(e.emp_gname
            || ' ' || e.emp_fname) AS emp_name,
       CASE upper(e.emp_role)
           WHEN 'B' THEN
               'Manager'
           WHEN 'T' THEN
               'Truck Dispatcher'
           WHEN 'M' THEN
               'Mechanic'
           WHEN 'D' THEN
               'Driver'
       END AS emp_role_full,
       nvl(
           trim(em.emp_gname
                || ' ' || em.emp_fname),
           'No Manager'
       ) AS manager_name,
       CASE upper(e.emp_role)
           WHEN 'T' THEN
               (
                   SELECT COUNT(*)
                     FROM job j
                    WHERE j.sched_emp_no = e.emp_no
               )
           ELSE
               NULL
       END AS jobs_dispatched
  FROM employee e
  LEFT OUTER JOIN employee em
ON e.emp_no_manager = em.emp_no
 ORDER BY e.emp_no;


/* (c) */
-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
