/*
Database Teaching Team
applied9_sql_basic.sql

student id: 35894342
student name: Lingsha Deng
last modified date: 8th May

*/

/* Part A - Retrieving data from a single table */

-- A1


-- A2
-- select stuid, stufname , stulname,
-- to_char(studob,'dd-Mon-yyyy') as date_of_birth,
-- stuaddress, stuphone, stuemail
-- FROM uni.student
-- where stuaddress LIKE '%Caulfield%'
-- ORDER BY stuid;

-- -- A3
-- select stuid, stufname as firstname, stulname as lastname,
-- to_char(studob,'dd-Mon-yyyy') as date_of_birth,
-- stuaddress, stuphone, stuemail
-- FROM uni.student
-- where upper(stulname) LIKE 'M%'
-- ORDER BY stuid;

-- A4
-- select stuid, surname, stufname, stuaddress
-- FROM uni.student
-- where upper(surname) LIKE 'S%' and lower(stufname) LIKE '%i%'
-- ORDER BY stuid;
-- -- A5
-- select unitcode, unitname, unitdesc
-- FROM uni.unit
-- where upper(unitname) LIKE 


-- A6


-- A7


-- A8


-- A9
-- select stuid
-- from uni.enrolment
-- where enrolmark is NULL and enrolgrade is NULL
-- AND upper (unitcode) = upper('FIT3176') 
-- AND to_char(ofyear, 'yyyy') ='2020'
-- AND ofsemester =1
-- ORDER BY stuid;


/* Part B - Retrieving data from multiple tables */

-- B1
-- select unitcode, ofsemester, stafffname, stafflname
-- from uni.offering o JOIN uni.staff s 
-- ON o.staffid = s.STAFFID
-- WHERE to_char(ofyear, 'yyyy') = '2021'
-- ORDER BY ofsemester, unitcode;

-- B2
-- select u.unitcode, unitname, to_char(ofyear, 'yyyy') AS offeringyear, ofsemester
-- from uni.unit u JOIN uni.offering o
-- ON u.unitcode = o.unitcode
-- ORDER  BY unitcode, offeringyear, ofsemester;

-- B3
select e.stuid, stufname || ' '|| stulname  as stuname, unitname,ofyear, ofsemester
from uni.enrolment e JOIN uni.student s
ON e.stuid = s.stuid JOIN uni.unit u
On e.unitcode = u.unitcode

WHERE to_char(ofyear, 'yyyy') = '2021' and ofsemester = '1'
ORDER BY unitname,stuid;
-- B4


-- B5


-- B6
-- to_char(enrolmark,)

-- B7
-- unitcode,unitname,prereq_unitcode prereq_unitname
-- select *from uni.unit
-- select *from uni.prereq

-- select u1.unitcode,u1.unitname,prerequnitcode as prereq_unitcode
-- u2.unitname as prereq_unitname 
-- from uni.unit u1 JOIN uni.prereq p ON
-- u1.unitcode = p.PREREQUNITCODE JOIN uni.unit u2 ON
-- u2.unitcode = p.PREREQUNITCODE

-- ORDER BY unitcode;
-- B8


-- B9


-- B10
