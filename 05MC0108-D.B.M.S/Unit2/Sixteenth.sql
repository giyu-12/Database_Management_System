/*

Write a PL/SQL block which converts temperature from Celsius to
Fahrenheit.

*/
SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

ACCEPT C PROMPT "Enter your choice,given:1. Convert Celsius to Fahrenheit 2. Convert Fahrenheit to Celsius: "

DECLARE
	CHOICE NUMBER(10,2);
	CE NUMBER(10,2);
	FA NUMBER(10,2);

BEGIN
	CHOICE:=&C;
	CE:=&CE;
	FA:=&FA;
	IF CHOICE = 1 THEN
		FA:=(CE * 9/5) + 32;
		DBMS_OUTPUT.PUT_LINE('-----------------------');
		DBMS_OUTPUT.PUT_LINE('Temperature in Celsius is: '||CE);
		DBMS_OUTPUT.PUT_LINE('Temperature in Fahrenheit is: '||FA);

	ELSIF CHOICE = 2 THEN
		CE:=(FA - 32) * 5/9;
		DBMS_OUTPUT.PUT_LINE('-----------------------');
		DBMS_OUTPUT.PUT_LINE('Temperature in Fahrenheit is: '||FA);
		DBMS_OUTPUT.PUT_LINE('Temperature in Celsius is: '||CE);

	ELSE
		DBMS_OUTPUT.PUT_LINE('------------------------');
		DBMS_OUTPUT.PUT_LINE('Invalid Choice!!!');
	
	END IF;

END;
/