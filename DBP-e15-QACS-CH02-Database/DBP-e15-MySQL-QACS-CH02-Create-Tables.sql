/****************************************************************************/
/*																			*/
/*	Kroenke, Auer, Vandenberg, and Yoder									*/
/*	Database Processing (15th Edition) Chapter 2							*/
/*																			*/
/*	QACS Database: create table statements									*/
/*																			*/
/*	These are the MySQL 5.7	SQL code solutions 								*/
/*	   for the Chapter 2 QACS Database	                                    */
/****************************************************************************/
/*												                            */
/*	NOTE:  These SQL Statements use the following surrogate keys:	        */
/*																	        */
/*		CUSTOMER.CustomerID:	Start at 1, Increment by 1		            */
/*		ITEM.ItemID:			Start at 1, Increment by 1 		            */
/*		SALE.SaleID:			Start at 1, Increment by 1 		            */
/*															                */
/****************************************************************************/

CREATE DATABASE qacs_ch02;

use qacs_ch02;

CREATE  TABLE CUSTOMER(
	CustomerID			        Int			     NOT NULL auto_increment,
	LastName			        Char(25)	     NOT NULL,
	FirstName			        Char(25)	     NOT NULL,
	EmailAddress			    VarChar(100) 	 NULL,
	EncryptedPassword			VarChar(50)		 NULL,
	Address				        Char(35)	     NULL,
	City				        Char(35)	     NULL,
	State				        Char(2)		     NULL,
	ZIP					        Char(10)	     NULL,
	Phone				        Char(12)	     NOT NULL,
	ReferredBy					Int			 	 NULL,	
	CONSTRAINT 			        CUSTOMER_PK 	 PRIMARY KEY(CustomerID),
	CONSTRAINT 	CUSTOMER_FK_Refer	FOREIGN KEY (ReferredBy) 
						REFERENCES CUSTOMER (CustomerID)
  );
  

/*****   ITEM Table As Used in Chapter02   ************************************/

CREATE  TABLE ITEM(
	ItemID				        Int		        NOT NULL auto_increment,
	ItemDescription		        VarChar(255)    NOT NULL,
	CompanyName					Char(100)		NOT NULL,
	PurchaseDate		        Date    	    NOT NULL,
	ItemCost			        Numeric(9,2)    NOT NULL,
	ItemPrice			        Numeric(9,2)    NOT NULL,
	CONSTRAINT 			    ITEM_PK			    PRIMARY KEY (ItemID)
	  );
  
   

CREATE  TABLE SALE(
	SaleID				        Int				NOT NULL auto_increment,
	CustomerID			        Int	 			NOT NULL,
	SaleDate			        Date		    NOT NULL,
	SubTotal			        Numeric(15,2)   NULL,
	Tax					        Numeric(15,2)   NULL,
	Total				        Numeric(15,2)   NULL,
  CONSTRAINT 			    SALE_PK 		         PRIMARY KEY (SaleID),
	CONSTRAINT 			    SALE_CUSTOMER_FK     FOREIGN KEY (CustomerID)
								          REFERENCES CUSTOMER(CustomerID)
	  );


/*****   SALE_ITEM Table As Used in Chapter02  *******************************/

CREATE  TABLE SALE_ITEM(
	SaleID				        Int		       NOT NULL,
	SaleItemID			        Int		       NOT NULL,
	ItemID				        Int		       NOT NULL,
	ItemPrice			        Numeric(9,2)   NOT NULL,
  CONSTRAINT 			    SALE_ITEM_PK 	   PRIMARY KEY (SaleID, SaleItemID),
	CONSTRAINT 			    SALE_ITEM_SALE_FK FOREIGN KEY (SaleID)
								          REFERENCES SALE(SaleID)
										          ON DELETE CASCADE,
	CONSTRAINT 			    SALE_ITEM_ITEM_FK FOREIGN KEY (ItemID)
								          REFERENCES ITEM(ItemID)
  );

/******************************************************************************/





