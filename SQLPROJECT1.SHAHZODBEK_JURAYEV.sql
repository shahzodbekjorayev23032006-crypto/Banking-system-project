create database SQLProject
use SQLProject


CREATE TABLE Customers (
CustomerID INT PRIMARY KEY,FullName VARCHAR(150) NOT NULL,DOB DATE NOT NULL,Email VARCHAR(150) UNIQUE,PhoneNumber VARCHAR(20) NOT NULL,Address VARCHAR(255),
NationalID VARCHAR(20) UNIQUE,TaxID VARCHAR(20),EmploymentStatus VARCHAR(50),AnnualIncome DECIMAL(18,2),CreatedAt DATETIME DEFAULT GETDATE(),UpdatedAt DATETIME)




CREATE TABLE Accounts (
AccountID INT PRIMARY KEY, 
AccountType VARCHAR(50),CustomerID INT NOT NULL,
Balance DECIMAL(18,2), Currency VARCHAR(3), Status VARCHAR(100),BranchID INT,
CreatedDate DATETIME DEFAULT GETDATE())





CREATE TABLE Branches (
BranchID INT PRIMARY KEY,
BranchName VARCHAR(100) NOT NULL , Address VARCHAR(255), City VARCHAR(100), State VARCHAR(100), Country VARCHAR(100),
ManagerID INT, ContactNumber VARCHAR(20))


ALTER TABLE Accounts
ADD CONSTRAINT FK_Accounts_Branch
FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)

ALTER TABLE Branches
ADD CONSTRAINT FK_Branches_ManagerAccount
FOREIGN KEY (ManagerID) REFERENCES Accounts(AccountID)






CREATE TABLE Transactions (TransactionID INT PRIMARY KEY, AccountID INT NOT NULL, FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
TransactionType VARCHAR(50), --(Deposit, Withdrawal, Transfer, Payment)
Amount DECIMAL(18,2), Currency VARCHAR(3), TransactionDate DATE, TransactionStatus VARCHAR(50) , ReferenceNo VARCHAR(50) UNIQUE)

ALTER TABLE TRANSACTIONS 
ALTER COLUMN TransactionDate DATETIME

INSERT INTO Transactions
VALUES
(4001, 1, 'Transfer', 15000, 'USD', '2026-02-24 10:00:00', 'Completed', 'REF4001'),
(4002, 1, 'Transfer', 20000, 'USD', '2026-02-24 10:30:00', 'Completed', 'REF4002');

INSERT INTO Transactions
VALUES
(4003, 2, 'Withdrawal', 12000, 'USD', '2026-02-24 12:00:00', 'Completed', 'REF4003'),
(4004, 2, 'Withdrawal', 18000, 'USD', '2026-02-24 12:45:00', 'Completed', 'REF4004');

INSERT INTO Transactions
VALUES
(4005, 3, 'Transfer', 16000, 'USD', '2026-02-24 09:00:00', 'Completed', 'REF4005'),
(4006, 3, 'Transfer', 17000, 'USD', '2026-02-24 11:30:00', 'Completed', 'REF4006');




CREATE TABLE Employees (EmployeeID INT PRIMARY KEY, BranchID INT,FOREIGN KEY (BranchID) REFERENCES Branches(BranchID),
FullName VARCHAR(150), Position VARCHAR(50), Department VARCHAR(50),
Salary DECIMAL(18,2), HireDate DATE, EmployeeStatus VARCHAR(50))



CREATE TABLE CreditCards (CardID INT PRIMARY KEY , CustomerID INT,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
CardNumber VARCHAR(20) UNIQUE NOT NULL , CardType VARCHAR(50) , CVV VARCHAR(4) NOT NULL,
ExpiryDate DATE , Limit DECIMAL(18,2), Status VARCHAR(50));


CREATE TABLE CreditCardTransactions (
TransactionID INT PRIMARY KEY, CardID INT,FOREIGN KEY (CardID) REFERENCES CreditCards(CardID),
Merchant VARCHAR(100), Amount DECIMAL(18,2), Currency VARCHAR(3), [Date] DATE, Status VARCHAR(50))

CREATE TABLE OnlineBankingUsers (
UserID INT  PRIMARY KEY, CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
Username VARCHAR(255) UNIQUE NOT NULL, PasswordHash VARCHAR(255) NOT NULL, LastLogin DATETIME)

