/*
Databases Applied 7
applied7_schema.sql

student id: 
student name:
last modified date:

*/
set echo on
spool applied7_schema_output.txt
-- DDL for Student-Unit-Enrolment model (using ALTER TABLE)
--

--
-- Place DROP commands at head of schema file
--
drop table enrolment cascade constraints purge;
drop table student cascade constraints purge;
drop table unit cascade constraints purge;

-- Create Tables
-- Here using both table and column constraints
--

CREATE TABLE student (
    stu_nbr     NUMBER(8) NOT NULL,
    stu_lname   VARCHAR2(50),
    stu_fname   VARCHAR2(50),
    stu_dob     DATE NOT NULL
);

COMMENT ON COLUMN student.stu_nbr IS
    'Student number';

COMMENT ON COLUMN student.stu_lname IS
    'Student last name';

COMMENT ON COLUMN student.stu_fname IS
    'Student first name';

COMMENT ON COLUMN student.stu_dob IS
    'Student date of birth';

/* Add STUDENT constraints here */
alter table student add constraint student_pk primary key (stu_nbr);
alter table student add constraint chk_stu_nbr CHECK (stu_nbr > 1000000);
/* Add UNIT data types here */


CREATE TABLE unit (
    unit_code CHAR(7) NOT NULL  ,
    unit_name VARCHAR2(50)  NOT NULL
);

COMMENT ON COLUMN unit.unit_code IS
    'Unit code';

COMMENT ON COLUMN unit.unit_name IS
    'Unit name';

/* Add UNIT constraints here */
alter table unit add constraint unit_pk primary key (unit_code);
alter table unit add constraint uq_unit_name UNIQUE (unit_name);
/* Add ENROLMENT attributes and data types here */
CREATE TABLE enrolment (
    stu_nbr number(8) not null ,
    unit_code char(7) not null,
    enrol_year number(4) not null,
    enrol_semester char(1) not null,
    enrol_mark number(3),
    enrol_grade char(3)
);

COMMENT ON COLUMN enrolment.stu_nbr IS
    'Student number';

COMMENT ON COLUMN enrolment.unit_code IS
    'Unit code';

COMMENT ON COLUMN enrolment.enrol_year IS
    'Enrolment year';

COMMENT ON COLUMN enrolment.enrol_semester IS
    'Enrolment semester';

COMMENT ON COLUMN enrolment.enrol_mark IS
    'Enrolment mark (real)';

COMMENT ON COLUMN enrolment.enrol_grade IS
    'Enrolment grade (letter)';

/* Add ENROLMENT constraints here */
alter table enrolment
    add constraint enrolment_pk
        primary key ( stu_nbr,
                      unit_code,
                      enrol_year,
                      enrol_semester );
alter table enrolment
    add constraint unit_enrolment_fk foreign key ( unit_code )
        references unit ( unit_code );
alter table enrolment
    add constraint student_enrolment_fk foreign key ( stu_nbr )
        references student ( stu_nbr );
alter table enrolment
    add constraint chk_enrol_semester
        check ( enrol_semester in ( '1',
                                    '2',
                                    '3' ) );

spool off
set echo off