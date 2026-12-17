create database bankingdb;
use bankingdb;

create table customers (
customerID int primary key,
FirstName varchar(50),
LastName varchar(50),
Email varchar(100),
Phone varchar(20),
AccountcreationDate date
);

show tables;

select * from customers;

drop tables customers ;

create database	ITVedant_db;

create	table courses(
course_id int primary key auto_increment,
course_name varchar(100) not null,
duration varchar(10) not null,
fees decimal(10,2) not null	
);

show tables;

create	table student(
student_id int    primary key auto_increment,
student_name varchar(100) not null,
email varchar(100) unique not null,
mobile	varchar(15) not null,
city varchar(100) not null,
course_id varchar(10) not null);

show tables;
  -- fk column

alter table student
add foreign key (course_id) references courses (course_id);

constraint fk_course  -- (optional)
foreign key(course_id) references courses(course_id)     -- links to courses table
);


use bankingdb;
CREATE TABLE Accounts (
    AccountID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);
CREATE TABLE Transactions (
    TransactionID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2),
    TransactionType VARCHAR(20)
);

create table branches(
BranchID INT,
    BranchName VARCHAR(100),
    BranchAddress VARCHAR(200),
    BranchPhone VARCHAR(15)
);

create table  AccountBranches(
AssignmentDate DATE
);

CREATE TABLE Loans (
    LoanID INT,
    LoanAmount DECIMAL(10,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE
);

show tables;

select * from customers;

alter table customers add column dateofbirth date;
alter table customers modify column phone varchar(30) not null;

describe Accounts;

drop table student;

ALTER TABLE Accounts
ADD CONSTRAINT chk_MinBalance
CHECK (Balance >= 1000);

alter table Loans add primary key (LoanID);

alter table customers modify FirstName varchar(100);
describe customers;



