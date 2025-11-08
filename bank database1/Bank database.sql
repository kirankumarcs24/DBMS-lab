create  database bank;
use bank;

CREATE TABLE Branch (
  branch_name VARCHAR(30) PRIMARY KEY,
  branch_city VARCHAR(30),
  asset INT
);


create table BankAccount(accno int, branch_name varchar(30),
primary key(accno), balance real,
foreign key(branch_name) references Branch(branch_name));

create table BankCustomer1( Customer_name varchar(30), Customer_city varchar(30),
Customer_street varchar(25));

create table Depositer( Customer_name varchar(30) ,foreign key(Customer_name) references BankCustomer1(Customer_name),
accno int, foreign key(accno) references BankAccount(accno));

create table Loan(Loan_number int,branch_name varchar(30),foreign key(branch_name) references Branch(branch_name),
Amount real);

create table Borrower(Customer_name varchar(30), Loan_number int,
foreign key(Customer_name) references BankCustomer1(Customer_name),
foreign key(Loan_number) references Loan(Loan_number));


DROP TABLE IF EXISTS Branch;
ALTER TABLE BankCustomer1 ADD PRIMARY KEY (Customer_name);
Alter table Loan add primary key (Loan_number);


INSERT INTO Branch VALUES
('SBI_Chamrajpet', 'Bangalore', 50000),
('SBI_ResidencyRoad', 'Bangalore', 10000),
('SBI_ShivajiRoad', 'Bombay', 20000),
('SBI_janatabazar', 'banglore', '5000'),
('SBI_Mantrimarg', 'Delhi', '3000');

INSERT INTO BankAccount VALUES
(1, 'SBI_Chamrajpet', 2000),
(2, 'SBI_ResidencyRoad', 5000),
(3, 'SBI_ShivajiRoad', 6000),
(4, 'SBI_janatabazar', '7000'),
(5, 'SBI_Mantrimarg', '5000');

INSERT INTO BankCustomer1 VALUES
('Avinash', 'Bull_Temple_Road', 'Bangalore'),
('Dinesh', 'Bannergatta_Road', 'Bangalore'),
('Nikil', 'Akbar_Road', 'Delhi'),
('Kiran', 'srinivas_nagar', 'bombay'),
('kumar', 'vidya_pita', 'banglore');

INSERT INTO Depositer VALUES
('Avinash', 1),
('Dinesh', 2),
('Nikil', 3),
('kiran',4),
('kumar',5);

INSERT INTO Loan VALUES
(1, 'SBI_Chamrajpet', 1000),
(2, 'SBI_ResidencyRoad', 2000),
(3, 'SBI_ShivajiRoad', 3000),
(4,'SBI_janatabazar',4000),
(5, 'SBI_Mantrimarg',5000);

insert into Borrower values('Avinash', 1),
('Dinesh' ,2),
('Nikil', 3),
('kiran',4),
('kumar',5);

select*from Branch;
select*from BankAccount;
select*from BankCustomer1;
select*from Depositer;
select*from Loan;
select*from Borrower;


SELECT D.Customer_name
FROM Depositer D
WHERE NOT EXISTS (
    SELECT B.branch_name
    FROM Branch B
    WHERE B.branch_city = 'Delhi'
      AND B.branch_name NOT IN (
          SELECT A.branch_name
          FROM BankAccount A
          WHERE A.accno = D.accno
      )
);

SELECT Customer_name
FROM Borrower
WHERE Customer_name NOT IN (
    SELECT Customer_name FROM Depositer
);

SELECT DISTINCT D.Customer_name
FROM Depositer D
JOIN BankAccount A ON D.accno = A.accno
JOIN Branch B1 ON A.branch_name = B1.branch_name
JOIN Borrower BR ON D.Customer_name = BR.Customer_name
JOIN Loan L ON BR.Loan_number = L.Loan_number
JOIN Branch B2 ON L.branch_name = B2.branch_name
WHERE B1.branch_city = 'Bangalore'
  AND B2.branch_city = 'Bangalore';

SELECT branch_name
FROM Branch
WHERE asset> ALL (
    SELECT asset
    FROM Branch
    WHERE branch_city = 'Bangalore'
);
SET SQL_SAFE_UPDATES = 0;

UPDATE BankAccount
SET balance = balance * 1.05;

