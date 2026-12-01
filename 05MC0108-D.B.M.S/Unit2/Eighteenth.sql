/*

Write a PL/SQL block to calculate the square and cube of the given
number.

*/
SET SERVEROUTPUT ON
SET FEEDBACK OFF
SET VERIFY OFF

DECLARE
	NUM NUMBER(10,2);
	SQ NUMBER(10,2);
	CB NUMBER(10,2);
BEGIN
	NUM:=&NUM;
	SQ:=NUM*NUM;
	CB:=NUM*NUM*NUM;
	DBMS_OUTPUT.PUT_LINE('-------------------------');
	DBMS_OUTPUT.PUT_LINE('Square is: '||SQ);
	DBMS_OUTPUT.PUT_LINE('Cube is: '||CB);
END;
/