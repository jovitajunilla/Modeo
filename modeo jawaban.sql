--JAWABAN NO 1
CREATE TABLE Staff (
    StaffID CHAR(5) NOT NULL PRIMARY KEY,
    StaffName VARCHAR(50) NOT NULL,
    StaffGender VARCHAR(10) NOT NULL,
    StaffAddress VARCHAR(255) NOT NULL,
    StaffEmail VARCHAR(50) NOT NULL,
    StaffPhone VARCHAR(50) NOT NULL,
    CONSTRAINT Staff_StaffID_CK CHECK (REGEXP_LIKE(StaffID, '^SM[0-9]{3}$')),
    CONSTRAINT Staff_StaffName_CK CHECK (LENGTH(StaffName) > 3),
    CONSTRAINT Staff_StaffGender_CK CHECK (StaffGender IN ('Male','Female')),
    CONSTRAINT Staff_StaffEmail_CK CHECK (REGEXP_LIKE(StaffEmail,'@mostaff\.com$')),
    CONSTRAINT Staff_StaffPhone_CK CHECK (REGEXP_LIKE(StaffPhone,'^08'))
);

CREATE Table Customer (
    CustomerID CHAR(5) NOT NULL PRIMARY KEY,
    CustomerName VARCHAR(50) NOT NULL,
    CustomerGender VARCHAR(10) NOT NULL,
    CustomerAddress VARCHAR(255) NOT NULL,
    CustomerEmail VARCHAR(50) NOT NULL,
    CustomerPhone VARCHAR(50) NOT NULL,
    CONSTRAINT Customer_CustomerID_CK CHECK (REGEXP_LIKE(CustomerID,'^CU[0-9]{3}$')),
    CONSTRAINT Customer_CustomerName_CK CHECK (LENGTH(CustomerName)>2),
    CONSTRAINT Customer_CustomerGender_CK CHECK (CustomerGender IN ('Male','Female')),
    CONSTRAINT Customer_CustomerEmail_CK CHECK (REGEXP_LIKE(CustomerEmail,'@gmail\.com$')),
    CONSTRAINT Customer_CustomerPhone_CK CHECK (REGEXP_LIKE(CustomerPhone,'^08'))
);


CREATE TABLE Designer(
    DesignerID CHAR(5) NOT NULL PRIMARY KEY,
    DesignerName VARCHAR(50) NOT NULL,
    DesignerGender VARCHAR(10) NOT NULL,
    DesignerAddress VARCHAR(255) NOT NULL,
    DesignerEmail VARCHAR(255) NOT NULL,
    DesignerPhone VARCHAR(50) NOT NULL,
    CONSTRAINT Designer_DesignerID_CK CHECK ( REGEXP_LIKE(DesignerID,'^DE[0-9]{3}$')),
    CONSTRAINT Designer_DesignerName_CK CHECK (LENGTH(DesignerName) > 3),
    CONSTRAINT Designer_DesignerEmail_CK CHECK (REGEXP_LIKE(DesignerEmail,'@modesign\.com$')),
    CONSTRAINT Designer_DesignerPhone_CK CHECK (REGEXP_LIKE(DesignerPhone,'^08'))
);

CREATE TABLE FashionCategories(
    FashionCategoryID CHAR(5) NOT NULL PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL,
    CategoryDescription VARCHAR(255) NOT NULL,
    CONSTRAINT FC_FashionCategoryID_CK CHECK ( REGEXP_LIKE(FashionCategoryID, '^CA[0-9]{3}$'))
);

CREATE TABLE FashionItems(
    ItemID CHAR(5) NOT NULL PRIMARY KEY,
   FashionCategoryID CHAR(5) NOT NULL,
   ItemName VARCHAR(255) NOT NULL,
   ItemDescription VARCHAR(255) NOT NULL,
   ItemPurchasePrice INT NOT NULL,
    ItemSalesPrice INT NOT NULL,
    ItemStock INT NOT NULL,
    CONSTRAINT FI_FashionCategoryID_FK FOREIGN KEY (FashionCategoryID) REFERENCES FashionCategories(FashionCategoryID),
    CONSTRAINT FI_ItemID_CK CHECK (REGEXP_LIKE(ItemID,'^FA[0-9]{3}$')),
    CONSTRAINT FI_ItemName_CK CHECK (LENGTH(ItemName)>3)
);

