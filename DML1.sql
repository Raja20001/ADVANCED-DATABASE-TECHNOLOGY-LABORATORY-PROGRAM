-- Step 1: Create table
CREATE TABLE bank_account (
    acc_no NUMBER PRIMARY KEY,
    holder_name VARCHAR2(50),
    balance NUMBER
);

-- Step 2: Insert values
INSERT INTO bank_account VALUES (101, 'Ravi', 5000);
INSERT INTO bank_account VALUES (102, 'Meena', 7000);
INSERT INTO bank_account VALUES (103, 'Kumar', 6000);

-- Save permanently
COMMIT;

-- Step 3: Start transaction using SAVEPOINT
SAVEPOINT sp1;

UPDATE bank_account SET balance = balance + 1000 WHERE acc_no = 101;
SAVEPOINT sp2;

UPDATE bank_account SET balance = balance - 2000 WHERE acc_no = 102;
SAVEPOINT sp3;

-- Rollback partially
ROLLBACK TO sp2;

-- Check values
SELECT * FROM bank_account;

-- Final commit
COMMIT;
