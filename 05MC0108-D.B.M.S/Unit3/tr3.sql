--Write a trigger to delete record from newemp table ,affects emp table or not. 

CREATE OR REPLACE TRIGGER TR_UPDATE
BEFORE DELETE ON EMP
FOR EACH ROW

BEGIN
INSERT INTO NEWEMP (EID,ENAME,SAL) VALUES
(:OLD.EID,:OLD.ENAME,:OLD.SAL);
END;
/