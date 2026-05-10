/*
Applied Task 9
AT9.sql

student id: 35894342
student name: Lingsha Deng
last modified date: 10/5/2026

*/
select  rent_no, d.drone_id, dt_model, manuf_name, to_char(rent_out_dt, 'dd Mon yyyy hh:mi AM') AS DATE_TIME_OUT,
emp_no_out ||' '||e2.emp_fname||' '||e2.emp_lname as EMPLOYEE_OUT,
emp_no_in||' '||e1.emp_fname||' '||e1.emp_lname as EMPLOYEE_IN
FROM drone.rental r JOIN drone.drone d
on r.drone_id = d.drone_id
JOIN drone.drone_type dt ON d.dt_code = dt.dt_code
JOIN drone.manufacturer m ON dt.manuf_id = m.manuf_id
JOIN drone.employee e1 ON e1.emp_no = r.emp_no_in 
JOIN drone.employee e2 ON e2.emp_no = r.emp_no_out

order by rent_out_dt DESC;
