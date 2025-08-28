-- Create database
CREATE DATABASE IF NOT EXISTS attendance_DB;
USE attendance_DB;

-- Create students table
CREATE TABLE IF NOT EXISTS students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    course VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create attendance table
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    date DATE NOT NULL,
    status ENUM('present', 'absent', 'late') NOT NULL,
    remarks TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE
);

-- Insert sample data
INSERT INTO students (first_name, last_name, email, course, phone, address) VALUES
('John', 'Doe', 'john.doe@email.com', 'Computer Science', '123-456-7890', '123 Main St'),
('Jane', 'Smith', 'jane.smith@email.com', 'Mathematics', '234-567-8901', '456 Oak Ave'),
('Mike', 'Johnson', 'mike.johnson@email.com', 'Physics', '345-678-9012', '789 Pine Rd'),
('Sarah', 'Williams', 'sarah.williams@email.com', 'Chemistry', '456-789-0123', '321 Elm St'),
('David', 'Brown', 'david.brown@email.com', 'Biology', '567-890-1234', '654 Maple Dr');

INSERT INTO attendance (student_id, date, status, remarks) VALUES
(1, '2024-01-15', 'present', 'On time'),
(2, '2024-01-15', 'present', 'On time'),
(3, '2024-01-15', 'late', 'Arrived 10 minutes late'),
(4, '2024-01-15', 'absent', 'Called in sick'),
(5, '2024-01-15', 'present', 'On time'),
(1, '2024-01-16', 'present', 'On time'),
(2, '2024-01-16', 'present', 'On time'),
(3, '2024-01-16', 'present', 'On time'),
(4, '2024-01-16', 'present', 'On time'),
(5, '2024-01-16', 'absent', 'No reason given');
