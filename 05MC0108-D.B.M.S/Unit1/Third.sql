-- Write a program in PL/SQL to multiply two number.
SET SERVEROUTPUT ON
  DECLARE
   A NUMBER(5):=15;
   B NUMBER(5);
   C NUMBER(5);
   BEGIN
    B:=10;
    C:=(A/B);
    DBMS_OUTPUT.PUT_LINE('The product of :'||A||'*'||B||'='||C);
    END;
   /