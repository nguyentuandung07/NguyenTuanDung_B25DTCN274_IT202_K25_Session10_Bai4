CREATE DATABASE SS4;

USE SS4;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255) NOT NULL,
    Batch_Number VARCHAR(50) NOT NULL,
    Expiry_Date DATE NOT NULL,
    Quantity INT NOT NULL,
    Created_Date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO
    Pharmacy_Inventory (
        Drug_Name,
        Batch_Number,
        Expiry_Date,
        Quantity
    )
SELECT
    CONCAT('Drug_', FLOOR(RAND() * 5000)) as Drug_Name,
    CONCAT(
        'BATCH_',
        LPAD(
            FLOOR(RAND() * 100000),
            5,
            '0'
        )
    ) as Batch_Number,
    DATE_ADD(
        CURDATE(),
        INTERVAL FLOOR(RAND() * 365) DAY
    ) as Expiry_Date,
    FLOOR(RAND() * 1000) + 1 as Quantity
FROM (
        SELECT 1
        UNION
        SELECT 2
        UNION
        SELECT 3
        UNION
        SELECT 4
        UNION
        SELECT 5
    ) t1, (
        SELECT 1
        UNION
        SELECT 2
        UNION
        SELECT 3
    ) t2
LIMIT 2000000;

CREATE INDEX idx_drug_name ON Pharmacy_Inventory (Drug_Name);

CREATE INDEX idx_expiry_date ON Pharmacy_Inventory (Expiry_Date);

DROP INDEX idx_drug_name ON Pharmacy_Inventory;

DROP INDEX idx_expiry_date ON Pharmacy_Inventory;

CREATE INDEX idx_composite_drug_expiry ON Pharmacy_Inventory (Drug_Name, Expiry_Date);

ALTER TABLE Pharmacy_Inventory ADD FULLTEXT ft_drug_name (Drug_Name);

CREATE INDEX idx_drug_prefix ON Pharmacy_Inventory (Drug_Name (10), Expiry_Date);

SELECT *
FROM Pharmacy_Inventory
WHERE
    Drug_Name = 'Drug_500'
    AND Expiry_Date < CURDATE()
LIMIT 10;

SELECT *
FROM Pharmacy_Inventory
WHERE
    MATCH(Drug_Name) AGAINST ('Drug' IN BOOLEAN MODE)
    AND Expiry_Date < CURDATE()
LIMIT 10;

SELECT *
FROM Pharmacy_Inventory
WHERE
    Drug_Name LIKE 'Drug_%'
    AND Expiry_Date BETWEEN CURDATE() AND DATE_ADD(CURDATE(), INTERVAL 30 DAY)
LIMIT 10;