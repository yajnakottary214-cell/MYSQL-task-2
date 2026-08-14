create database my_FinancialDB;
use my_FinancialDB;
create table customers3(
Customer_ID INT PRIMARY KEY,
Customer_Name VARCHAR(100) NOT NULL,
Email VARCHAR(120) UNIQUE,
Phone int
);
INSERT INTO customers3 values(1,'yajna','xye@gmail.com',45624567),(2, 'aishani','abc@gmail.com',78989451);
SELECT * FROM customers3;
create table accounts(
Account_ID INT PRIMARY KEY,
Customer_ID INT,
Account_type varchar(50) NOT NULL,
Balance decimal(12,2),
constraint accounts_bal check (balance>=0),
FOREIGN KEY (Customer_ID) references customers(Customer_ID)
);
INSERT INTO customers3 values(1001,1,'saving',1001.00),(1002,'fixed',2002.00);
select*from accounts;
create table transactions(
Transaction_id INT PRIMARY KEY,
Account_ID INT,
Transaction_date date,
Transaction_type VARCHAR(10),
Amount decimal(15,2),
constraint transaction_t CHECK (Transaction_type IN ('Credit','Debit')),
constraint transaction_ac check(amount>=0),
FOREIGN KEY (Account_ID) references accounts(Account_ID)
);
INSERT INTO customers3 values(1, '2026-08-01', 'Credit', 5000.00),(2, '2026-08-03', 'Debit', 1200.00);
SELECT*from transactions;
alter table customers3
add address varchar(80);
alter table transactions
add phone int;
drop table amount;