/************************************************************/
/*															*/
/*	Kroenke, Auer, Vandenberg, and Yoder					*/
/*	Database Processing (15th Edition) Chapter 2			*/
/*															*/
/*	QACS Database: INSERT statements						*/
/*															*/
/*	These are the MySQL 5.7 SQL code solutions				*/
/*	   for the Chapter 2 QACS Database	                    */
/************************************************************/

/*****   CUSTOMER DATA   ******************************************************/

INSERT INTO CUSTOMER VALUES(null,
	'Shire', 'Robert', 'Robert.Shire@somewhere.com', '56gHjj8w',
	'6225 Evanston Ave N', 'Seattle', 'WA', '98103', '206-524-2433', NULL);
INSERT INTO CUSTOMER VALUES(null,
	'Goodyear', 'Katherine', 'Katherine.Goodyear@somewhere.com', 'fkJU0K24',
	'7335 11th Ave NE', 'Seattle', 'WA', '98105', '206-524-3544', 1);
INSERT INTO CUSTOMER VALUES(null,
	'Bancroft', 'Chris', 'Chris.Bancroft@somewhere.com', '98bpT4vw',
	'12605 NE 6th Street', 'Bellevue', 'WA', '98005', '425-635-9788', NULL);
INSERT INTO CUSTOMER VALUES(null,
	'Griffith', 'John', 'John.Griffith@somewhere.com', 'mnBh88t4',
	'335 Aloha Street', 'Seattle', 'WA', '98109', '206-524-4655', 1);
INSERT INTO CUSTOMER VALUES(null,
	'Tierney', 'Doris', 'Doris.Tierney@somewhere.com', 'as87PP3z',
	'14510 NE 4th Street', 'Bellevue', 'WA', '98005', '425-635-8677', 2);
INSERT INTO CUSTOMER VALUES(null,
	'Anderson', 'Donna', 'Donna.Anderson@elsewhere.com', '34Gf7e0t',
	'1410 Hillcrest Parkway', 'Mt. Vernon', 'WA', '98273', '360-538-7566', 3);
INSERT INTO CUSTOMER VALUES(null,
	'Svane', 'Jack', 'Jack.Svane@somewhere.com', 'wpv7FF9q',
	'3211 42nd Street', 'Seattle', 'WA', '98115', '206-524-5766', 1);
INSERT INTO CUSTOMER VALUES(null,
	'Walsh', 'Denesha', 'Denesha.Walsh@somewhere.com', 'D7gb7T84',
	'6712 24th Avenue NE', 'Redmond', 'WA', '98053', '425-635-7566', 5);
INSERT INTO CUSTOMER VALUES(null,
	'Enquist', 'Craig', 'Craig.Enquist@elsewhere.com', 'gg7ER53t',
	'534 15th Street', 'Bellingham', 'WA', '98225', '360-538-6455', 6);
INSERT INTO CUSTOMER VALUES(null,
	'Anderson', 'Rose', 'Rose.Anderson@elsewhere.com', 'vx67gH8W',
	'6823 17th Ave NE', 'Seattle', 'WA', '98105', '206-524-6877', 3);
  


/*****   ITEM DATA   **********************************************************/

/*****   ITEM Table As Used in Chapter02  ************************************/


INSERT INTO ITEM VALUES(null,
	'Antique Desk', 'European Specialties', '2017-11-07', 1800.00, 3000.00);
INSERT INTO ITEM VALUES(null,
	'Antique Desk Chair', 'Andrew Lee', '2017-11-10', 300.00, 500.00);
INSERT INTO ITEM VALUES(null,
	'Dining Table Linens', 'Linens and Things', '2017-11-14', 600.00, 1000.00);
INSERT INTO ITEM VALUES(null,
	'Candles', 'Linens and Things', '2017-11-14', 30.00, 50.00);
INSERT INTO ITEM VALUES(null,
	'Candles', 'Linens and Things', '2017-11-14', 27.00, 45.00);
INSERT INTO ITEM VALUES(null,
	'Desk Lamp', 'Lamps and Lighting', '2017-11-14', 150.00, 250.00);