CREATE TABLE  BillPayments (
 PaymentID INT PRIMARY KEY, CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
BillerName VARCHAR(100), Amount DECIMAL(18,2) NOT NULL, [Date] DATETIME NOT NULL, [Status] VARCHAR(50) NOT NULL)

CREATE TABLE MobileBankingTransactions (
TransactionID INT PRIMARY KEY, CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID),
DeviceID VARCHAR(50) NOT NULL, AppVersion VARCHAR(50) NOT NULL, TransactionType VARCHAR(50) NOT NULL,
Amount DECIMAL(18,2) NOT NULL, [Date] DATETIME NOT NULL);

CREATE TABLE Loans (
LoanID INT PRIMARY KEY, CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID),
LoanType VARCHAR(30) NOT NULL, --(Mortgage, Personal, Auto, Business)
Amount DECIMAL(18,2) NOT NULL, InterestRate DECIMAL(5,2) NOT NULL, StartDate DATETIME NOT NULL, EndDate DATETIME NOT NULL
, [Status] VARCHAR(50))


CREATE TABLE LoanPayments (
PaymentID INT PRIMARY KEY, LoanID INT NOT NULL,FOREIGN KEY (LoanID) REFERENCES Loans(LoanID),
AmountPaid DECIMAL(18,2) NOT NULL , PaymentDate DATETIME NOT NULL, RemainingBalance DECIMAL(18,2) NOT NULL)

CREATE TABLE CreditScores (
CustomerID INT NOT NULL ,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID), CreditScore INT NOT NULL,
UpdatedAt DATETIME NOT NULL);

CREATE TABLE DebtCollection (
DebtID INT PRIMARY KEY, CustomerID INT  NOT NULL,FOREIGN KEY (CustomerID)  REFERENCES Customers(CustomerID),
AmountDue DECIMAL(18,2) NOT NULL, DueDate  DATETIME NOT NULL, CollectorAssigned VARCHAR(100) NOT NULL);




 CREATE TABLE KYC (
KYCID INT PRIMARY KEY , CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
DocumentType VARCHAR(50) NOT NULL, DocumentNumber VARCHAR(50) NOT NULL UNIQUE, VerifiedBy VARCHAR(100) NOT NULL)

CREATE TABLE FraudDetection (
FraudID INT PRIMARY KEY , CustomerID INT NOT NULL, FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
TransactionID INT NOT NULL, RiskLevel VARCHAR(20) NOT NULL, ReportedDate DATETIME NOT NULL);


CREATE TABLE AMLCases (
CaseID INT PRIMARY KEY , CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
CaseType VARCHAR(50), [Status] VARCHAR(20) NOT NULL, InvestigatorID VARCHAR(20) NOT NULL);

CREATE TABLE RegulatoryReports (
ReportID INT PRIMARY KEY, ReportType VARCHAR(50) NOT NULL, SubmissionDate DATETIME NOT NULL);



 CREATE TABLE Departments (
 DepartmentID INT PRIMARY KEY, DepartmentName VARCHAR(100), ManagerID INT NOT NULL);

CREATE TABLE Salaries (
 SalaryID INT PRIMARY KEY , EmployeeID INT NOT NULL,FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
 BaseSalary DECIMAL(18,2) NOT NULL, Bonus DECIMAL(18,2) NOT NULL , Deductions DECIMAL(18,2) NOT NULL, PaymentDate DATETIME NOT NULL);
CREATE TABLE  EmployeeAttendance (
 AttendanceID INT PRIMARY KEY  , EmployeeID INT NOT NULL,FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
 CheckInTime DATETIME NOT NULL, CheckOutTime DATETIME , TotalHours DECIMAL(18,2))

 CREATE TABLE Investments  (
 InvestmentID INT  PRIMARY KEY , CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
 InvestmentType VARCHAR(50) NOT NULL, Amount DECIMAL(18,2)  NOT NULL, ROI DECIMAL(18,2) NOT NULL, MaturityDate DATE NOT NULL);


 CREATE TABLE StockTradingAccounts (
AccountID INT PRIMARY KEY , CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
BrokerageFirm VARCHAR(100) NOT NULL, TotalInvested DECIMAL(18,2) NOT NULL, CurrentValue DECIMAL(18,2) NOT NULL);


 CREATE TABLE ForeignExchange (
FXID INT PRIMARY KEY , CustomerID INT NOT NULL , FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
CurrencyPair VARCHAR(7) NOT NULL, ExchangeRate DECIMAL(12,6) NOT NULL, AmountExchanged DECIMAL(18,2) NOT NULL);



