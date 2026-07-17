use sakila;

-- Create the phone table
CREATE TABLE phone (
    phone_id INT PRIMARY KEY,            -- Primary key to uniquely identify each phone
    country_code INT NOT NULL,           -- Country code (e.g., 1 for USA, 44 for UK), cannot be NULL
    phone_number INT NOT NULL,           -- Phone number, cannot be NULL
    phone_type VARCHAR(12)               -- Type of phone (e.g., 'Home', 'Mobile', 'Other')
);
 
-- II. Update customer, staff, and store tables to add foreign keys for the has relationships
 
-- Add phone_id column to customer table and establish foreign key relationship
ALTER TABLE customer
ADD COLUMN phone_id INT,                 -- New column in customer to store phone_id
ADD FOREIGN KEY (phone_id) 
    REFERENCES phone(phone_id)           -- Foreign key referencing phone_id in phone table
    ON DELETE SET NULL                   -- If a phone record is deleted, set phone_id in customer to NULL
    ON UPDATE CASCADE;                   -- If phone_id is updated, reflect the change in customer table
 
-- Add phone_id column to staff table and establish foreign key relationship
ALTER TABLE staff
ADD COLUMN phone_id INT,                 -- New column in staff to store phone_id
ADD FOREIGN KEY (phone_id) 
    REFERENCES phone(phone_id)           -- Foreign key referencing phone_id in phone table
    ON DELETE SET NULL                   -- If a phone record is deleted, set phone_id in staff to NULL
    ON UPDATE CASCADE;                   -- If phone_id is updated, reflect the change in staff table
 
-- Add phone_id column to store table and establish foreign key relationship
ALTER TABLE store
ADD COLUMN phone_id INT,                 -- New column in store to store phone_id
ADD FOREIGN KEY (phone_id) 
    REFERENCES phone(phone_id)           -- Foreign key referencing phone_id in phone table
    ON DELETE SET NULL                   -- If a phone record is deleted, set phone_id in store to NULL
    ON UPDATE CASCADE;                   -- If phone_id is updated, reflect the change in store table
 
-- III. Remove the existing phone column from the address table
ALTER TABLE address
DROP COLUMN phone;                       -- Remove the phone column from address to avoid redundancy