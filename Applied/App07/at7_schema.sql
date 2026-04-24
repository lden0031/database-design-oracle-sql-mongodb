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

CREATE TABLE drug (
    drug_code     CHAR(6) NOT NULL,
    drug_name   VARCHAR2(50) NOT NULL,
    drug_pbs     CHAR(1) NOT NULL
);

COMMENT ON COLUMN drug.drug_code  IS
    'Drug code';
COMMENT ON COLUMN drug.drug_name  IS
    'Drug name';
COMMENT ON COLUMN drug.drug_pbs IS
    'Drug PBS';
alter table drug add constraint drug_pk primary key (drug_code);
alter table drug
    add constraint chk_drug_pbs
        check ( drug_pbs in ( 'Y',
                              'N' ) );

CREATE TABLE salesrep_drug (
    drug_code     CHAR(6) NOT NULL,
    slsrep_id   NUMBER(3) NOT NULL,
    sd_date_assigned     Date NOT NULL
);

COMMENT ON COLUMN salesrep_drug.drug_code IS
    'Drug code';
COMMENT ON COLUMN salesrep_drug.slsrep_id IS
    'Salesrep id';
COMMENT ON COLUMN salesrep_drug.sd_date_assigned IS
    'Salesrep drug date assigned';

alter table salesrep_drug
    add constraint salesrep_drug_pk
        primary key ( drug_code,
                      slsrep_id );
alter table salesrep_drug
    add constraint drug_salesrep_drug_fk foreign key ( drug_code )
        references drug ( drug_code );
alter table salesrep_drug
    add constraint salesrep_salesrep_drug_fk foreign key ( slsrep_id )
        references salesrep ( slsrep_id );
spool off
set echo off