INSERT INTO ITEM VALUES(null,
	'Dining Table Linens', 'Linens and Things', '2017-11-14', 450.00, 750.00);
INSERT INTO ITEM VALUES(null,
	'Book Shelf', 'Denise Harrison', '2017-11-21', 150.00, 250.00);
INSERT INTO ITEM VALUES(null,
	'Antique Chair', 'New York Brokerage', '2017-11-21', 750.00, 1250.00);
INSERT INTO ITEM VALUES(null,
	'Antique Chair', 'New York Brokerage', '2017-11-21', 1050.00, 1750.00);
INSERT INTO ITEM VALUES(null,
	'Antique Candle Holders', 'European Specialties', '2017-11-28', 210.00, 350.00);
INSERT INTO ITEM VALUES(null,
	'Antique Desk', 'European Specialties', '2018-01-05', 1920.00, 3200.00);
INSERT INTO ITEM VALUES(null,
	'Antique Desk', 'European Specialties', '2018-01-05', 2100.00, 3500.00);
INSERT INTO ITEM VALUES(null,
	'Antique Desk Chair', 'Specialty Antiques', '2018-01-06', 285.00, 475.00);
INSERT INTO ITEM VALUES(null,
	'Antique Desk Chair', 'Specialty Antiques', '2018-01-06', 339.00, 565.00);
INSERT INTO ITEM VALUES(null,
	'Desk Lamp', 'General Antiques', '2018-01-06', 150.00, 250.00);
INSERT INTO ITEM VALUES(null,
	'Desk Lamp', 'General Antiques', '2018-01-06', 150.00, 250.00);
INSERT INTO ITEM VALUES(null,
	'Desk Lamp', 'Lamps and Lighting', '2018-01-06', 144.00, 240.00);
INSERT INTO ITEM VALUES(null,
	'Antique Dining Table', 'Denesha Walsh', '2018-01-10', 3000.00, 5000.00);
INSERT INTO ITEM VALUES(null,
	'Antique Sideboard', 'Chris Bancroft', '2018-01-11', 2700.00, 4500.00);
INSERT INTO ITEM VALUES(null,
	'Dining Table Chairs', 'Specialty Antiques', '2018-01-11', 5100.00, 8500.00);
INSERT INTO ITEM VALUES(null,
	'Dining Table Linens', 'Linens and Things', '2018-01-12', 450.00, 750.00);
INSERT INTO ITEM VALUES(null,
	'Dining Table Linens', 'Linens and Things', '2018-01-12', 480.00, 800.00);
INSERT INTO ITEM VALUES(null,
	'Candles', 'Linens and Things', '2018-01-17', 30.00, 50.00);
INSERT INTO ITEM VALUES(null,
	'Candles', 'Linens and Things', '2018-01-17', 36.00, 60.00);



/*****   SALE DATA   **********************************************************/

INSERT INTO SALE VALUES(null,
  1, '2017-12-14', 3500.00, 290.50, 3790.50);
 INSERT INTO SALE VALUES(null,
  2, '2017-12-15', 1000.00, 83.00, 1083.00);
INSERT INTO SALE VALUES(null,
  3, '2017-12-15', 50.00, 4.15, 54.15);
INSERT INTO SALE VALUES(null,
  4, '2017-12-23', 45.00, 3.74, 48.74);
INSERT INTO SALE VALUES(null,
  1, '2018-01-05', 250.00, 20.75, 270.75);
INSERT INTO SALE VALUES(null,
  5, '2018-01-10', 750.00, 62.25, 812.25);
INSERT INTO SALE VALUES(null,
  6, '2018-01-12', 250.00, 20.75, 270.75);
INSERT INTO SALE VALUES(null,
  2, '2018-01-15', 3000.00, 249.00, 3249.00);
INSERT INTO SALE VALUES(null,
  5, '2018-01-25', 350.00, 29.05, 379.05);
INSERT INTO SALE VALUES(null,
  7, '2018-02-04', 14250.00, 1182.75, 15432.75);