CREATE TABLE PurchaseTransaction(
    PurchaseTransactionID CHAR(5) NOT NULL PRIMARY KEY,
    StaffID CHAR(5) NOT NULL,
    DesignerID CHAR(5) NOT NULL,
    PurchaseDate DATE NOT NULL,
    Status VARCHAR(50) NOT NULL,
    CONSTRAINT PT_StaffID_FK FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
    CONSTRAINT PT_DesignerID_FK FOREIGN KEY (DesignerID) REFERENCES Designer(DesignerID),
    CONSTRAINT PT_PurchaseTransactionID_CK CHECK ( REGEXP_LIKE(PurchaseTransactionID,'^PU[0-9]{3}$')),
    CONSTRAINT PT_PurchaseDate_CK CHECK(TO_NUMBER(TO_CHAR (PurchaseDate,'MM')) IN ('1','3','4','6','8','11'))
);



CREATE TABLE PurchaseTransactionDetail(
    ItemID CHAR(5) NOT NULL,
    PurchaseTransactionID CHAR(5) NOT NULL,
    Quantity INT NOT NULL,
     PRIMARY KEY(ItemID, PurchaseTransactionID),
     CONSTRAINT PTD_RentID_FK FOREIGN KEY (ItemID) REFERENCES FashionItems(ItemID),
     CONSTRAINT PTD_PTDID_FK FOREIGN KEY (PurchaseTransactionID) REFERENCES PurchaseTransaction(PurchaseTransactionID)
);

CREATE TABLE SalesTransaction(
    SalesTransactionID CHAR(5) NOT NULL PRIMARY KEY,
    CustomerID CHAR(5) NOT NULL,
    StaffID CHAR(5) NOT NULL,
    SalesDate DATE NOT NULL,
    Status VARCHAR(50) NOT NULL,
    CONSTRAINT ST_CustomerID_FK FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID),
    CONSTRAINT ST_StaffID_FK FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
    CONSTRAINT ST_SalesTransactionID_CK CHECK ( REGEXP_LIKE(SalesTransactionID,'^SL[0-9]{3}$')),
    CONSTRAINT ST_Sales_CK CHECK(TO_NUMBER(TO_CHAR (SalesDate,'MM')) IN ('1','3','4','6','8','11'))
);

CREATE TABLE SalesTransactionDetail(
    SalesTransactionID CHAR(5) NOT NULL,
    ItemID CHAR(5) NOT NULL,
    Quantity NUMBER(10,0) NOT NULL,
    PRIMARY KEY (SalesTransactionID, ItemID),
    CONSTRAINT STD_SalesTransactionID_FK FOREIGN KEY (SalesTransactionID) REFERENCES SalesTransaction(SalesTransactionID),
    CONSTRAINT STD_ItemID_FK FOREIGN KEY (ItemID) REFERENCES FashionItems(ItemID)
);

----------------------------------------------------------------------------------------
--JAWABAN NO 2

INSERT ALL
    INTO FashionCategories VALUES ('CA001','Evening Wear','Pakaian sore cocok untuk di pantai bro')
    INTO FashionCategories VALUES ('CA002','Bridal Wear','Pakaian buat pengantin ya, jangan dibeli kalo ga nikah')
    INTO FashionCategories VALUES ('CA003','Sports Wear','Buat olahraga, bagus dan quality not kaleng-kaleng')
    INTO FashionCategories VALUES ('CA004','Street Wear','Buat pergi ke pasar cocok, ke mall cocok, ke stasiun juga ok')
    INTO FashionCategories VALUES ('CA005','Work Wear','Buat kerja, boleh, buat jalan-jalan juga gapapa sih')
    INTO FashionCategories VALUES ('CA006','Vintage','Biar keliatan kuno?')
    INTO FashionCategories VALUES ('CA007','Punk','Need horror wear? Punk is the solution')
    INTO FashionCategories VALUES ('CA008','Maternity Wear','Ha? Ga tau ini apa')
    INTO FashionCategories VALUES ('CA009','Winter Wear','Cocok buat foto di ig')
    INTO FashionCategories VALUES ('CA010','Lounge Wear','Apa ya ini?')
