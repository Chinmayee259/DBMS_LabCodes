-- PROBLEM STATEMENT 8 :- parameterized Cursor that will merge the data available in the newly created table N_RollCall with the data available in the table O_RollCall. If the data in the first table already exist in the second table then that data should be skipped.

-- Create tables
CREATE TABLE N_RollCall (
    Roll NUMBER(10),
    Name VARCHAR2(20)
);

CREATE TABLE O_RollCall (
    Roll NUMBER(10),
    Name VARCHAR2(20)
);

-- Insert sample data
INSERT INTO O_RollCall VALUES (1, 'Riya');
INSERT INTO O_RollCall VALUES (2, 'Aman');

INSERT INTO N_RollCall VALUES (2, 'Aman');
INSERT INTO N_RollCall VALUES (3, 'Neha');
INSERT INTO N_RollCall VALUES (4, 'Raj');

SET SERVEROUTPUT ON;

-- PL/SQL Block
DECLARE
    CURSOR crsr_class IS
        SELECT Roll, Name FROM N_RollCall;

    CURSOR crsr_chk(p_name VARCHAR2) IS
        SELECT Roll FROM O_RollCall WHERE Name = p_name;

    v_roll  N_RollCall.Roll%TYPE;
    v_name  N_RollCall.Name%TYPE;
    v_check O_RollCall.Roll%TYPE;

BEGIN
    OPEN crsr_class;
    LOOP
        FETCH crsr_class INTO v_roll, v_name;
        EXIT WHEN crsr_class%NOTFOUND;

        OPEN crsr_chk(v_name);
        FETCH crsr_chk INTO v_check;

        IF crsr_chk%FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Student ' || v_name || ' already exists in O_RollCall.');
        ELSE
            INSERT INTO O_RollCall VALUES (v_roll, v_name);
            DBMS_OUTPUT.PUT_LINE('Student ' || v_name || ' added to O_RollCall.');
        END IF;

        CLOSE crsr_chk;
    END LOOP;

    CLOSE crsr_class;
END;
/

select * from O_RollCall;

alter table tablename
add constraint con_n unique(col)