CREATE TABLE  InsurancePolicies (
PolicyID INT PRIMARY KEY, CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
InsuranceType VARCHAR(50) NOT NULL, PremiumAmount DECIMAL(18,2) NOT NULL, CoverageAmount DECIMAL(18,2) NOT NULL);


  CREATE TABLE Claims (
 ClaimID INT PRIMARY KEY, PolicyID INT NOT NULL,FOREIGN KEY (PolicyID) REFERENCES InsurancePolicies(PolicyID),
 ClaimAmount DECIMAL(18,2) NOT NULL, [Status] VARCHAR(20) NOT NULL, FiledDate DATETIME NOT NULL);


 CREATE TABLE UserAccessLogs (
 LogID INT PRIMARY KEY, UserID INT NOT NULL,FOREIGN KEY (UserID) REFERENCES OnlineBankingUsers(UserID),
 ActionType VARCHAR(50) NOT NULL, [Timestamp] DATETIME NOT NULL)

 CREATE TABLE  CyberSecurityIncidents (
IncidentID INT PRIMARY KEY , AffectedSystem VARCHAR(100) NOT NULL, ReportedDate DATETIME NOT NULL, ResolutionStatus VARCHAR(20) NOT NULL);

CREATE TABLE Merchants (
 MerchantID INT PRIMARY KEY, MerchantName VARCHAR(100) NOT NULL, Industry VARCHAR(50) NOT NULL, [Location] VARCHAR(100) NOT NULL
 , CustomerID INT NOT NULL,FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID));


 CREATE TABLE MerchantTransactions (
 TransactionID INT PRIMARY KEY , MerchantID INT NOT NULL, FOREIGN KEY (MerchantID) REFERENCES Merchants(MerchantID));






 DECLARE @i INT = 1

WHILE @i <= 8000
BEGIN
    INSERT INTO Customers
    (
        CustomerID,
        FullName,
        DOB,
        Email,
        PhoneNumber,
        Address,
        NationalID,
        TaxID,
        EmploymentStatus,
        AnnualIncome,
        UpdatedAt
    )
    VALUES
    (
        @i,
        'Customer ' + CAST(@i AS VARCHAR),
        DATEADD(DAY, -(@i * 10), GETDATE()),
        'customer' + CAST(@i AS VARCHAR) + '@bank.com',
        '99890' + RIGHT('0000000' + CAST(@i AS VARCHAR),7),
        'Address ' + CAST(@i AS VARCHAR),
        'NID' + RIGHT('00000000' + CAST(@i AS VARCHAR),8),
        'TAX' + RIGHT('00000000' + CAST(@i AS VARCHAR),8),
        CASE WHEN @i % 3 = 0 THEN 'Employed'
             WHEN @i % 3 = 1 THEN 'Self-Employed'
             ELSE 'Unemployed' END,
        30000 + (@i * 5),
        GETDATE()
    )

    SET @i = @i + 1
END


SELECT * FROM Customers

DECLARE @i INT = 1

WHILE @i <= 20
BEGIN
    INSERT INTO Branches
    (
        BranchID,
        BranchName,
        Address,
        City,
        State,
        Country,
        ManagerID,
        ContactNumber
    )
    VALUES
    (
        @i,
        'Branch ' + CAST(@i AS VARCHAR),
        'Street ' + CAST(@i AS VARCHAR),
        'City ' + CAST(@i AS VARCHAR),
        'State ' + CAST(@i AS VARCHAR),
        'Uzbekistan',
        NULL,
        '99890' + RIGHT('0000000' + CAST(@i AS VARCHAR),7)
    )

    SET @i = @i + 1
END


SELECT * FROM BRANCHES



DECLARE @i INT = 1

WHILE @i <= 8000
BEGIN
    INSERT INTO Accounts
    (
        AccountID,
        AccountType,
        CustomerID,
        Balance,
        Currency,
        Status,
        BranchID
    )
    VALUES
    (
        @i,
        CASE WHEN @i % 2 = 0 THEN 'Savings' ELSE 'Current' END,
        @i,
        1000 + (@i * 2),
        'USD',
        'Active',
        ((@i - 1) % 20) + 1
    )

    SET @i = @i + 1
