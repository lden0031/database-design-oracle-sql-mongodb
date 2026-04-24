/*
Databases Applied 7
applied7_alter.sql

student id: 35894342
student name: Lingsha Deng
last modified date: 4.24

*/

set echo on
spool at7_schema_output.txt
drop table salesrep cascade constraints purge;
drop table salesrep_drug cascade constraints purge;
drop table drug cascade constraints purge;
CREATE TABLE salesrep (
    slsrep_id     NUMBER(3) NOT NULL,
    slsrep_name   VARCHAR2(50) NOT NULL,
    slsrep_mobile     CHAR(10) NOT NULL
);

COMMENT ON COLUMN salesrep.slsrep_id IS
    'Salesrep id';
COMMENT ON COLUMN salesrep.slsrep_name IS
    'Salesrep name';
COMMENT ON COLUMN salesrep.slsrep_mobile IS
    'Salesrep mobile';


alter table salesrep add constraint salesrep_pk primary key (slsrep_id);
alter table salesrep add constraint uq_salesrep_mobile UNIQUE (slsrep_mobile);



spool off
set echo off