/*
Applied Task 10
AT10.sql

student id: 35894342
student name: Lingsha Deng
last modified date: 18/5/2026

*/

SPOOL AT10-run.txt

select d.drone_id ,dt_model , TO_CHAR(d.drone_pur_date, 'FMDD Month YYYY') as PURCHARSEDATE, 
count (ds_date_serviced) as TIMESERVICED
from drone.DRONE d
join drone.drone_type dt on d.dt_code = dt.dt_code
join drone.drone_service ds on d.drone_id = ds.drone_id
where upper(dt_model) != upper('DJI Inspire 2')
group by d.drone_id ,dt_model , TO_CHAR(d.drone_pur_date, 'FMDD Month YYYY')
having count (ds_date_serviced) > (
    select avg(count (ds_date_serviced))
    from drone.drone_service
    group by drone_id
)
order by dt_model, drone_id;

SPOOL OFF;