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