INSERT INTO SALE VALUES(null,
  8, '2018-02-04', 250.00, 20.75, 270.75);
INSERT INTO SALE VALUES(null,
  5, '2018-02-07', 50.00, 4.15, 54.15);
INSERT INTO SALE VALUES(null,
  9, '2018-02-07', 4500.00, 373.50, 4873.50);
INSERT INTO SALE VALUES(null,
  10, '2018-02-11', 3675.00, 305.03, 3980.03);
INSERT INTO SALE VALUES(null,
  2, '2018-02-11', 800.00, 66.40, 866.40);
  

/*****   SALE_ITEM DATA   *****************************************************/

/*****   SALE_ITEM Table As Used in Chapter02  *******************************/

INSERT INTO SALE_ITEM VALUES(1, 1, 1, 3000.00);
INSERT INTO SALE_ITEM VALUES(1, 2, 2, 500.00);
INSERT INTO SALE_ITEM VALUES(2,1,3, 1000.00);
INSERT INTO SALE_ITEM VALUES(3,1,4, 50.00);
INSERT INTO SALE_ITEM VALUES(4,1,5, 45.00);
INSERT INTO SALE_ITEM VALUES(5,1,6, 250.00);
INSERT INTO SALE_ITEM VALUES(6,1,7, 750.00);
INSERT INTO SALE_ITEM VALUES(7,1,8, 250.00);
INSERT INTO SALE_ITEM VALUES(8,1,9, 1250.00);
INSERT INTO SALE_ITEM VALUES(8,2,10, 1750.00);
INSERT INTO SALE_ITEM VALUES(9,1,11, 350.00);
INSERT INTO SALE_ITEM VALUES(10,1,19, 5000.00);
INSERT INTO SALE_ITEM VALUES(10, 2, 21, 8500.00);
INSERT INTO SALE_ITEM VALUES(10, 3, 22, 750.00);
INSERT INTO SALE_ITEM VALUES(11, 1, 17, 250.00);
INSERT INTO SALE_ITEM VALUES(12, 1, 24, 50.00);
INSERT INTO SALE_ITEM VALUES(13, 1, 20, 4500.00);
INSERT INTO SALE_ITEM VALUES(14, 1, 12, 3200.00);
INSERT INTO SALE_ITEM VALUES(14, 2, 14, 475.00);
INSERT INTO SALE_ITEM VALUES(15, 1, 23, 800.00);


/********************************************************************************/


-- A
SELECT * FROM CUSTOMER;
SELECT * FROM ITEM;
SELECT * FROM SALE;
-- SELECT * FROM SALE_ITEM;

-- B
SELECT LastName, FirstName, Phone
FROM CUSTOMER;

-- C 
SELECT LastName, FirstName, Phone
FROM CUSTOMER
Where FirstName = 'John';

-- D
SELECT LastName, FirstName, Phone, SaleDate, Total
total_sales_over_100
FROM CUSTOMER, SALE
WHERE TOTAL > 100.00;

-- E NOT WORKING
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE FirstName  LIKE "%D";

-- F, Not correct, LASTNAME INCLUDES NE
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE LastName LIKE "%ne%";

-- G 
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE SUBSTRING(Phone, 8, 2) = "56";

-- H MAX AND MIN SALE
SELECT 
	MIN(Total) AS min_sale,
	MAX(Total) AS max_value
FROM SALE;

-- I
SELECT 
	AVG(Total) as avg_sale
FROM SALE; 

-- J
SELECT COUNT(*) FROM CUSTOMER;

-- K
SELECT LastName, FirstName
FROM CUSTOMER
GROUP BY LastName, FirstName;

-- L

SELECT LastName, FirstName, COUNT(*) AS
total_custoomer
FROM CUSTOMER
GROUP BY LastName, FirstName;

-- M
SELECT LastName, FirstName, Phone
FROM CUSTOMER
WHERE CustomerID IN(
	SELECT CustomerID
    FROM SALE
	WHERE Total > 100.00 
)
ORDER BY LastName ASC, FirstName DESC;


