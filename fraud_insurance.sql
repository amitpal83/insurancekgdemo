CREATE DATABASE insurance_fraud;
USE insurance_fraud;

-- -----------------------
-- Customer
-- -----------------------

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO Customer VALUES
(1,'John'),
(2,'Mark'),
(3,'Alice');


-- -----------------------
-- Hospital
-- -----------------------

CREATE TABLE Hospital (
    hospital_id INT PRIMARY KEY,
    name VARCHAR(100)
);

INSERT INTO Hospital VALUES
(1,'CityHospital'),
(2,'MetroHospital');


-- -----------------------
-- Policy
-- -----------------------

CREATE TABLE Policy (
    policy_id INT PRIMARY KEY
);

INSERT INTO Policy VALUES
(101),
(102),
(103);


-- -----------------------
-- Claim
-- -----------------------

CREATE TABLE Claim (
    claim_id INT PRIMARY KEY,
    policy_id INT,
    hospital_id INT,
    is_false_claim BOOLEAN
);

INSERT INTO Claim VALUES
(301,101,1,false),
(302,102,2,true),
(303,103,2,false);


-- -----------------------
-- Policy Holder
-- -----------------------

CREATE TABLE PolicyHolder (
    policy_id INT,
    customer_id INT
);

INSERT INTO PolicyHolder VALUES
(101,1),
(102,2),
(103,3);


-- -----------------------
-- Family Relationship
-- -----------------------

CREATE TABLE FamilyRelationship (
    customer_id INT,
    related_customer_id INT
);

INSERT INTO FamilyRelationship VALUES
(3,1);