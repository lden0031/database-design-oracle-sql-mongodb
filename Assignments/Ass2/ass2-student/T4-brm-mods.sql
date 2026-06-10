--*****PLEASE ENTER YOUR DETAILS BELOW*****
--T4-brm-mods.sql

--Student ID: 35894342 
--Student Name: Lingsha Deng

/*
    -- Submission Declaration - must not be removed - removal will result in no marks being awarded --
    In submitting this SQL script, I confirm that this is my own work without coding assistance from Generative AI
*/

--4(a)
-- Step 1: Alter the QUOTE table to add a operational status flag and non-conversion reason column.
-- The status defaults to 'N' (Not converted) and is bound by a domain check constraint.
ALTER TABLE quote ADD (
    quote_status                 CHAR(1) DEFAULT 'N' NOT NULL,
    CONSTRAINT chk_quote_status CHECK ( quote_status IN ( 'Y',
                                                          'N' ) ),
    quote_not_conv_to_job_reason VARCHAR2(100)
);

-- comments for attributes
COMMENT ON COLUMN quote.quote_status IS
    'Flag to note whether quote has been assigned to a job or not (Y or N)';

COMMENT ON COLUMN quote.quote_not_conv_to_job_reason IS
    'Reason of quote not being converted to a job';

-- Step 2: Update existing data
-- Synchronizes live records by setting status to 'Y' for quotes that have a corresponding execution entry in the JOB table.
UPDATE quote
   SET
    quote_status = 'Y'
 WHERE quote_no IN (
    SELECT quote_no
      FROM job
);

COMMIT;

-- Verification commands to display current structural metadata and row states
SELECT *
  FROM quote;

DESC quote;

--4(b)
DROP TABLE service CASCADE CONSTRAINTS PURGE;

DROP TABLE service_task CASCADE CONSTRAINTS PURGE;

DROP TABLE service_task_list CASCADE CONSTRAINTS PURGE;

-- Captures independent servicing events linked to a specific company vehicle.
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

-- Primary key definition and relationship routing back to the TRUCK table
ALTER TABLE service ADD CONSTRAINT service_pk PRIMARY KEY ( service_no );

ALTER TABLE service
    ADD CONSTRAINT truck_service_fk FOREIGN KEY ( truck_vin )
        REFERENCES truck ( truck_vin );

-- Acts as a systemic catalog containing static  (e.g. oil changes, tire rotations, or brake inspections)
CREATE TABLE service_task_list (
    service_task_list_no   NUMERIC(5) NOT NULL,
    service_task_list_name VARCHAR2(50) NOT NULL
);

COMMENT ON COLUMN service_task_list.service_task_list_no IS
    'Task number';

COMMENT ON COLUMN service_task_list.service_task_list_name IS
    'Task name';

ALTER TABLE service_task_list ADD CONSTRAINT service_task_list_pk PRIMARY KEY ( service_task_list_no
);

ALTER TABLE service_task_list ADD CONSTRAINT uq_service_task_list_name UNIQUE ( service_task_list_name
);

-- Bridges 'service' and 'service_task_list' to resolve a Many-to-Many operational relationship.
-- Represents individual line items executed during a singular truck maintenance session.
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

-- Composite Primary Key guarantees a unique task template is not recorded more than once within the same servicing session
ALTER TABLE service_task ADD CONSTRAINT service_task_pk PRIMARY KEY ( service_no,
                                                                      service_task_list_no
                                                                      );

-- Establish directional referential integrity paths
ALTER TABLE service_task
    ADD CONSTRAINT service_service_task_fk FOREIGN KEY ( service_no )
        REFERENCES service ( service_no );

ALTER TABLE service_task
    ADD CONSTRAINT service_task_list_service_task_fk FOREIGN KEY ( service_task_list_no
    )
        REFERENCES service_task_list ( service_task_list_no );

-- Restricts mechanic assignments strictly to valid enterprise employee identifiers
ALTER TABLE service_task
    ADD CONSTRAINT employee_service_task_fk FOREIGN KEY ( mech_emp_no )
        REFERENCES employee ( emp_no );


DESC service;
DESC service_task;
DESC service_task_list;