SELECT * FROM DUAL;



INSERT ALL
  INTO Designer VALUES ('DE001','Violili','Female','Bogor','violili@modesign.com','081212')
    INTO Designer VALUES ('DE002', 'Lucas White', 'Male', '123 Fashion Way', 'lucas@modesign.com', '0823456789')
    INTO Designer VALUES ('DE003', 'Mason Black', 'Male', '456 Style Blvd', 'mason@modesign.com', '0834567890')
    INTO Designer VALUES ('DE004', 'Ava Brown', 'Female', '789 Elegant Lane', 'ava@modesign.com', '0845678901')
    INTO Designer VALUES ('DE005', 'Oliver King', 'Male', '101 Trendy Rd', 'oliver@modesign.com', '0856789012')
    INTO Designer VALUES ('DE006', 'Lily Adams', 'Female', '654 Couture St', 'lily@modesign.com', '0867890123')
    INTO Designer VALUES ('DE007', 'Ethan Miller', 'Male', '258 Classy Avenue', 'ethan@modesign.com', '0878901234')
    INTO Designer VALUES ('DE008', 'Chloe Moore', 'Female', '369 Chic Blvd', 'chloe@modesign.com', '0889012345')
    INTO Designer VALUES ('DE009', 'Liam Walker', 'Male', '741 Modern Rd', 'liam@modesign.com', '0890123456')
    INTO Designer VALUES ('DE010', 'Grace Taylor', 'Female', '852 Luxe Drive', 'grace@modesign.com', '0801234567')
SELECT * FROM DUAL;

INSERT ALL
  INTO Customer VALUES ('CU001','Jovita Cangtip','Female','Jelambar','qabil@gmail.com','08123131')
    INTO Customer VALUES ('CU002', 'Sophia Williams', 'Female', '456 Pine St', 'sophia.williams@gmail.com', '0823456789')
    INTO Customer VALUES ('CU003', 'Olivia Taylor', 'Female', '789 Birch Ln', 'olivia.taylor@gmail.com', '0834567890')
    INTO Customer VALUES ('CU004', 'Ethan Davis', 'Male', '321 Willow Way', 'ethan.davis@gmail.com', '0845678901')
    INTO Customer VALUES ('CU005', 'Mia White', 'Female', '654 Cedar Blvd', 'mia.white@gmail.com', '0856789012')
    INTO Customer VALUES ('CU006', 'Noah Brown', 'Male', '987 Maple Ln', 'noah.brown@gmail.com', '0867890123')
    INTO Customer VALUES ('CU007', 'Ava Wilson', 'Female', '147 Oakwood Dr', 'ava.wilson@gmail.com', '0878901234')
    INTO Customer VALUES ('CU008', 'Lucas Moore', 'Male', '258 Chestnut St', 'lucas.moore@gmail.com', '0889012345')
    INTO Customer VALUES ('CU009', 'Liam Anderson', 'Male', '369 Redwood Ave', 'liam.anderson@gmail.com', '0890123456')
    INTO Customer VALUES ('CU010', 'Isabella Martinez', 'Female', '741 Elm St', 'isabella.martinez@gmail.com', '0801234567')
SELECT * FROM DUAL;

