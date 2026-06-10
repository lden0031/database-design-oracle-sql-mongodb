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
-- NVL resolves naming priority: returns business name if available, otherwise combines first/family names.
-- The HAVING clause isolates valuable recurring profiles by applying two filtering dimensions:
-- 1. An uncorrelated subquery that evaluates the system-wide global average cost.
-- 2. A simple count filter ensuring the customer has requested more than one quote.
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
           trim(cust_gname
                || ' ' || cust_fname)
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
-- Uses a LEFT OUTER JOIN self-joining the employee table back onto itself (e AS employee, em AS manager)
-- to ensure high-level directors with an emp_no_manager value of NULL are retained.
-- The inline scalar subquery counts operations from the JOB log exclusively for truck dispatchers ('T'),
-- ensuring mechanics, drivers, and standard managers naturally resolve to a NULL output for this metric.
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
-- Preserves unused stock combinations by implementing a cascading LEFT OUTER JOIN sequence 
-- extending from COMBINATION out through the active transaction records (JOB and QUOTE tables).
-- Employs strict formatting padding (RPAD for text left-alignment, LPAD for numeric right-alignment)
-- to ensure column widths perfectly conform to display boundaries without truncation.
-- Dynamic categorization classifies pairs via an aggregate nested subquery calculation:
-- 'Never Used' (zero bookings), 'High Use' (exceeding average cross-pair booking frequencies), or 'Standard Use'.
SELECT c.truck_vin,
       rpad(
           truck_rego,
           10,
           ' '
       ) AS truck_rego,
       rpad(
           c.trailer_code,
           12,
           ' '
       ) AS trailer_code,
       lpad(
           to_char(
               trailer_purchase_cost,
               '$99,999,990.99'
           ),
           21,
           ' '
       ) AS trailer_purchase_cost,
       COUNT(job_no) AS num_jobs,
       CASE COUNT(job_no)
           WHEN 0 THEN
               lpad(
                   'No jobs',
                   17,
                   ' '
               )
           ELSE
               lpad(
                   to_char(
                       sum(quote_cost),
                       '$99,999,990.99'
                   ),
                   17,
                   ' '
               )
       END AS total_quoted_cost,
       CASE
           WHEN COUNT(job_no) = 0 THEN
               'Never Used'
           WHEN COUNT(job_no) > (
               SELECT AVG(COUNT(job_no))
                 FROM combination c
                 JOIN job j
               ON j.truck_vin = c.truck_vin
                  AND j.trailer_code = c.trailer_code
                GROUP BY c.truck_vin,
                         c.trailer_code
           )                 THEN
               'High Use'
           ELSE
               'Standard Use'
       END AS usage
  FROM combination c
  JOIN truck t
ON c.truck_vin = t.truck_vin
  JOIN trailer tl
ON c.trailer_code = tl.trailer_code
  LEFT OUTER JOIN job j
ON j.truck_vin = c.truck_vin
   AND j.trailer_code = c.trailer_code
  LEFT OUTER JOIN quote q
ON q.quote_no = j.quote_no
 GROUP BY c.truck_vin,
          t.truck_rego,
          c.trailer_code,
          tl.trailer_purchase_cost
 ORDER BY num_jobs DESC,
          c.truck_vin,
          trailer_code;