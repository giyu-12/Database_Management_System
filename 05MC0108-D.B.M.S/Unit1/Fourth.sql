-- Write a program in PL/SQL to divide two number.
SET SERVEROUTPUT ON
  DECLARE
   A NUMBER(5):=15;
   B NUMBER(5);
   C NUMBER(5);
   BEGIN
    B:=5;
    C:=(A/B);
    DBMS_OUTPUT.PUT_LINE('The divider of :'||A||'/'||B||'='||C);
    END;
   /