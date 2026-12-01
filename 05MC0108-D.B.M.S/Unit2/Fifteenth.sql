/*

Write a PL/SQL block which accepts measurement in feet and displays
it in cm, inch and meter.
inches=feet * 12,cm=feet * 30.48,m= feet * 0.3048
*/
SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

ACCEPT D PROMPT "Enter number to convert it into feet: "

DECLARE
	FEET NUMBER(10,2);
	V_INCH NUMBER(10,2);
	V_METER NUMBER(10,2);
	V_CM NUMBER(10,2);
BEGIN
	FEET:=&D;
	V_INCH:=FEET * 12;
	V_METER:=FEET * 0.3048;
	V_CM:=FEET * 30.48; 

	DBMS_OUTPUT.PUT_LINE('--------------------------------------');
	DBMS_OUTPUT.PUT_LINE('Converted Value in feet is: '||FEET);
	DBMS_OUTPUT.PUT_LINE('Converted value in inches is: '||V_INCH);
	DBMS_OUTPUT.PUT_LINE('Converted value in meter is: '||V_METER);
	DBMS_OUTPUT.PUT_LINE('Converted value in centimeter is: '||V_CM);	 

	
END;
/