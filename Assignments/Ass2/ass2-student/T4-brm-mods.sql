--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T4-brm-mods.sql

--Student ID: 35894342 
--Student Name: Lingsha Deng

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

--4(a)
ALTER TABLE quote ADD (
    quote_status                 CHAR(1) DEFAULT 'N' NOT NULL,
    CONSTRAINT chk_quote_status CHECK ( quote_status IN ( 'Y',
                                                          'N' ) ),
    quote_not_conv_to_job_reason VARCHAR2(100)
);

COMMENT ON COLUMN quote.quote_status IS
    'Flag to note whether quote has been assigned to a job or not (Y or N)';

COMMENT ON COLUMN quote.quote_not_conv_to_job_reason IS
    'Reason of quote not being converted to a job';

UPDATE quote
   SET
    quote_status = 'Y'
 WHERE quote_no IN (
    SELECT quote_no
      FROM job
);

COMMIT;

SELECT *
  FROM quote;

DESC quote;

--4(b)
DROP TABLE service CASCADE CONSTRAINTS PURGE;

DROP TABLE service_task CASCADE CONSTRAINTS PURGE;

DROP TABLE service_task_list CASCADE CONSTRAINTS PURGE;

CREATE TABLE service (
    service_no       NUMERIC(5) NOT NULL,
    service_start_dt DATE NOT NULL,
    service_end_dt   DATE,
    truck_vin        CHAR(17) NOT NULL
);

COMMENT ON COLUMN service.service_no IS
    'Service number';

COMMENT ON COLUMN service.service_start_dt IS
    'The start date and time for the service';

COMMENT ON COLUMN service.service_end_dt IS
    'The end date and time for the service';

COMMENT ON COLUMN service.truck_vin IS
    'Vehicle Indentification Number (VIN)';

ALTER TABLE service ADD CONSTRAINT service_pk PRIMARY KEY ( service_no );

ALTER TABLE service
    ADD CONSTRAINT truck_service_fk FOREIGN KEY ( truck_vin )
        REFERENCES truck ( truck_vin );

CREATE TABLE service_task_list (
    service_task_list_no   NUMERIC(5) NOT NULL,
    service_task_list_name VARCHAR2(50) NOT NULL
);

COMMENT ON COLUMN service_task.service_task_list_no IS
    'Task number';

COMMENT ON COLUMN service_task.service_task_list_name IS
    'Task name';

ALTER TABLE service_task_list ADD CONSTRAINT service_task_list_pk PRIMARY KEY ( service_task_list_no
);

ALTER TABLE service_task_list ADD CONSTRAINT uq_service_task_list_name UNIQUE ( service_task_list_name
);

CREATE TABLE service_task (
    service_task_list_no NUMERIC(5) NOT NULL,
    service_no           NUMERIC(5) NOT NULL,
    task_note            VARCHAR2(200),
    mech_emp_no          NUMERIC(3) NOT NULL
);

COMMENT ON COLUMN service_task.service_task_list_no IS
    'Task number';

COMMENT ON COLUMN service_task.service_no IS
    'Service number';

COMMENT ON COLUMN service_task.task_note IS
    'The note for the task';

COMMENT ON COLUMN service_task.mech_emp_no IS
    'The mechanic who does the task';

ALTER TABLE service_task ADD CONSTRAINT service_task_pk PRIMARY KEY ( service_no,
                                                                      service_task_list_no
                                                                      );

ALTER TABLE service_task
    ADD CONSTRAINT service_service_task_fk FOREIGN KEY ( service_no )
        REFERENCES service ( service_no );

ALTER TABLE service_task
    ADD CONSTRAINT service_task_list_service_task_fk FOREIGN KEY ( service_task_list_no
    )
        REFERENCES service_task_list ( service_task_list_no );

ALTER TABLE service_task
    ADD CONSTRAINT employee_service_task_fk FOREIGN KEY ( mech_emp_no )
        REFERENCES employee ( emp_no );


DESC service;
DESC service_task;
DESC service_task_list;