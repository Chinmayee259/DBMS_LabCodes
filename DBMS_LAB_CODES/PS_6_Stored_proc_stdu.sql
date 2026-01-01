-- PROBLEM STATEMENT 6 -  Stored Procedure for Student Categorization

-- Step 1: Create the required tables
CREATE TABLE Stud_Marks (
    Roll_No NUMBER(10),
    Name VARCHAR2(30),
    Total_Marks NUMBER(5)
);

CREATE TABLE Result (
    Roll_No NUMBER(10),
    Name VARCHAR2(30),
    Class VARCHAR2(30)
);

-- Step 2: Insert sample data into Stud_Marks
INSERT INTO Stud_Marks VALUES (1, 'Seema', 1450);
INSERT INTO Stud_Marks VALUES (2, 'Aman', 960);
INSERT INTO Stud_Marks VALUES (3, 'Priya', 880);
INSERT INTO Stud_Marks VALUES (4, 'Rohan', 750);
COMMIT;

SELECT * FROM Stud_Marks;


-- Step 3: Create the Stored Procedure
CREATE OR REPLACE PROCEDURE proc_Grade (
    v_roll IN NUMBER
)
AS
    v_name Stud_Marks.Name%TYPE;
    v_total Stud_Marks.Total_Marks%TYPE;
BEGIN
    -- Step 1: Fetch student details
    SELECT Name, Total_Marks
    INTO v_name, v_total
    FROM Stud_Marks
    WHERE Roll_No = v_roll;

    -- Step 2: Categorize based on marks and insert into Result
    IF v_total <= 1500 AND v_total >= 990 THEN
        INSERT INTO Result VALUES (v_roll, v_name, 'Distinction');

    ELSIF v_total <= 989 AND v_total >= 900 THEN
        INSERT INTO Result VALUES (v_roll, v_name, 'First Class');

    ELSIF v_total <= 899 AND v_total >= 825 THEN
        INSERT INTO Result VALUES (v_roll, v_name, 'Higher Second Class');

    ELSE
        INSERT INTO Result VALUES (v_roll, v_name, 'Fail');
    END IF;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No record found for Roll No ' || v_roll);
END;
/
-- Procedure created successfully.

-- Step 4: Execute the procedure for each student
BEGIN
    proc_Grade(1);
    proc_Grade(2);
    proc_Grade(3);
    proc_Grade(4);
END;
/
-- PL/SQL block executed successfully.

-- Step 5: Display the categorized results
SELECT * FROM Result;