-- N JOIN NOT JOIN ON
SELECT C.LastName, C.FirstName,C.Phone
FROM CUSTOMER C, SALE S
WHERE C.CustomerID = S.CustomerID
	AND S.Total > 100.00 
ORDER BY LastName ASC, FirstName DESC;


-- O JOIN ON
SELECT C.LastName, C.FirstName,C.Phone
FROM CUSTOMER C
JOIN SALE S
ON C.CustomerID = S.CustomerID
WHERE S.Total > 100.00 
ORDER BY LastName ASC, FirstName DESC;

-- P working
SELECT LastName, FirstName, Phone
    FROM CUSTOMER
    WHERE CustomerID IN(
	SELECT CustomerID
    FROM ITEM
	WHERE ItemDescription = "Desk Lamp" 
)
ORDER BY LastName ASC, FirstName DESC;

-- Q NOT WORKING
-- 	SELECT C.LastName, C.FirstName, C.Phone
--     FROM CUSTOMER C, ITEM I
--     WHERE C.CustomerID = I.ITEM
-- 	AND ItemDescription = "Desk Lamp" 
-- 	ORDER BY LastName ASC, FirstName DESC;
SELECT DISTINCT C.LastName, C.FirstName, C.Phone
FROM CUSTOMER C, SALE S, SALE_ITEM SI, ITEM I
WHERE C.CustomerID = S.CustomerID
  AND S.SaleID = SI.SaleID
  AND SI.ItemID = I.ItemID
  AND I.ItemDescription = 'Desk Lamp'
ORDER BY C.LastName ASC, C.FirstName DESC;

-- S NOT WORKING
-- 	SELECT C.LastName, C.FirstName, C.Phone
--     FROM CUSTOMER C
--     JOIN ITEM I
--     ON C.CustomerID = I.CustomerID
-- 	WHERE ItemDescription = "Desk Lamp" 
-- 	ORDER BY LastName ASC, FirstName DESC;
SELECT DISTINCT C.LastName, C.FirstName, C.Phone
FROM CUSTOMER C
JOIN SALE S ON C.CustomerID = S.CustomerID
JOIN SALE_ITEM SI ON S.SaleID = SI.SaleID
WHERE SI.ItemID IN (SELECT ItemID FROM ITEM WHERE ItemDescription = 'Desk Lamp')
ORDER BY C.LastName ASC, C.FirstName DESC;

-- T
SELECT DISTINCT C.LastName, C.FirstName, C.Phone
FROM CUSTOMER C
JOIN SALE S ON C.CustomerID = S.CustomerID
JOIN (SELECT SaleID, ItemID FROM SALE_ITEM) AS SI ON S.SaleID = SI.SaleID
JOIN ITEM I ON SI.ItemID = I.ItemID
WHERE I.ItemDescription = 'Desk Lamp'
ORDER BY C.LastName ASC, C.FirstName DESC;


-- U
SELECT I.ItemDescription, C.LastName, C.FirstName, C.Phone
FROM CUSTOMER C
LEFT JOIN SALE S ON C.CustomerID = S.CustomerID
LEFT JOIN SALE_ITEM SI ON S.SaleID = SI.SaleID
LEFT JOIN ITEM I ON SI.ItemID = I.ItemID
ORDER BY I.ItemDescription ASC, C.LastName ASC, C.FirstName DESC;

-- V
-- SELECT CustomerLastName, CustomerFirstName, ReferredByLastName, ReferredByFirstName
-- FROM CUSTOMERS
-- WHERE ReferredBy;

SELECT 
    C.LastName AS CustomerLastName, 
    C.FirstName AS CustomerFirstName, 
    R.LastName AS ReferredByLastName, 
    R.FirstName AS ReferredByFirstName
FROM CUSTOMER C
LEFT JOIN CUSTOMER R ON C.ReferredBy = R.CustomerID
ORDER BY C.LastName, C.FirstName;