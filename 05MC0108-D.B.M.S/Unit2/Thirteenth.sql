-- Write a PL/SQL program to print value from 1 to 100 using loop.

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
	N NUMBER:=1;
BEGIN
	DBMS_OUTPUT.PUT_LINE('Printing values using FOR LOOP COMMAND');
	LOOP
	EXIT WHEN N>=101;                          
	DBMS_OUTPUT.PUT(N||' ');
	N:=N+1;
	END LOOP;
	DBMS_OUTPUT.NEW_LINE;

END;
/