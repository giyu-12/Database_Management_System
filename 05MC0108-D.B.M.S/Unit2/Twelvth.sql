-- Write a PL/SQL program to print value from 1 to 100 using while loop.

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
	N NUMBER:=1;
BEGIN
	DBMS_OUTPUT.PUT_LINE('Printing values from 1 to 100 using while loop');
	WHILE(N<=100) LOOP
	DBMS_OUTPUT.PUT(N||' ');
	N:=N+1;
	END LOOP;
	DBMS_OUTPUT.NEW_LINE;

END;
/