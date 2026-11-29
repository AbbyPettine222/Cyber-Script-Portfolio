-- Activity 1: Equipment Database
-- This activity uses SQL to create a database table
-- and record equipment availability and borrowing information.


-- --------------------------------------------------
-- STEP 1: CREATE THE EQUIPMENT TABLE
-- --------------------------------------------------

-- CREATE TABLE creates a new table named equipment.
-- INTEGER stores whole numbers.
-- PRIMARY KEY uniquely identifies each equipment record.
-- TEXT stores words and other text values.
-- NOT NULL requires a value to be entered.

CREATE TABLE equipment (
    equipment_id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
    borrowed_by TEXT,
    status TEXT NOT NULL
);


-- --------------------------------------------------
-- STEP 2: ADD EQUIPMENT RECORDS
-- --------------------------------------------------

-- INSERT INTO adds a new record to the equipment table.
-- The parentheses identify which columns receive data.
-- VALUES provides the information for each column.
-- SQLite automatically assigns the equipment_id.


-- Add a tablet borrowed by Daniel.
INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Tablet', 'Daniel', 'Borrowed');


-- Add a laptop borrowed by Sofia.
INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Laptop', 'Sofia', 'Borrowed');


-- Add an available camera.
-- NULL means there is no borrower assigned to the item.
INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Camera', NULL, 'Available');


-- Add an available projector.
-- The borrower is NULL because the item is not borrowed.
INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Projector', NULL, 'Available');


-- Add a laptop borrowed by Maya.
-- Each laptop receives its own unique equipment_id.
INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Laptop', 'Maya', 'Borrowed');


-- --------------------------------------------------
-- EXPECTED RESULTS
-- --------------------------------------------------

-- Total equipment records: 5
-- Borrowed equipment: 3
-- Available equipment: 2
--
-- Borrowers: Daniel, Sofia, and Maya.
-- Available items: Camera and Projector.


-- --------------------------------------------------
-- WHAT I LEARNED
-- --------------------------------------------------

-- I learned how to create a table and insert records
-- into a database using SQL.
--
-- I also learned how different data types and constraints
-- help organize information and maintain accurate records.
--
-- PRIMARY KEY allows each record to have a unique identifier,
-- even when multiple records have the same item name.
--
-- NULL represents missing or unassigned information.
--
-- These skills are useful in cybersecurity because databases
-- can store and organize information for investigations.
