
CREATE TABLE equipment (
    equipment_id INTEGER PRIMARY KEY,
    item_name TEXT NOT NULL,
    borrowed_by TEXT,
    status TEXT NOT NULL
);

INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Tablet', 'Daniel', 'Borrowed');

INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Laptop', 'Sofia', 'Borrowed');

INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Camera', NULL, 'Available');

INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Projector', NULL, 'Available');

INSERT INTO equipment (item_name, borrowed_by, status)
VALUES ('Laptop', 'Maya', 'Borrowed');



