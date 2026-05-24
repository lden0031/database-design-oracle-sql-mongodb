/*
Applied Task 11
AT11.sql

student id: 35894342
student name: Lingsha Deng
last modified date: 25/5/2026

*/

SPOOL AT11-run.txt
SET PAGESIZE 100
SET LINESIZE 400

select c.cust_id,
       upper(cust_fname)
       || ', '
       || cust_lname as customer_name,
       count(distinct ct.ct_id) as courses_completed,
       count(rent_no) as rentals_completed,
       lpad(
           to_char(
               count(rent_no) * 100 /(
                   select count(rent_no)
                     from drone.rental
                    where rent_in_dt is not null
               ),
               '990.9'
           )
           || '%',
           19,
           ' '
       ) as percent_all_rentals
  from drone.customer c
  join drone.cust_train ct
on c.cust_id = ct.cust_id
  left outer join drone.rental r
on r.ct_id = ct.ct_id
 group by c.cust_id,
          upper(cust_fname)
          || ', '
          || cust_lname
 order by cust_id;

SPOOL OFF;