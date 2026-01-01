--9th                                                                                                                                                                    CREATE TABLE Borrower (
    rollno NUMBER(5),
    name VARCHAR2(30),
    dateofissue DATE,
    nameofbook VARCHAR2(30),
    status CHAR(1)
);

CREATE TABLE Library_Audit (
    rollno NUMBER(5),
    name VARCHAR2(30),
    dateofissue DATE,
    nameofbook VARCHAR2(30),
    status CHAR(1),
    action_time DATE
   );

-- Step 2: Insert sample data
INSERT INTO Borrower VALUES (1, 'Atul', TO_DATE('2024-09-15', 'YYYY-MM-DD'), 'DBMS', 'I');
INSERT INTO Borrower VALUES (2, 'Riya', TO_DATE('2024-10-01', 'YYYY-MM-DD'), 'DSA', 'I');
INSERT INTO Borrower VALUES (3, 'Neha', TO_DATE('2024-10-25', 'YYYY-MM-DD'), 'OOP', 'I');
COMMIT;
set serveroutput on;
create or replace trigger before_up_del
before update or delete
on  Borrower
for each row 
begin
    insert into Library_Audit values(
    :old.rollno,
    :old.name,
    :old.dateofissue,
    :old.nameofbook,
    :old.status,
    sysdate
    );
dbms_output.put_line("trigger completetly performed")
end;
/


delete from borrower where rollno = 2;
update borrower set status = 'R' where rollno = 1;

select * from Library_Audit;