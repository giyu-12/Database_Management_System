/*

Write a PL/SQL block which displays gross salary of employees as per
user input EID. (Consider EMP table with EID, EName, Deptno,
Deptname Gender, Age, BasicSal) with appropriate data types.)
Gross_Salary: BASICSAL + (DA + HRA + Medical) – PF. Rules: HRA =
15% of basic, DA = 50% of basic, Medical = Rs. 500, PF = 10% of
basic.


CREATE TABLE EMP_INFO
(
	EID NUMBER(5) ,
	ENAME VARCHAR(50),
	DEPTNO NUMBER(5),
	DEPTNAME VARCHAR(50),
	GENDER VARCHAR(50),
	AGE NUMBER(5),
	BASIC_SAL  NUMBER
);


*/
SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
	EID EMP_INFO.EID%TYPE;
	BASIC_SAL EMP_INFO.BASIC_SAL%TYPE;
	GROSS_SAL REAL;
	DA REAL;
	HRA REAL;
	PF REAL;
	MEDICAL REAL;
BEGIN
 	EID :=&EID;
	SELECT BASIC_SAL INTO BASIC_SAL
	FROM EMP_INFO
	WHERE EID=EID;

	DA := BASIC_SAL*(50/100);
	HRA := BASIC_SAL*(15/100);
	MEDICAL :=500;
	PF :=BASIC_SAL*(10/100);
	GROSS_SAL := BASIC_SAL + (DA + HRA + MEDICAL) - PF;
	DBMS_OUTPUT.PUT_LINE('GROSS SALARY : ' || GROSS_SAL);
END;
  /

