-- Problem statement 7(1) - Explicit Cursor (students detained (D) who are having attendance less than 75%)

create table stud21(
rollno number(2),
att number(3),
status varchar(10)
);

create table d_stud(
roll number(2),
att number(3)
);

insert into stud21 values (11, 65, 'P');
insert into stud21 values (12, 75, 'P');
insert into stud21 values (13, 47, 'P');
insert into stud21 values (14, 88, 'P');
insert into stud21 values (15, 90, 'P');

select* from stud21;

DECLARE
    CURSOR curr_att IS 
        select rollno, att, status
        from stud21
        where att < 75;
    
    mroll stud21.rollno%type;
    matt stud21.att%type;
    mstatus stud21.status%type;
    
BEGIN
    open curr_att;
    LOOP
        FETCH curr_att into mroll, matt, mstatus;
        EXIT when curr_att%NOTFOUND;
        update stud21 set status = 'D' where rollno = mroll;
        insert into d_stud values (mroll, matt);
    END LOOP;
    
END;
/

Select * from stud21;
Select * from d_stud;