END


SELECT * FROM ACCOUNTS



DECLARE @i INT = 1

WHILE @i <= 3000
BEGIN
    INSERT INTO Transactions
    (
        TransactionID,
        AccountID,
        TransactionType,
        Amount,
        Currency,
        TransactionDate,
        TransactionStatus,
        ReferenceNo
    )
    VALUES
    (
        @i,
        ((@i - 1) % 8000) + 1,
        CASE WHEN @i % 3 = 0 THEN 'Deposit'
             WHEN @i % 3 = 1 THEN 'Withdrawal'
             ELSE 'Transfer' END,
        50 + (@i * 3),
        'USD',
        GETDATE(),
        'Completed',
        'REF' + RIGHT('00000000' + CAST(@i AS VARCHAR),8)
    )

    SET @i = @i + 1
END

SELECT * FROM Transactions

DECLARE @i INT = 1

WHILE @i <= 4000
BEGIN
    INSERT INTO Loans
    (
        LoanID,
        CustomerID,
        LoanType,
        Amount,
        InterestRate,
        StartDate,
        EndDate,
        [Status]
    )
    VALUES
    (
        @i,
        ((@i - 1) % 8000) + 1,
        CASE WHEN @i % 4 = 0 THEN 'Mortgage'
             WHEN @i % 4 = 1 THEN 'Personal'
             WHEN @i % 4 = 2 THEN 'Auto'
             ELSE 'Business' END,
        5000 + (@i * 10),
        5 + (@i % 10),
        DATEADD(MONTH, -(@i % 24), GETDATE()),
        DATEADD(MONTH, 24, GETDATE()),
        CASE WHEN @i % 3 = 0 THEN 'Active' ELSE 'Closed' END
    )

    SET @i = @i + 1
END



DECLARE @i INT = 1

WHILE @i <= 4000
BEGIN
    INSERT INTO LoanPayments
    (
        PaymentID,
        LoanID,
        AmountPaid,
        PaymentDate,
        RemainingBalance
    )
    VALUES
    (
        @i,
        @i,
        500 + (@i % 100),
        DATEADD(DAY, -(@i % 30), GETDATE()),
        10000 - (@i * 2)
    )

    SET @i = @i + 1
END



DECLARE @i INT = 1

WHILE @i <= 500
BEGIN
    INSERT INTO FraudDetection
    (
        FraudID,
        CustomerID,
        TransactionID,
        RiskLevel,
        ReportedDate
    )
    VALUES
    (
        @i,
        ((@i - 1) % 8000) + 1,
        ((@i - 1) % 3000) + 1,
        CASE WHEN @i % 3 = 0 THEN 'High'
             WHEN @i % 3 = 1 THEN 'Medium'
             ELSE 'Low' END,
        GETDATE()
    )

    SET @i = @i + 1
END




DECLARE @i INT = 1

WHILE @i <= 3000
BEGIN
    INSERT INTO CreditCards
    (
        CardID,
        CustomerID,
        CardNumber,
        CardType,
        CVV,
        ExpiryDate,
        [Limit],
        [Status]
    )
    VALUES
    (
        @i,
        @i,
        '400000000000' + RIGHT('0000' + CAST(@i AS VARCHAR),4),
        CASE WHEN @i % 2 = 0 THEN 'Visa' ELSE 'MasterCard' END,
        RIGHT('000' + CAST(@i AS VARCHAR),3),
        DATEADD(YEAR, 3, GETDATE()),
        5000 + (@i * 5),
        'Active'
    )

    SET @i = @i + 1
END





DECLARE @i INT = 1

WHILE @i <= 200
BEGIN
    INSERT INTO Employees
    (
        EmployeeID,
        BranchID,
        FullName,
        Position,
        Department,
        Salary,
        HireDate,
        EmployeeStatus
    )
    VALUES
    (
        @i,
        ((@i - 1) % 20) + 1,
        'Employee ' + CAST(@i AS VARCHAR),
        'Manager',
        'Banking',
        3000 + (@i * 10),
        DATEADD(YEAR, -(@i % 10), GETDATE()),
        'Active'
    )

    SET @i = @i + 1
END



DECLARE @i INT = 1

