/*
Applied Task 12
AT12.sql

student id: 35894342
student name: Lingsha Deng
last modified date: 7/6/2026
*/

SPOOL AT12-run.txt
set pagesize 300

SELECT
    JSON_OBJECT(
     'drone_id' VALUE drone_id,
     'type' VALUE JSON_OBJECT (
        'code' VALUE dt_code,
        'model' VALUE dt_model,
        'manufacturer' VALUE manuf_name
     ),
     'carrying_capacity' VALUE dt_carry_kg,
     'pur_date' VALUE to_char(drone_pur_date,'dd-Mon-yyyy'),
     'pur_price' VALUE drone_pur_price,
     'total_flighttime' VALUE drone_flight_time,
     'cost_per_hour' VALUE drone_cost_hr,
     'RentalInfo' VALUE JSON_ARRAYAGG (
          JSON_OBJECT (
            'rent_no' VALUE rent_no,
            'bond' VALUE rent_bond,
            'rent_out' VALUE to_char(rent_out_dt,'dd-Mon-yyyy hh24:mi:ss'),
            'rent_in' VALUE to_char(rent_in_dt ,'dd-Mon-yyyy hh24:mi:ss'),
            'custdetails' VALUE c.cust_id || ':' || cust_fname || ' ' || upper(cust_lname)
            )
            ORDER BY rent_no
         ) FORMAT JSON )
    || ','
FROM
    drone.rental r
    NATURAL JOIN drone.drone
    NATURAL JOIN drone.drone_type
    NATURAL JOIN drone.manufacturer
    JOIN drone.cust_train ct on ct.ct_id = r.ct_id
    JOIN drone.customer c on c.cust_id = ct.cust_id
GROUP BY
    drone_id,
    dt_code,
    dt_model,
    manuf_name,
    dt_carry_kg,
    drone_pur_date,
    drone_pur_price,
    drone_flight_time,
    drone_cost_hr
ORDER BY
    drone_id;


SPOOL OFF;