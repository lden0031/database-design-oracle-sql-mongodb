/*****PLEASE ENTER YOUR DETAILS BELOW*****/
--T2-brm-insert.sql

--Student ID: 35894342 
--Student Name: Lingsha Deng

/*
Indicate if AI was used (Yes/No):

If AI was used: no
I used <<specify the GenAI tool here>>
I used these prompts:
*/

--------------------------------------
--INSERT INTO employee
--------------------------------------
-- insert 2 manager
INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 1,
           'Sarah',
           'Mitchell',
           '0411222333',
           NULL,
           'B',
           NULL );

INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 2,
           'James',
           'Rodriguez',
           '0422333444',
           NULL,
           'B',
           NULL );

-- insert 2 truck dispatcher
INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 10,
           'Emily',
           'Chen',
           '0433444555',
           NULL,
           'T',
           1 );

INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 11,
           'Marcus',
           'Thompson',
           '0444555666',
           NULL,
           'T',
           1 );

-- insert 2 mechanic
INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 21,
           'Jennifer',
           'Lopez',
           '0455666777',
           NULL,
           'M',
           2 );

INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 22,
           'David',
           'Kim',
           '0466777888',
           NULL,
           'M',
           2 );

-- insert 4 driver
INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 30,
           'Michael',
           'Johnson',
           '0477888999',
           'DL-98765432',
           'D',
           2 );

INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 31,
           'Lisa',
           'Anderson',
           '0488999000',
           'DL-12345678',
           'D',
           2 );

INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 32,
           'Robert',
           'Smith',
           '0499000111',
           'DL-55566677',
           'D',
           2 );

INSERT INTO employee (
    emp_no,
    emp_gname,
    emp_fname,
    emp_contact_no,
    emp_licenceno,
    emp_role,
    emp_no_manager
) VALUES ( 33,
           'Karen',
           'White',
           '0412345678',
           'DL-44433322',
           'D',
           2 );