INSERT ALL 
    INTO Staff VALUES ('SM001', 'Qabil Imud', 'Male', 'Jaktim', 'qabil@mostaff.com', '08123131')
    INTO Staff VALUES ('SM002', 'Siti Nurjanah', 'Female', 'Jakarta Barat', 'siti@mostaff.com', '08124567')
    INTO Staff VALUES ('SM003', 'Sandy Pratama', 'Male', 'Bekasi', 'sandy@mostaff.com', '08123456')
    INTO Staff VALUES ('SM004', 'Bianca Puspitasari', 'Female', 'Tangerang', 'susi@mostaff.com', '08129876')
    INTO Staff VALUES ('SM005', 'Samuel Tarigan', 'Male', 'Depok', 'samuel@mostaff.com', '08121234')
    INTO Staff VALUES ('SM006', 'Dewi Oktaviani', 'Female', 'Jakarta Selatan', 'dewi@mostaff.com', '08127654')
    INTO Staff VALUES ('SM007', 'Sigit Widodo', 'Male', 'Surabaya', 'sigit@mostaff.com', '08123478')
    INTO Staff VALUES ('SM008', 'Maria Ginting', 'Female', 'Bandung', 'maria@mostaff.com', '08121111')
    INTO Staff VALUES ('SM009', 'Samsul Arifin', 'Male', 'Medan', 'samsul@mostaff.com', '08125432')
    INTO Staff VALUES ('SM010', 'Shinta Amelia', 'Female', 'Yogyakarta', 'shinta@mostaff.com', '08127632')
SELECT * FROM DUAL;

INSERT ALL
    INTO FashionItems VALUES ('FA001','CA001','Evening Dress','Gaun malam elegan yang cocok untuk acara di pantai',200000,350000,50)
    INTO FashionItems VALUES ('FA002','CA002','Wedding Gown','Gaun pengantin cantik dengan detail renda',500000,850000,30)
    INTO FashionItems VALUES ('FA003','CA003','Running Shoes','Sepatu lari yang nyaman dan tahan lama untuk olahraga',300000,450000,100)
    INTO FashionItems VALUES ('FA004','CA004','Street Hoodie','Hoodie nyaman untuk jalan-jalan ke pasar atau ke mall',150000,250000,120)
    INTO FashionItems VALUES ('FA005','CA005','Office Blazer','Blazer formal yang cocok untuk bekerja dan meeting',400000,600000,40)
    INTO FashionItems VALUES ('FA006','CA006','Retro T-shirt','Kaos vintage dengan desain ikonik tahun 80-an',120000,180000,75)
    INTO FashionItems VALUES ('FA007','CA007','Punk Jacket','Jaket punk dengan detail studs dan desain edgy',350000,500000,60)
    INTO FashionItems VALUES ('FA008','CA008','Maternity Dress','Gaun hamil nyaman dengan bahan lembut dan elastis',250000,400000,80)
    INTO FashionItems VALUES ('FA009','CA009','Winter Coat','Mantel tebal untuk melawan dinginnya musim salju',600000,900000,25)
    INTO FashionItems VALUES ('FA010','CA010','Lounge Set','Setelan santai yang nyaman untuk dipakai di rumah',170000,220000,95)
SELECT * FROM DUAL;


INSERT ALL 
    INTO PurchaseTransaction VALUES ('PU001','SM001','DE001',TO_DATE('20-01-2025','DD-MM-YYYY'),'Completed')
    INTO PurchaseTransaction VALUES ('PU002','SM001','DE001',TO_DATE('15-06-2024','DD-MM-YYYY'),'Completed')
    INTO PurchaseTransaction VALUES ('PU003','SM002','DE002',TO_DATE('25-01-2025','DD-MM-YYYY'),'Completed')
    INTO PurchaseTransaction VALUES ('PU004','SM003','DE003',TO_DATE('10-03-2025','DD-MM-YYYY'),'Completed')
    INTO PurchaseTransaction VALUES ('PU005','SM004','DE004',TO_DATE('20-03-2025','DD-MM-YYYY'),'Pending')
    INTO PurchaseTransaction VALUES ('PU006','SM005','DE005',TO_DATE('05-04-2025','DD-MM-YYYY'),'Completed')
    INTO PurchaseTransaction VALUES ('PU007','SM006','DE006',TO_DATE('15-04-2025','DD-MM-YYYY'),'Pending')
    INTO PurchaseTransaction VALUES ('PU008','SM007','DE007',TO_DATE('25-06-2025','DD-MM-YYYY'),'Completed')
    INTO PurchaseTransaction VALUES ('PU009','SM008','DE008',TO_DATE('30-06-2025','DD-MM-YYYY'),'Completed')
    INTO PurchaseTransaction VALUES ('PU010','SM009','DE009',TO_DATE('02-08-2025','DD-MM-YYYY'),'Pending')
    INTO PurchaseTransaction VALUES ('PU011','SM010','DE010',TO_DATE('15-08-2025','DD-MM-YYYY'),'Completed')

