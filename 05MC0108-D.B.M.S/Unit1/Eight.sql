/*
Write a pl/sql program to perform:
 area of circle,
 area of rectangle,
 circumference of circle.
*/

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE

R NUMBER(6);
PI CONSTANT NUMBER:=3.14;
L NUMBER(10);
B NUMBER(10);
CAREA NUMBER(5,2);
RAREA NUMBER(5,2);
CIR NUMBER(5,2);

BEGIN

R:=&R;
L:=&L;
B:=&B;


DBMS_OUTPUT.PUT_LINE('----------------------');
CAREA:=PI*R*R;
DBMS_OUTPUT.PUT_LINE('Area of circle is: '||CAREA);
RAREA:=L*B;
DBMS_OUTPUT.PUT_LINE('Area of rectangle is: '||RAREA);
CIR:=2*PI*R;
DBMS_OUTPUT.PUT_LINE('Circumference of circle is: '||CIR);

END;
/
	
