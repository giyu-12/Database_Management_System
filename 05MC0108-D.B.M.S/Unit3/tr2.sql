--Write a trigger to insert into emp table also inserted in newemp table.
CREATE OR REPLACE TRIGGER TR_INSERT
BEFORE INSERT ON EMP
FOR EACH ROW

BEGIN
INSERT INTO NEWEMP (EID, ENAME, SAL)VALUES
(:NEW.EID,:NEW.ENAME,:NEW.SAL);
END;
/