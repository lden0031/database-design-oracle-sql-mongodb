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
SELECT 
    JSON_OBJECT (
        '_id' value c.cust_no,
        'customer_name' value cust_gname || ' ' || cust_fname,
        'customer_business' value NVL(cust_bname, '-'),
        'customer_address' value cust_street || ', ' || cust_town || ', ' || cust_pcode,
        'customer_phone' value cust_contact_no,
        'customer_stats' value JSON_OBJECT (
            'number_of_quotes' value count(q.quote_no),
            'number_of_jobs' value count(job_no),
            'total_paid_jobcost' value NVL(to_char(SUM(CASE upper(job_payment_made)
            WHEN 'Y' THEN NVL(job_cost, quote_cost)
            END)), '-'),
            'total_unpaid_jobcost' value NVL(to_char(SUM(CASE upper(job_payment_made)
            WHEN 'N' THEN NVL(job_cost, quote_cost)
            END)), '-')
        ),
        'quotes' value (
            SELECT JSON_ARRAYAGG (
                JSON_OBJECT (
                    'quote_no' value q2.quote_no,
                    'quote_prepared_on' value to_char(quote_prepared_date, 'dd-Mon-yyyy'),
                    'preferred_start_date' value to_char(quote_pref_start_date, 'dd-Mon-yyyy'),
                    'start_location' value quote_start_location,
                    'end_location' value quote_end_location,
                    'quote_cost' value quote_cost,
                    'assigned_to_job' value quote_status,
                    'job_cost' value CASE upper(quote_status)
                WHEN 'Y' THEN to_char(NVL(job_cost, quote_cost))
                    ELSE '-'
                    END
                ) 
                ORDER BY q2.quote_no
            ) 
            FROM quote q2
            left outer JOIN job j2 ON q2.quote_no = j2.quote_no
            WHERE q2.cust_no = c.cust_no
        ) FORMAT JSON
    ) || ','
FROM customer c
left outer JOIN quote q ON c.cust_no = q.cust_no
left outer JOIN job j ON q.quote_no = j.quote_no
GROUP BY 
    c.cust_no,
    c.cust_gname,
    c.cust_fname,
    c.cust_bname,
    c.cust_street, 
    c.cust_town, 
    c.cust_pcode, 
    c.cust_contact_no
ORDER BY 
    c.cust_no;
