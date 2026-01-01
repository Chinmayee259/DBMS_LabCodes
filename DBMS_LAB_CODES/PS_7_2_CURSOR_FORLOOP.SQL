-- PROBLEM STATEMENT 7(2) - CURSOR FOR LOOP

create table employees(
designation varchar(10),
name varchar(20),
manager_id number(5)
);

insert into employees values ('CLERK', 'Sima', 101);
insert into employees values ('PEON', 'Raju', 122);
insert into employees values ('STAFF', 'Amar', 103);
insert into employees values ('CLERK', 'Kirti', 129);
insert into employees values ('CLERK', 'Priyanka', 130);
insert into employees values ('STAFF', 'Sakshi', 120);

select * from employees;

SET SERVEROUTPUT ON;

DECLARE
    CURSOR c1 IS
        SELECT designation, name
        FROM employees
        WHERE designation LIKE '%CLERK' 
        AND manager_id > 120;
BEGIN
    FOR item IN c1 LOOP
        DBMS_OUTPUT.PUT_LINE(item.designation || ' - ' || item.name);
    END LOOP;
END;
/