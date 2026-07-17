use sakila;

-- Create AIRPORT table
CREATE TABLE AIRPORT (
    Airport_ID CHAR(3) PRIMARY KEY,
    City VARCHAR(60) NOT NULL,
    State_Abbreviation CHAR(2) NOT NULL,
    Name VARCHAR(20)
);

-- Create AIRPLANE_TYPE table
CREATE TABLE AIRPLANE_TYPE (
    Airplane_type_id INT PRIMARY KEY,
    Company VARCHAR(60),
    Type_Name VARCHAR(20),
    Max_Seats INT
);

-- Create CAN_LAND table
CREATE TABLE CAN_LAND (
    Airport_ID CHAR(3),
    Airplane_type_id INT,
    FOREIGN KEY (Airport_ID) REFERENCES AIRPORT(Airport_ID),
    FOREIGN KEY (Airplane_type_id) REFERENCES AIRPLANE_TYPE(Airplane_type_id),
    PRIMARY KEY (Airport_ID, Airplane_type_id)
);

-- Insert data into AIRPORT table
INSERT INTO AIRPORT (Airport_ID, City, State_Abbreviation, Name) VALUES
('ATL', 'Atlanta', 'GA', 'Hartsfield-Jackson Atlanta International Airport'),
('LAX', 'Los Angeles', 'CA', 'Los Angeles International Airport'),
('ORD', 'Chicago', 'IL', 'O\'Hare International Airport');

-- Insert data into AIRPLANE_TYPE table
INSERT INTO AIRPLANE_TYPE (Airplane_type_id, Company, Type_Name, Max_Seats) VALUES
(1, 'Boeing', '737', 160),
(2, 'Airbus', 'A320', 150),
(3, 'Embraer', 'E175', 76);

-- Insert data into CAN_LAND table
INSERT INTO CAN_LAND (Airport_ID, Airplane_type_id) VALUES
('ATL', 1),
('LAX', 2),
('ORD', 3);

SELECT * FROM AIRPORT;
SELECT * FROM AIRPLANE_TYPE;
SELECT * FROM CAN_LAND;