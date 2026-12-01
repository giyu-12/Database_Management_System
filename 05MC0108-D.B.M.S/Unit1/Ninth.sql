/*
Write a PL/SQL block to accept product name, qty and price from user
and then calculate discount in Rs. based on the given (%).
*/
SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE

PNAME VARCHAR2(20);
QTY NUMBER(5);
PRICE NUMBER(15,2);
TP NUMBER(15,2);
DISCOUNT NUMBER(10);
FP NUMBER(15,2);

BEGIN

PNAME:='&PNAME';
QTY:=&QTY;
PRICE:=&PRICE;
DISCOUNT:=&DISCOUNT;

TP:=(QTY*PRICE);
FP:=(TP-(TP*DISCOUNT/100));

DBMS_OUTPUT.PUT_LINE('-----------------------------------');
DBMS_OUTPUT.PUT_LINE('The product name is: '||PNAME);
DBMS_OUTPUT.PUT_LINE('-----------------------------------');
DBMS_OUTPUT.PUT_LINE('Total Quantity is: '||QTY);
DBMS_OUTPUT.PUT_LINE('-----------------------------------');
DBMS_OUTPUT.PUT_LINE('Price is: '||PRICE);
DBMS_OUTPUT.PUT_LINE('-----------------------------------');
DBMS_OUTPUT.PUT_LINE('Total price is: '||TP);
DBMS_OUTPUT.PUT_LINE('-----------------------------------');
DBMS_OUTPUT.PUT_LINE('Discount is: '||(TP*DISCOUNT)/100);
DBMS_OUTPUT.PUT_LINE('-----------------------------------');
DBMS_OUTPUT.PUT_LINE('Final Price is: '||FP);

END;
/