WHILE @i <= 2000
BEGIN
    INSERT INTO BillPayments
    (
        PaymentID,
        CustomerID,
        BillerName,
        Amount,
        [Date],
        [Status]
    )
    VALUES
    (
        @i,
        ((@i - 1) % 8000) + 1,
        'Utility Company',
        100 + (@i % 500),
        GETDATE(),
        'Paid'
    )

    SET @i = @i + 1
END






DECLARE @i INT = 1

WHILE @i <= 5000
BEGIN
    INSERT INTO OnlineBankingUsers
    (
        UserID,
        CustomerID,
        Username,
        PasswordHash,
        LastLogin
    )
    VALUES
    (
        @i,
        @i,
        'user' + CAST(@i AS VARCHAR),
        'HASH' + CAST(@i AS VARCHAR),
        GETDATE()
    )

    SET @i = @i + 1
END

ALTER TABLE Transactions
ADD COUNTRY VARCHAR(50)

INSERT INTO Transactions (TransactionID, AccountID, TransactionType, Amount, Currency, TransactionDate, TransactionStatus, ReferenceNo, Country)
VALUES
(8001, 101, 'Transfer', 5000, 'USD', '2026-02-25 10:00:00', 'Completed', 'REF2001', 'USA'),
(8002, 101, 'Transfer', 6000, 'USD', '2026-02-25 10:08:00', 'Completed', 'REF2002', 'UK');






--	Top 3 Customers with the Highest Total Balance Across All Accounts 

SELECT TOP 3 C.FULLNAME,SUM(A.Balance) as TotalBalance
FROM Customers C
INNER JOIN Accounts A
ON C.CustomerID=A.CustomerID
GROUP BY C.FULLNAME
ORDER BY TotalBalance DESC


---	Customers Who Have More Than One Active Loan

SELECT * FROM Loans
select *  FROM Customers

SELECT C.Fullname,C.CustomerID,COUNT(*) AS COUNTSTATUS
FROM Loans L
INNER JOIN Customers C
ON L.CustomerID=C.CustomerID
WHERE L.Status='Active'
GROUP BY C.Fullname,C.CustomerID
HAVING COUNT(*)>1

--	Transactions That Were Flagged as Fraudulent  


SELECT F.CustomerID,T.TransactionID,F.RiskLevel
FROM Transactions T
INNER JOIN FraudDetection F
ON T.TransactionID=F.TransactionID
WHERE F.RiskLevel='High'

-- Total Loan Amount Issued Per Branch

SELECT * FROM Loans
SELECT * FROM Branches
SELECT * FROM Accounts

SELECT B.BranchID,SUM(L.Amount) AS TotalLoanAmount
FROM Loans L
INNER JOIN ACCOUNTS A
ON L.CustomerID=A.CustomerID
INNER JOIN Branches B
ON A.BranchID=B.BranchID
GROUP BY B.BranchID
ORDER BY TotalLoanAmount DESC




--	Customers who made multiple large transactions (above $10,000) within a short time frame (less than 1 hour apart)

SELECT C.FullName,COUNT(*) AS TRCNT
FROM Transactions T
INNER JOIN Accounts A
ON T.AccountID=A.AccountID
INNER JOIN Customers C
ON A.CustomerID=C.CustomerID
WHERE T.Amount>10000
 AND EXISTS ( SELECT 1
 FROM Transactions T2
 WHERE T.AccountID=T2.AccountID
 AND T.TransactionDate<>T2.TransactionDate
 AND T2.Amount>10000
AND DATEDIFF(MINUTE,T.TransactionDate,T2.TransactionDate)<60)
GROUP BY C.FullName
HAVING COUNT(*)>1





--	Customers who have made transactions from different countries within 10 minutes, a common red flag for fraud.

SELECT * FROM Transactions
SELECT * FROM Customers
SELECT * FROM FraudDetection


SELECT C.FullName
FROM Transactions T
INNER JOIN FraudDetection F
ON T.TransactionID=F.TransactionID
INNER JOIN Customers C
ON F.CustomerID=C.CustomerID
WHERE F.RiskLevel='High' 
 AND EXISTS (SELECT 1
 FROM Transactions T2
 WHERE T.AccountID=T2.AccountID
AND T.TransactionDate<>T2.TransactionDate
AND DATEDIFF(MINUTE,T.TransactionDate,T2.TransactionDate)<=10)
GROUP BY C.FullName
HAVING COUNT(DISTINCT T.COUNTRY)>1