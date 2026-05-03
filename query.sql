CREATE TABLE person (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INTEGER CHECK (age >= 0 AND age <= 120),
    city VARCHAR(50),
    country VARCHAR(50),
    birth_date DATE,
    is_active BOOLEAN DEFAULT true,
    salary DECIMAL(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


--Inserting Data
INSERT INTO person (first_name, last_name, email, age, city, country, birth_date, is_active, salary) VALUES
('Thomas', 'Martin', 'thomas.martin@email.com', 49, 'Fort Worth', 'USA', '1974-03-09', false, 105000.00),
('John', 'Smith', 'john.smith@email.com', 32, 'New York', 'USA', '1991-03-15', true, 75000.00),
('Emma', 'Johnson', 'emma.johnson@email.com', 28, 'Los Angeles', 'USA', '1995-07-22', true, 68000.00),
('Michael', 'Brown', 'michael.brown@email.com', 45, 'Chicago', 'USA', '1978-11-08', true, 95000.00),
('Sarah', 'Davis', 'sarah.davis@email.com', 35, 'Houston', 'USA', '1988-09-12', false, 72000.00);
-- Check all rows
SELECT * FROM public.person;

INSERT INTO person (first_name, last_name, email, age, city, country, birth_date, is_active, salary) VALUES
('James', 'Wilson', 'james.wilson@email.com', 29, 'Phoenix', 'USA', '1994-02-28', true, 65000.00),
('Linda', 'Martinez', 'linda.martinez@email.com', 41, 'Philadelphia', 'USA', '1982-05-19', true, 88000.00),
('Robert', 'Anderson', 'robert.anderson@email.com', 38, 'San Antonio', 'USA', '1985-12-04', true, 79000.00),
('Patricia', 'Taylor', 'patricia.taylor@email.com', 27, 'San Diego', 'USA', '1996-04-17', true, 62000.00),
('David', 'Thomas', 'david.thomas@email.com', 52, 'Dallas', 'USA', '1971-08-30', false, 110000.00);
-- Check all rows
SELECT * FROM public.person;
  
INSERT INTO person (first_name, last_name, email, age, city, country, birth_date, is_active, salary) VALUES
('Maria', 'Jackson', 'maria.jackson@email.com', 33, 'San Jose', 'USA', '1990-10-11', true, 71000.00),
('Charles', 'White', 'charles.white@email.com', 44, 'Austin', 'USA', '1979-06-25', true, 92000.00),
('Susan', 'Harris', 'susan.harris@email.com', 31, 'Jacksonville', 'USA', '1992-01-14', true, 69000.00),
('Thomas', 'Martin', 'thomas.marti@email.com', 49, 'Fort Worth', 'USA', '1974-03-09', false, 105000.00),
('Jessica', 'Thompson', 'jessica.thompson@email.com', 26, 'Columbus', 'USA', '1997-09-03', true, 59000.00),
('Daniel', 'Garcia', 'daniel.garcia@email.com', 37, 'Charlotte', 'USA', '1986-12-20', true, 77000.00);
-- Check all rows
SELECT * FROM public.person;

INSERT INTO person (first_name, last_name, email, age, city, country, birth_date, is_active, salary) VALUES  
('Lisa', 'Martinez', 'lisa.martinez@email.com', 42, 'Detroit', 'USA', '1981-07-18', true, 87000.00),
('Paul', 'Robinson', 'paul.robinson@email.com', 34, 'El Paso', 'USA', '1989-05-06', false, 66000.00),
('Karen', 'Clark', 'karen.clark@email.com', 39, 'Memphis', 'USA', '1984-11-27', true, 81000.00),
('Mark', 'Rodriguez', 'mark.rodriguez@email.com', 46, 'Nashville', 'USA', '1977-02-13', true, 98000.00),
('Nancy', 'Lewis', 'nancy.lewis@email.com', 30, 'Denver', 'USA', '1993-08-21', true, 73000.00);



-- Check all rows
SELECT * FROM public.person;
