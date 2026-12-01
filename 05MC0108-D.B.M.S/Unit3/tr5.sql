--Write a trigger to restrict user from using tables on Sunday,time from 9 am,5 pm.
CREATE OR REPLACE TRIGGER TR_RESTRICT_1
BEFORE INSERT OR UPDATE OR DELETE ON EMP
FOR EACH ROW

BEGIN
IF TRIM (TO_CHAR (SYSDATE, 'Day')) = 'Tuesday' THEN
RAISE_APPLICATION_ERROR (-20420, 'You cannot modify data on Tuesday');
END IF;
END;
/