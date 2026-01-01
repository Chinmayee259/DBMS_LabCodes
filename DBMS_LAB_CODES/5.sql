-- PROBLEM STATEMENT 5 -  Stored Procedure - Fine calculation
-- 1️⃣ Create Tables
-- ==========================================
CREATE TABLE Borrower( 
    Roll_no NUMBER(3),
    Name VARCHAR2(20),
    DateofIssue DATE,
    NameofBook VARCHAR2(20),
    Status CHAR(1)
);

CREATE TABLE Fine(
    Roll_no NUMBER(3),
    date_of_return DATE,
    Amt NUMBER(10)
);

-- ==========================================
-- 2️⃣ Insert Sample Records
-- ==========================================
INSERT INTO Borrower VALUES (1, 'Atul', TO_DATE('2024-09-15', 'YYYY-MM-DD'), 'DBMS', 'I');
INSERT INTO Borrower VALUES (2, 'Riya', TO_DATE('2024-10-01', 'YYYY-MM-DD'), 'DSA', 'I');
INSERT INTO Borrower VALUES (3, 'Neha', TO_DATE('2024-10-25', 'YYYY-MM-DD'), 'OOP', 'I');
COMMIT;

-- ==========================================
-- 3️⃣ Create Procedure
-- ==========================================
CREATE OR REPLACE PROCEDURE proc_calculate_fine (
    p_roll IN NUMBER,
    p_book IN VARCHAR2
)
AS
    v_issue_date DATE;
    v_days NUMBER(3);
    v_fine NUMBER := 0;
    no_record EXCEPTION;
BEGIN
    -- Get the date of issue for the given student and book
    SELECT DateofIssue
    INTO v_issue_date
    FROM Borrower
    WHERE Roll_no = p_roll AND NameofBook = p_book AND Status = 'I';

    -- Calculate number of days between issue date and today
    v_days := TRUNC(SYSDATE - v_issue_date);

    -- Calculate fine amount
    IF v_days > 15 AND v_days <= 30 THEN
        v_fine := (v_days - 15) * 5;
    ELSIF v_days > 30 THEN
        v_fine := (v_days - 30) * 50 + (15 * 5);
    ELSE
        v_fine := 0;
    END IF;

    -- Update borrower status to Returned
    UPDATE Borrower
    SET Status = 'R'
    WHERE Roll_no = p_roll AND NameofBook = p_book;

    -- Insert fine record if applicable
    IF v_fine > 0 THEN
        INSERT INTO Fine VALUES (p_roll, SYSDATE, v_fine);
        DBMS_OUTPUT.PUT_LINE('Fine of Rs. ' || v_fine || ' recorded.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('No fine for this student.');
    END IF;

EXCEPTION                                                                                                                                                                                                           WHEN NO_DATA_FOUND THEN
        RAISE no_record;
    WHEN no_record THEN
        DBMS_OUTPUT.PUT_LINE('No record found for Roll_no ' || p_roll || ' and book ' || p_book);
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
SET SERVEROUTPUT ON;

DECLARE
    p_roll Borrower.Roll_no%TYPE;
    p_book Borrower.NameofBook%TYPE;
BEGIN
    p_roll := &Roll_no;   -- Example: 1
    p_book := '&Book';    -- Example: DBMS
    proc_calculate_fine(p_roll, p_book);
END;
/
SELECT * FROM Borrower;
SELECT * FROM Fine;