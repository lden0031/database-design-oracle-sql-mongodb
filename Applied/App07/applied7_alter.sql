/*
Databases Applied 7
applied7_alter.sql

student id: 
student name:
last modified date:

*/
set echo on
spool applied7_alter_output.txt
--Task 1
alter table unit add(
    unit_credit_points number (2,0) default 6 not null ,
    constraint chk_unitcreditpoints CHECK (unit_credit_points in (3,6,12))
);
comment on column unit.unit_credit_points is 'Unit credit points';
--Task 2
drop table course cascade constraints purge;
drop table course_unit cascade constraints purge;

create table course 
(course_code char(5) not null,
course_name varchar2(20) not null,
course_totalpoints number(3) not null
);

--comments on colums should be added here
alter table course add constraint course_pk primary key (course_code);

create table course_unit (
    course_code char(5) not null,
    unit_code char(7) not null
);
--comments
alter table course_unit add constraint course_unit_pk primary key(
                                                    course_code,
                                                    unit_code
) ;

alter table course_unit add constraint course_courseunit_pk foreign key(course_code)
references course(course_code);
alter table course_unit add constraint unit_courseunit_pk foreign key(unit_code)
references unit(unit_code);
-- observe the unit column
describe unit;
describe course;
describe course_unit;

spool off
set echo off