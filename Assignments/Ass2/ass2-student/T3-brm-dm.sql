--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T3-brm-dm.sql

--Student ID: 35894342 
--Student Name: Lingsha Deng

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

--3(a)
-- Drop and recreate sequences for automated primary key generation.
-- All sequences are specified to start at 300 and increment by 5 per task requirements.
DROP SEQUENCE employee_seq;
CREATE SEQUENCE employee_seq START WITH 300 INCREMENT BY 5;

DROP SEQUENCE quote_seq;
CREATE SEQUENCE quote_seq START WITH 300 INCREMENT BY 5;

DROP SEQUENCE job_seq;
CREATE SEQUENCE job_seq START WITH 300 INCREMENT BY 5;

--3(b)
-- Insert a new truck dispatcher named 'Aurello Brown'.
-- Uses employee_seq.NEXTVAL to fetch a unique primary key.
-- Uses a case-insensitive subquery to find 'Sarah Mitchell' and assign her emp_no as the manager.
INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( employee_seq.NEXTVAL,
           'Aurello',
           'Brown',
           '0431952053',
           NULL,
           'T',
           (
               SELECT emp_no
                 FROM employee
                WHERE upper(emp_gname) = upper('Sarah')
                  AND upper(emp_fname) = upper('Mitchell')
           ) );

COMMIT;

--3(c)
-- Step 1: Create a new quote record for customer 'Victoria Ella' (Flintstone Store).
-- Prepared by the newly hired dispatcher 'Aurello Brown', identified safely via his unique contact number.
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( quote_seq.NEXTVAL,
           TO_DATE('17 May 2026','dd Mon yyyy'),
           TO_DATE('25 May 2026','dd Mon yyyy'),
           '29 Kuranda Road, Adelaide SA 5030',
           '9 Albatros Drive, Mount Gambier SA 5270',
           1000,
           (
               SELECT cust_no
                 FROM customer
                WHERE upper(cust_gname) = upper('VICTORIA')
                  AND upper(cust_fname) = upper('ELLA')
                  AND upper(cust_bname) = upper('Flintstone Store')
           ),
           (
               SELECT emp_no
                 FROM employee
                WHERE emp_contact_no = '0431952053'
           ) );

-- Step 2: Book the job associated with the quote created immediately above.
-- Uses quote_seq.CURRVAL to maintain strong relational linkage within the transaction.
-- Duration is dynamically calculated as 5 hours (+ 5/24) from the scheduled 9 AM pickup time.
-- The driver 'Michael Johnson' is selected via a subquery filtering on his role ('D').
INSERT INTO job (
    job_no,
    job_pickup_dt,
    job_intended_dropoff_dt,
    job_cost,
    job_payment_made,
    quote_no,
    sched_emp_no,
    driver_emp_no,
    trailer_code,
    truck_vin
) VALUES ( job_seq.NEXTVAL,
           TO_DATE('9 AM on 25 May 2026','FMhh AM "on" dd Mon yyyy'),
           TO_DATE('9 AM on 25 May 2026','FMhh AM "on" dd Mon yyyy') + 5 / 24,
           NULL,
           'Y',
           quote_seq.CURRVAL,
           (
               SELECT emp_no
                 FROM employee
                WHERE emp_contact_no = '0431952053'
           ),
           (
               SELECT emp_no
                 FROM employee
                WHERE upper(emp_gname) = upper('Michael')
                  AND upper(emp_fname) = upper('Johnson')
                  AND upper(emp_role) = 'D'
           ),
           'TRL08',
           '1HGBH41JXMN109186' );

COMMIT;

--3(d)
-- Updates the actual job cost to be 20% higher (* 1.2) than its initial quoted value.
-- Reschedules the pickup time from 9 AM to 2 PM on the same day, adjusting the dropoff time accordingly.
-- The specific job target is isolated using nested subqueries filtering by quote date and customer details.
UPDATE job
   SET job_cost = (
    SELECT quote_cost
      FROM quote
     WHERE quote_no = job.quote_no
) * 1.2,
       job_pickup_dt = TO_DATE('2 PM on 25 May 2026','FMhh AM "on" dd Mon yyyy'),
       job_intended_dropoff_dt = TO_DATE('2 PM on 25 May 2026','FMhh AM "on" dd Mon yyyy'
       ) + 5 / 24
 WHERE quote_no = (
    SELECT quote_no
      FROM quote
     WHERE quote_prepared_date = TO_DATE('17 May 2026','dd Mon yyyy')
       AND cust_no = (
        SELECT cust_no
          FROM customer
         WHERE upper(cust_gname) = upper('VICTORIA')
           AND upper(cust_fname) = upper('ELLA')
           AND upper(cust_bname) = upper('Flintstone Store')
    )
);

COMMIT;

--3(e)
-- Deletes the job record stemming from the canceled booking on 17 May 2026.
-- Subqueries map the cancellation back to the exact client 'Victoria Ella' (Flintstone Store).

DELETE FROM job 
WHERE quote_no = (
    SELECT quote_no FROM quote
    WHERE quote_prepared_date = to_date('17 May 2026', 'dd Mon yyyy')
    AND cust_no = (
        SELECT cust_no FROM customer 
        WHERE upper(cust_gname) = upper('VICTORIA') 
        AND upper(cust_fname) = upper('ELLA') 
        AND upper(cust_bname) = upper('Flintstone Store')
    )
);

COMMIT;