--------------------------------------
--INSERT INTO quote
--------------------------------------
-- Customer 1 (FreshBox)
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 1,
           TO_DATE('02-May-2026','dd-Mon-yyyy'),
           TO_DATE('10-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Sydney',
           1500.00,
           1,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 2,
           TO_DATE('05-May-2026','dd-Mon-yyyy'),
           TO_DATE('12-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Brisbane',
           2200.00,
           1,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 3,
           TO_DATE('10-May-2026','dd-Mon-yyyy'),
           TO_DATE('18-May-2026','dd-Mon-yyyy'),
           'Sydney',
           'Adelaide',
           1800.00,
           1,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 4,
           TO_DATE('15-May-2026','dd-Mon-yyyy'),
           TO_DATE('22-May-2026','dd-Mon-yyyy'),
           'Perth',
           'Melbourne',
           3500.00,
           1,
           11 );

-- Customer 4 
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 5,
           TO_DATE('03-May-2026','dd-Mon-yyyy'),
           TO_DATE('11-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Geelong',
           500.00,
           4,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 6,
           TO_DATE('06-May-2026','dd-Mon-yyyy'),
           TO_DATE('14-May-2026','dd-Mon-yyyy'),
           'Ballarat',
           'Melbourne',
           600.00,
           4,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 7,
           TO_DATE('12-May-2026','dd-Mon-yyyy'),
           TO_DATE('20-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Sydney',
           1600.00,
           4,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 8,
           TO_DATE('18-May-2026','dd-Mon-yyyy'),
           TO_DATE('25-May-2026','dd-Mon-yyyy'),
           'Sydney',
           'Brisbane',
           1400.00,
           4,
           11 );

-- Customer 5 
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 9,
           TO_DATE('01-May-2026','dd-Mon-yyyy'),
           TO_DATE('08-May-2026','dd-Mon-yyyy'),
           'Brisbane',
           'Gold Coast',
           400.00,
           5,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 10,
           TO_DATE('04-May-2026','dd-Mon-yyyy'),
           TO_DATE('15-May-2026','dd-Mon-yyyy'),
           'Brisbane',
           'Sydney',
           1900.00,
           5,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 11,
           TO_DATE('14-May-2026','dd-Mon-yyyy'),
           TO_DATE('21-May-2026','dd-Mon-yyyy'),
           'Sydney',
           'Melbourne',
           1700.00,
           5,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 12,
           TO_DATE('20-May-2026','dd-Mon-yyyy'),
           TO_DATE('28-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Adelaide',
           1650.00,
           5,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 13,
           TO_DATE('01-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('10-Jun-2026','dd-Mon-yyyy'),
           'Perth',
           'Sydney',
           4262.50,
           5,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 14,
           TO_DATE('15-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('22-Jun-2026','dd-Mon-yyyy'),
           'Darwin',
           'Brisbane',
           3400.00,
           5,
           11 );

-- Customer 8 
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 15,
           TO_DATE('02-May-2026','dd-Mon-yyyy'),
           TO_DATE('09-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Frankston',
           300.00,
           8,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 16,
           TO_DATE('05-May-2026','dd-Mon-yyyy'),
           TO_DATE('13-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Sydney',
           1550.00,
           8,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 17,
           TO_DATE('11-May-2026','dd-Mon-yyyy'),
           TO_DATE('19-May-2026','dd-Mon-yyyy'),
           'Sydney',
           'Canberra',
           900.00,
           8,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 18,
           TO_DATE('20-May-2026','dd-Mon-yyyy'),
           TO_DATE('27-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Adelaide',
           1600.00,
           8,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 19,
           TO_DATE('25-May-2026','dd-Mon-yyyy'),
           TO_DATE('02-Jun-2026','dd-Mon-yyyy'),
           'Adelaide',
           'Perth',
           3100.00,
           8,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 20,
           TO_DATE('05-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('12-Jun-2026','dd-Mon-yyyy'),
           'Brisbane',
           'Sydney',
           1450.00,
           8,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 21,
           TO_DATE('12-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('20-Jun-2026','dd-Mon-yyyy'),
           'Sydney',
           'Melbourne',
           1471.74,
           8,
           10 );

-- Customer 17 
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 22,
           TO_DATE('03-May-2026','dd-Mon-yyyy'),
           TO_DATE('10-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Geelong',
           450.00,
           17,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 23,
           TO_DATE('08-May-2026','dd-Mon-yyyy'),
           TO_DATE('16-May-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Sydney',
           1650.00,
           17,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 24,
           TO_DATE('15-May-2026','dd-Mon-yyyy'),
           TO_DATE('22-May-2026','dd-Mon-yyyy'),
           'Sydney',
           'Newcastle',
           750.00,
           17,
           10 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 25,
           TO_DATE('22-May-2026','dd-Mon-yyyy'),
           TO_DATE('30-May-2026','dd-Mon-yyyy'),
           'Sydney',
           'Brisbane',
           1550.00,
           17,
           11 );
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 26,
           TO_DATE('02-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('09-Jun-2026','dd-Mon-yyyy'),
           'Brisbane',
           'Rockhampton',
           2081.00,
           17,
           11 );

-- Extra Quotes 
INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 27,
           TO_DATE('10-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('20-Jun-2026','dd-Mon-yyyy'),
           'Melbourne',
           'Mildura',
           950.00,
           1,
           10 );

INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 28,
           TO_DATE('11-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('22-Jun-2026','dd-Mon-yyyy'),
           'Sydney',
           'Dubbo',
           880.00,
           4,
           11 );

INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 29,
           TO_DATE('12-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('19-Jun-2026','dd-Mon-yyyy'),
           'Adelaide',
           'Melbourne',
           1400.00,
           4,
           10 );

INSERT INTO quote (
    quote_no,
    quote_prepared_date,
    quote_pref_start_date,
    quote_start_location,
    quote_end_location,
    quote_cost,
    cust_no,
    emp_no
) VALUES ( 30,
           TO_DATE('14-Jun-2026','dd-Mon-yyyy'),
           TO_DATE('21-Jun-2026','dd-Mon-yyyy'),
           'Brisbane',
           'Cairns',
           2500.00,
           5,
           11 );

--------------------------------------
--INSERT INTO job
--------------------------------------

-- 5 Jobs with DIFFERENT costs than the original quote 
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
) VALUES ( 1,
           TO_DATE('10-May-2026 08:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('11-May-2026 17:00','dd-Mon-yyyy hh24:mi'),
           1600.00,
           'Y',
           1,
           10,
           30,
           'TRL01',
           '1HGBH41JXMN109186' );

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
) VALUES ( 2,
           TO_DATE('12-May-2026 06:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('14-May-2026 12:00','dd-Mon-yyyy hh24:mi'),
           2100.00,
           'Y',
           2,
           10,
           31,
           'TRL02',
           '2FMDK3GC8BBA12345' );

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
) VALUES ( 3,
           TO_DATE('18-May-2026 09:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('19-May-2026 15:00','dd-Mon-yyyy hh24:mi'),
           1950.00,
           'Y',
           3,
           11,
           32,
           'TRL03',
           '3VWFE21C04M000001' );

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
) VALUES ( 4,
           TO_DATE('22-May-2026 05:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('25-May-2026 18:00','dd-Mon-yyyy hh24:mi'),
           3300.00,
           'Y',
           4,
           11,
           33,
           'TRL04',
           '4T1BF1FK5CU123456' );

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
) VALUES ( 5,
           TO_DATE('11-May-2026 10:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('11-May-2026 14:00','dd-Mon-yyyy hh24:mi'),
           550.00,
           'Y',
           5,
           10,
           30,
           'TRL06',
           '1FTFW1ET5DFC10112' );

-- 5 Jobs with the same cost as the quote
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
) VALUES ( 6,
           TO_DATE('14-May-2026 09:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('14-May-2026 13:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           6,
           10,
           31,
           'TRL07',
           '2C4RDGCG8ER123789' );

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
) VALUES ( 7,
           TO_DATE('20-May-2026 08:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('21-May-2026 16:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'N',
           7,
           11,
           32,
           'TRL08',
           '5XYKT3A69CG234567' );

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
) VALUES ( 8,
           TO_DATE('25-May-2026 07:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('26-May-2026 17:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           8,
           11,
           33,
           'TRL05',
           '1HGBH41JXMN109186' );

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
) VALUES ( 9,
           TO_DATE('08-May-2026 09:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('08-May-2026 12:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           9,
           10,
           30,
           'TRL08',
           '2FMDK3GC8BBA12345' );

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
) VALUES ( 10,
           TO_DATE('15-May-2026 06:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('16-May-2026 14:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           10,
           10,
           31,
           'TRL01',
           '3VWFE21C04M000001' );

-- Remaining Jobs 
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
) VALUES ( 11,
           TO_DATE('21-May-2026 08:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('22-May-2026 17:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           11,
           11,
           32,
           'TRL01',
           '1HGBH41JXMN109186' );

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
) VALUES ( 12,
           TO_DATE('28-May-2026 07:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('29-May-2026 16:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           12,
           10,
           33,
           'TRL02',
           '2FMDK3GC8BBA12345' );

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
) VALUES ( 13,
           TO_DATE('10-Jun-2026 05:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('12-Jun-2026 19:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           13,
           11,
           30,
           'TRL08',
           '5XYKT3A69CG234567' );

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
) VALUES ( 14,
           TO_DATE('22-Jun-2026 08:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('24-Jun-2026 15:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'N',
           14,
           11,
           31,
           'TRL06',
           '1FTFW1ET5DFC10112' );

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
) VALUES ( 15,
           TO_DATE('09-May-2026 09:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('09-May-2026 11:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           15,
           10,
           32,
           'TRL07',
           '2C4RDGCG8ER123789' );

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
) VALUES ( 16,
           TO_DATE('13-May-2026 08:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('14-May-2026 17:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           16,
           11,
           33,
           'TRL01',
           '1HGBH41JXMN109186' );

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
) VALUES ( 17,
           TO_DATE('19-May-2026 10:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('19-May-2026 14:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           17,
           10,
           30,
           'TRL04',
           '4T1BF1FK5CU123456' );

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
) VALUES ( 18,
           TO_DATE('27-May-2026 07:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('28-May-2026 16:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           18,
           11,
           31,
           'TRL03',
           '2C4RDGCG8ER123789' );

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
) VALUES ( 19,
           TO_DATE('02-Jun-2026 06:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('05-Jun-2026 18:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'N',
           19,
           10,
           32,
           'TRL02',
           '5FNRL5H40BB098765' );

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
) VALUES ( 20,
           TO_DATE('12-Jun-2026 08:00','dd-Mon-yyyy hh24:mi'),
           TO_DATE('13-Jun-2026 15:00','dd-Mon-yyyy hh24:mi'),
           NULL,
           'Y',
           20,
           11,
           33,
           'TRL04',
           '1FTFW1ET5DFC10112' );

COMMIT;