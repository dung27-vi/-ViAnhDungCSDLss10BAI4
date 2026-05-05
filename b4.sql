CREATE DATABASE Bai04_SS10;
USE Bai04_SS10;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES 
('Paracetamol', 'LOT123', '2025-12-31', 100),
('Amoxicillin', 'LOT456', '2024-06-15', 50),
('Aspirin', 'LOT789', '2026-01-01', 200);

CREATE INDEX idex_composite ON Pharmacy_Inventory(Drug_Name, Expiry_Date); 

EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date = '2025-12-31';

EXPLAIN SELECT * FROM Pharmacy_Inventory WHERE Drug_Name LIKE 'Para%';

EXPLAIN SELECT * FROM Pharmacy_Inventory WHERE Drug_Name LIKE '%cetamol%';