SELECT * FROM DUAL;


INSERT ALL
    INTO PurchaseTransactionDetail VALUES ('FA001','PU001','2')
    INTO PurchaseTransactionDetail VALUES ('FA005','PU001','2')
    INTO PurchaseTransactionDetail VALUES ('FA006','PU001','2')
    INTO PurchaseTransactionDetail VALUES ('FA001','PU002','5')
    INTO PurchaseTransactionDetail VALUES ('FA002','PU002','5')
    INTO PurchaseTransactionDetail VALUES ('FA004','PU002','5')
    INTO PurchaseTransactionDetail VALUES ('FA005','PU002','5')
    INTO PurchaseTransactionDetail VALUES ('FA001','PU003','3')
    INTO PurchaseTransactionDetail VALUES ('FA002','PU003','4')
    INTO PurchaseTransactionDetail VALUES ('FA005','PU003','2')
    INTO PurchaseTransactionDetail VALUES ('FA006','PU004','5')
    INTO PurchaseTransactionDetail VALUES ('FA007','PU004','2')
    INTO PurchaseTransactionDetail VALUES ('FA008','PU004','3')
    INTO PurchaseTransactionDetail VALUES ('FA009','PU005','4')
    INTO PurchaseTransactionDetail VALUES ('FA001','PU005','6')
    INTO PurchaseTransactionDetail VALUES ('FA003','PU006','1')
    INTO PurchaseTransactionDetail VALUES ('FA004','PU006','7')
    INTO PurchaseTransactionDetail VALUES ('FA002','PU007','3')
    INTO PurchaseTransactionDetail VALUES ('FA006','PU007','5')
    INTO PurchaseTransactionDetail VALUES ('FA009','PU008','2')
    INTO PurchaseTransactionDetail VALUES ('FA003','PU008','4')
    INTO PurchaseTransactionDetail VALUES ('FA005','PU009','1')
    INTO PurchaseTransactionDetail VALUES ('FA007','PU009','6')
    INTO PurchaseTransactionDetail VALUES ('FA008','PU010','2')
    INTO PurchaseTransactionDetail VALUES ('FA002','PU010','3')
    INTO PurchaseTransactionDetail VALUES ('FA001','PU011','5')
SELECT * FROM DUAL;

