CREATE TABLE PRODUCTS (
    ProductID VARCHAR(10) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Size VARCHAR(5),
    Price DECIMAL(10,2) NOT NULL
);

INSERT INTO PRODUCTS (ProductID, ProductName, Size, Price) VALUES
('P01', 'Áo sơ mi trắng', 'L', 250000),
('P02', 'Quần Jean xanh', 'M', 450000),
('P03', 'Áo thun Basic', 'XL', 150000),
('P04', 'Áo hoodie', NULL, -200000),     -- lỗi
('P05', 'Áo khoác da', 'L', 800000),
('P06', 'Váy hoa', NULL, 300000),        -- lỗi (size null)
('P07', 'Áo len', 'M', -100000),         -- lỗi (giá âm)
('P08', 'Quần short', 'S', 200000),
('P09', 'Áo tanktop', NULL, 120000),     -- lỗi (size null)
('P10', 'Áo blazer', 'XL', 600000);

UPDATE PRODUCTS
SET Price = 400000
WHERE ProductID = 'P02';

UPDATE PRODUCTS
SET Price = Price * 1.1;

DELETE FROM PRODUCTS
WHERE ProductID = 'P03';

DELETE FROM PRODUCTS
WHERE Size IS NULL
   OR Price < 0;
   
   SELECT * FROM PRODUCTS;
   SELECT ProductName, Size
FROM PRODUCTS;

SELECT *
FROM PRODUCTS
WHERE Price > 300000;