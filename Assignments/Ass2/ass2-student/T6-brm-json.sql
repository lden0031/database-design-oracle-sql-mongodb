/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T6-brm-json.sql

--Student ID: 35894342 
--Student Name: Lingsha Deng

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

   SET PAGESIZE 100
SET WRAP OFF
SET HEADING OFF

-- PLEASE PLACE REQUIRED SQL SELECT STATEMENT FOR THIS PART HERE
-- ENSURE that your query is formatted and has a semicolon
-- (;) at the end of this answer
-- Utilizes Oracle's JSON_OBJECT to map column expressions directly into JSON key-value pairs.
-- String concatenation builds addresses and full names into singular structured attributes.
-- Appends a trailing comma (|| ',') to format records seamlessly as elements inside a JavaScript array.
SELECT
    JSON_OBJECT(
        '_id' VALUE c.cust_no,
                'customer_name' VALUE c.cust_gname
                                      || ' '
                                      || c.cust_fname,
                'customer_business' VALUE nvl(
            c.cust_bname,
            '-'
        ),
                'customer_address' VALUE c.cust_street
                                         || ', '
                                         || c.cust_town
                                         || ', '
                                         || c.cust_pcode,
                'customer_phone' VALUE c.cust_contact_no,

        -- Dynamically calculates operational summary metrics per customer profile.
        -- Uses conditional CASE WHEN logic inside SUM functions to logically partition financial outlays:
        -- 1. total_paid_jobcost captures records flagged with an explicit paid status ('Y').
        -- 2. total_unpaid_jobcost captures outstanding or pending pipeline cost metrics ('N').
        -- NVL safely cascades down to use quote_cost if an official job_cost variance has not been logged.
                'customer_stats' VALUE
            JSON_OBJECT(
                'number_of_quotes' VALUE COUNT(q.quote_no),
                        'number_of_jobs' VALUE COUNT(j.job_no),
                        'total_paid_jobcost' VALUE nvl(
                    trim(to_char(
                        sum(
                            CASE upper(j.job_payment_made)
                                WHEN 'Y' THEN
                                    nvl(
                                        j.job_cost,
                                        q.quote_cost
                                    )
                            END
                        ),
                        '$999999990.99'
                    )),
                    '-'
                ),
                        'total_unpaid_jobcost' VALUE nvl(
                    trim(to_char(
                        sum(
                            CASE upper(j.job_payment_made)
                                WHEN 'N' THEN
                                    nvl(
                                        j.job_cost,
                                        q.quote_cost
                                    )
                            END
                        ),
                        '$999999990.99'
                    )),
                    '-'
                )
            ),


        -- Executes a synchronized correlated subquery tracking historical transactional logs.
        -- JSON_ARRAYAGG merges distinct rows into a cohesive, indexable sub-array block.
        -- Applies strict TO_CHAR date mask formatting ('dd-Mon-yyyy') 
        -- ORDER BY clause inside the aggregation systematically sequences elements by quote_no.
                'quotes' VALUE(
            SELECT JSON_ARRAYAGG(
                JSON_OBJECT(
                    'quote_no' VALUE q2.quote_no,
                            'quote_prepared_on' VALUE to_char(
                        q2.quote_prepared_date,
                        'dd-Mon-yyyy'
                    ),
                            'preferred_start_date' VALUE to_char(
                        q2.quote_pref_start_date,
                        'dd-Mon-yyyy'
                    ),
                            'start_location' VALUE q2.quote_start_location,
                            'end_location' VALUE q2.quote_end_location,
                            'quote_cost' VALUE TRIM(to_char(
                        q2.quote_cost,
                        '$99999990.99'
                    )),
                            'assigned_to_job' VALUE q2.quote_status,
                            'job_cost' VALUE
                        CASE upper(q2.quote_status)
                            WHEN 'Y' THEN
                                TRIM(to_char(
                                    nvl(
                                        j2.job_cost,
                                        q2.quote_cost
                                    ),
                                    '$99999990.99'
                                ))
                            ELSE
                                '-'
                        END
                )
             ORDER BY q2.quote_no)
              FROM quote q2
              LEFT OUTER JOIN job j2
            ON q2.quote_no = j2.quote_no
             WHERE q2.cust_no = c.cust_no
        )
    FORMAT JSON)
    || ','
  FROM customer c
  JOIN quote q
ON c.cust_no = q.cust_no
  LEFT OUTER JOIN job j
ON q.quote_no = j.quote_no
 GROUP BY c.cust_no,
          c.cust_gname,
          c.cust_fname,
          c.cust_bname,
          c.cust_street,
          c.cust_town,
          c.cust_pcode,
          c.cust_contact_no
 ORDER BY c.cust_no;