INSERT ALL 
    INTO SalesTransaction VALUES ('SL001','CU001','SM001',TO_DATE('10-01-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL002','CU001','SM001',TO_DATE('25-03-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL003','CU002','SM001',TO_DATE('12-03-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL004','CU003','SM002',TO_DATE('18-06-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL005','CU004','SM003',TO_DATE('28-06-2025','DD-MM-YYYY'),'Pending')
    INTO SalesTransaction VALUES ('SL006','CU005','SM004',TO_DATE('05-06-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL007','CU006','SM005',TO_DATE('20-08-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL008','CU007','SM006',TO_DATE('25-08-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL009','CU008','SM007',TO_DATE('15-08-2025','DD-MM-YYYY'),'Pending')
    INTO SalesTransaction VALUES ('SL010','CU009','SM008',TO_DATE('02-08-2025','DD-MM-YYYY'),'Completed')
    INTO SalesTransaction VALUES ('SL011','CU010','SM009',TO_DATE('15-08-2025','DD-MM-YYYY'),'Completed')
    select * from dual;



INSERT ALL 
    INTO SalesTransactionDetail VALUES ('SL001','FA001','5')
    INTO SalesTransactionDetail VALUES ('SL001','FA002','5')
    INTO SalesTransactionDetail VALUES ('SL001','FA003','5')
    INTO SalesTransactionDetail VALUES ('SL001','FA009','2')
    INTO SalesTransactionDetail VALUES ('SL001','FA005','3')
    INTO SalesTransactionDetail VALUES ('SL002','FA001','4')
    INTO SalesTransactionDetail VALUES ('SL002','FA007','6')
    INTO SalesTransactionDetail VALUES ('SL002','FA008','1')
    INTO SalesTransactionDetail VALUES ('SL002','FA002','1')
    INTO SalesTransactionDetail VALUES ('SL002','FA003','4')
    INTO SalesTransactionDetail VALUES ('SL003','FA001','2')
    INTO SalesTransactionDetail VALUES ('SL003','FA005','3')
    INTO SalesTransactionDetail VALUES ('SL003','FA008','1')
    INTO SalesTransactionDetail VALUES ('SL004','FA002','5')
    INTO SalesTransactionDetail VALUES ('SL004','FA003','3')
    INTO SalesTransactionDetail VALUES ('SL004','FA005','4')
    INTO SalesTransactionDetail VALUES ('SL005','FA007','2')
    INTO SalesTransactionDetail VALUES ('SL005','FA006','3')
    INTO SalesTransactionDetail VALUES ('SL006','FA003','4')
    INTO SalesTransactionDetail VALUES ('SL006','FA001','5')
    INTO SalesTransactionDetail VALUES ('SL007','FA004','6')
    INTO SalesTransactionDetail VALUES ('SL007','FA009','2')
    INTO SalesTransactionDetail VALUES ('SL008','FA008','1')
    INTO SalesTransactionDetail VALUES ('SL008','FA006','3')
    INTO SalesTransactionDetail VALUES ('SL009','FA007','2')
    INTO SalesTransactionDetail VALUES ('SL009','FA010','4')
    INTO SalesTransactionDetail VALUES ('SL010','FA001','4')
    INTO SalesTransactionDetail VALUES ('SL010','FA005','3')
    INTO SalesTransactionDetail VALUES ('SL011','FA002','1')
    INTO SalesTransactionDetail VALUES ('SL011','FA003','2')
    INTO SalesTransactionDetail VALUES ('SL011','FA004','2')
SELECT * FROM DUAL;

----------------------------------------------------------------------------------------
--JAWABAN NO 3
SELECT c.CustomerName, s.StaffName, SUM(std.Quantity) AS TotalTransaction
FROM SalesTransaction st
JOIN Customer c ON st.CustomerID = c.CustomerID
JOIN Staff s ON st.StaffID = s.StaffID
JOIN SalesTransactionDetail std ON st.SalesTransactionID = std.SalesTransactionID
WHERE EXTRACT(MONTH FROM st.SalesDate) = 04
  AND s.StaffName LIKE 'S%'
GROUP BY c.CustomerName, s.StaffName;

----------------------------------------------------------------------------------------
--JAWABAN NO 4
SELECT fc.CategoryName, '$' || (fi.ItemPurchasePrice * std.Quantity) AS TotalPrice
FROM FashionCategories fc
JOIN FashionItems fi ON fc.FashionCategoryID = fi.FashionCategoryID
JOIN SalesTransactionDetail std ON fi.ItemID = std.ItemID
WHERE fc.CategoryName LIKE '%e%'
GROUP BY fc.CategoryName, fi.ItemPurchasePrice, std.Quantity
HAVING (fi.ItemPurchasePrice * std.Quantity) > 2800;

----------------------------------------------------------------------------------------
--JAWABAN NO 5
SELECT TO_CHAR(pt.PurchaseDate, 'DD Mon YYYY') AS PurchaseDate, 
       d.DesignerName, 
       COUNT(pdt.ItemID) AS TotalFashionItems, 
       SUM(pdt.Quantity) AS TotalQuantity
FROM PurchaseTransaction pt
JOIN Designer d ON pt.DesignerID = d.DesignerID
JOIN PurchaseTransactionDetail pdt ON pt.PurchaseTransactionID = pdt.PurchaseTransactionID
WHERE EXTRACT(MONTH FROM pt.PurchaseDate) = 8
  AND LENGTH(d.DesignerName) > 4
GROUP BY TO_CHAR(pt.PurchaseDate, 'DD Mon YYYY'), d.DesignerName;

----------------------------------------------------------------------------------------
--JAWABAN NO 6
SELECT s.StaffName, fi.ItemName, COUNT(std.ItemID) AS TotalFashionItems, 
       '$' || (fi.ItemSalesPrice * std.Quantity) AS TotalPrice
FROM SalesTransaction st
JOIN Staff s ON st.StaffID = s.StaffID
JOIN SalesTransactionDetail std ON st.SalesTransactionID = std.SalesTransactionID
JOIN FashionItems fi ON std.ItemID = fi.ItemID
WHERE s.StaffGender = 'Male'
GROUP BY s.StaffName, fi.ItemName, fi.ItemSalesPrice, std.Quantity
HAVING COUNT(std.ItemID) < 2
ORDER BY (fi.ItemSalesPrice * std.Quantity) DESC;

----------------------------------------------------------------------------------------
--JAWABAN NO 7
SELECT d.DesignerName, d.DesignerAddress, d.DesignerEmail, fi.ItemName
FROM Designer d 
JOIN PurchaseTransaction pt ON d.DesignerID = pt.DesignerID
JOIN PurchaseTransactionDetail ptd ON pt.PurchaseTransactionID = ptd.PurchaseTransactionID
JOIN FashionItems fi ON ptd.ItemID = fi.ItemID, 
    (SELECT MIN(ItemSalesPrice) AS MinPrice 
    FROM FashionItems) x
WHERE fi.ItemSalesPrice = x.MinPrice
  AND d.DesignerAddress LIKE 'D%'
ORDER BY d.DesignerName ASC;

----------------------------------------------------------------------------------------
--JAWABAN NO 8
SELECT c.CustomerName, c.CustomerEmail, c.CustomerPhone, fi.ItemName, 
       '$' || fi.ItemSalesPrice AS ItemPrice
FROM Customer c 
JOIN SalesTransaction st ON c.CustomerID = st.CustomerID
JOIN SalesTransactionDetail std ON st.SalesTransactionID = std.SalesTransactionID
JOIN FashionItems fi ON std.ItemID = fi.ItemID, 
     (SELECT MIN(ItemSalesPrice) AS MinPrice 
     FROM FashionItems) x
WHERE fi.ItemSalesPrice = x.MinPrice
  AND c.CustomerName LIKE '%o%'
ORDER BY c.CustomerName ASC;


----------------------------------------------------------------------------------------
--JAWABAN NO 9
SELECT s.StaffName, 
       TO_CHAR(st.SalesDate, 'DD Mon YYYY') AS SalesDate, 
       fi.ItemName, 
       ('$' || TO_CHAR(fi.ItemSalesPrice * std.Quantity)) AS TotalPrice
FROM SalesTransaction st 
JOIN Staff s ON st.StaffID = s.StaffID
JOIN SalesTransactionDetail std ON st.SalesTransactionID = std.SalesTransactionID
JOIN FashionItems fi ON std.ItemID = fi.ItemID, 
     (SELECT AVG(LENGTH(StaffName)) AS AvgLength 
     FROM Staff) x
WHERE LENGTH(s.StaffName) > x.AvgLength
  AND MOD(TO_NUMBER(TO_CHAR(st.SalesDate, 'DD')), 2) = 1;

----------------------------------------------------------------------------------------
--JAWABAN NO 10
SELECT UPPER(d.DesignerName) AS DesignerName, 
       pt.PurchaseTransactionID, 
       '$' || (fi.ItemPurchasePrice * ptd.Quantity) AS TotalPrice
FROM PurchaseTransaction pt 
JOIN Designer d ON pt.DesignerID = d.DesignerID
JOIN PurchaseTransactionDetail ptd ON pt.PurchaseTransactionID = ptd.PurchaseTransactionID
JOIN FashionItems fi ON ptd.ItemID = fi.ItemID, 
     (SELECT AVG(ItemPurchasePrice) AS AvgPrice 
     FROM FashionItems) x
WHERE (fi.ItemPurchasePrice * ptd.Quantity) > x.AvgPrice
  AND d.DesignerName LIKE '%a%'
ORDER BY DesignerName DESC;



