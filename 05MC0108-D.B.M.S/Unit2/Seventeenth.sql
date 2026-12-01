/*

Write a PL/SQL block that calculates the simple interest based on given
principal amount, rate of interest and number of years.

*/

DECLARE
	PA NUMBER(10,2);
	R NUMBER(10,2);
	T NUMBER(10,2);
	SI NUMBER(10,2);
	TOTAL NUMBER(10,2);

BEGIN
	PA:=&PA;
	R:=&R;
	T:=&T;
	SI:=(PA*R*T)/100;
	TOTAL:=SI+PA;

	DBMS_OUTPUT.PUT_LINE('-------------------------------');
	DBMS_OUTPUT.PUT_LINE('Principle amount is: '||PA);
	DBMS_OUTPUT.PUT_LINE('The rate of interest is: '||R);
	DBMS_OUTPUT.PUT_LINE('Duration is: '||T);
	DBMS_OUTPUT.PUT_LINE('===============================');
	DBMS_OUTPUT.PUT_LINE('Simple Interest is: '||SI);
	DBMS_OUTPUT.PUT_LINE('Total amount is: '||TOTAL);


END;
/