-- ================================================
-- NORTHERN UNIVERSITY - PDFAS DATABASE SCHEMA
-- ================================================

-- Drop existing tables if they exist
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS assignments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS users;

-- ================================================
-- USERS TABLE
-- ================================================
CREATE TABLE users (
    user_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('student', 'faculty', 'admin') NOT NULL,
    department VARCHAR(100),
    section VARCHAR(1),  -- A, B, or C (for students)
    cgpa DECIMAL(3,2),   -- For students
    attendance_percentage INT,  -- For students
    status ENUM('active', 'inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- Indexes for better performance
    INDEX idx_role (role),
    INDEX idx_email (email),
    INDEX idx_section (section),
    INDEX idx_status (status)
);

-- ================================================
-- COURSES TABLE
-- ================================================
CREATE TABLE courses (
    course_id VARCHAR(20) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    department VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    semester VARCHAR(20),
    faculty_id VARCHAR(20),
    section VARCHAR(1),  -- A, B, or C
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (faculty_id) REFERENCES users(user_id) ON DELETE SET NULL,
    INDEX idx_faculty (faculty_id),
    INDEX idx_section (section)
);

-- ================================================
-- ASSIGNMENTS TABLE
-- ================================================
CREATE TABLE assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    course_id VARCHAR(20) NOT NULL,
    faculty_id VARCHAR(20) NOT NULL,
    due_date DATE NOT NULL,
    total_marks INT DEFAULT 100,
    attachment_path VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (faculty_id) REFERENCES users(user_id) ON DELETE CASCADE,
    INDEX idx_course (course_id),
    INDEX idx_faculty (faculty_id),
    INDEX idx_due_date (due_date)
);

-- ================================================
-- ATTENDANCE TABLE
-- ================================================
CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20) NOT NULL,
    course_id VARCHAR(20) NOT NULL,
    section VARCHAR(1),  -- A, B, or C
    attendance_date DATE NOT NULL,
    status ENUM('present', 'absent') NOT NULL,
    remarks TEXT,
    marked_by VARCHAR(20),  -- Faculty ID
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (student_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (marked_by) REFERENCES users(user_id) ON DELETE SET NULL,
    
    -- Unique constraint to prevent duplicate attendance entries
    UNIQUE KEY unique_attendance (student_id, course_id, attendance_date),
    
    INDEX idx_student (student_id),
    INDEX idx_course (course_id),
    INDEX idx_section (section),
    INDEX idx_date (attendance_date),
    INDEX idx_status (status)
);

-- ================================================
-- NOTIFICATIONS TABLE
-- ================================================
CREATE TABLE notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    subject VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    sender_id VARCHAR(20) NOT NULL,  -- Faculty/Admin ID
    recipient_id VARCHAR(20) NOT NULL,  -- Student ID
    recipient_name VARCHAR(100),
    is_read BOOLEAN DEFAULT FALSE,
    sent_date DATE NOT NULL,
    sent_time TIME NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    
    FOREIGN KEY (sender_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (recipient_id) REFERENCES users(user_id) ON DELETE CASCADE,
    
    INDEX idx_sender (sender_id),
    INDEX idx_recipient (recipient_id),
    INDEX idx_read_status (is_read),
    INDEX idx_sent_date (sent_date)
);

-- ================================================
-- SAMPLE DATA INSERTION
-- ================================================

-- Insert Admin User
INSERT INTO users (user_id, full_name, email, password, role, department, status) VALUES
('AD2024001', 'System Administrator', 'admin@northuni.edu', 'admin123', 'admin', 'Administration', 'active');

-- Insert Faculty Members
INSERT INTO users (user_id, full_name, email, password, role, department, status) VALUES
('FC2024001', 'Dr. Sarah Ahmed', 'sarah.ahmed@northuni.edu', 'pass123', 'faculty', 'Computer Science & Engineering', 'active'),
('FC2024002', 'Mr. Rahim Khan', 'rahim.khan@northuni.edu', 'pass123', 'faculty', 'Computer Science & Engineering', 'active'),
('FC2024003', 'Dr. Maria Lopez', 'maria.lopez@northuni.edu', 'pass123', 'faculty', 'Electrical Engineering', 'active');

-- Insert Students with Sections
INSERT INTO users (user_id, full_name, email, password, role, department, section, cgpa, attendance_percentage, status) VALUES
('ST2024001', 'John Doe', 'john.doe@student.northuni.edu', 'pass123', 'student', 'Computer Science & Engineering', 'A', 3.85, 95, 'active'),
('ST2024045', 'Alvi Hasan', 'alvi.hasan@student.northuni.edu', 'pass123', 'student', 'Computer Science & Engineering', 'A', 3.75, 92, 'active'),
('ZPRN101556', 'Shivraj Kokare', 'shivraj.kokare@student.northuni.edu', 'pass123', 'student', 'Computer Science & Engineering', 'B', 3.90, 88, 'active'),
('ST2024002', 'Emma Wilson', 'emma.wilson@student.northuni.edu', 'pass123', 'student', 'Computer Science & Engineering', 'A', 3.65, 90, 'active'),
('ST2024003', 'Michael Chen', 'michael.chen@student.northuni.edu', 'pass123', 'student', 'Computer Science & Engineering', 'B', 3.78, 87, 'active'),
('ST2024004', 'Sophia Martinez', 'sophia.martinez@student.northuni.edu', 'pass123', 'student', 'Electrical Engineering', 'C', 3.82, 93, 'active');

-- Insert Courses
INSERT INTO courses (course_id, course_name, course_code, department, credits, semester, faculty_id, section) VALUES
('CSE401', 'Software Engineering', 'CSE401', 'Computer Science & Engineering', 4, 'Spring 2024', 'FC2024001', 'A'),
('CSE301', 'Database Systems', 'CSE301', 'Computer Science & Engineering', 3, 'Spring 2024', 'FC2024002', 'A'),
('CSE402', 'Software Engineering', 'CSE402', 'Computer Science & Engineering', 4, 'Spring 2024', 'FC2024001', 'B'),
('EE201', 'Circuit Analysis', 'EE201', 'Electrical Engineering', 3, 'Spring 2024', 'FC2024003', 'C');

-- Insert Sample Assignments
INSERT INTO assignments (title, description, course_id, faculty_id, due_date, total_marks, attachment_path) VALUES
('Requirement Analysis Document', 'Submit a comprehensive requirement analysis for your project', 'CSE401', 'FC2024001', '2024-03-20', 100, 'assignments/req_analysis.pdf'),
('Database Design Project', 'Design a normalized database schema for an e-commerce system', 'CSE301', 'FC2024002', '2024-03-25', 100, 'assignments/db_design.pdf'),
('Mid-Term Project Report', 'Submit your mid-term project progress report', 'CSE401', 'FC2024001', '2024-04-01', 50, NULL);

-- Insert Sample Attendance Records
INSERT INTO attendance (student_id, course_id, section, attendance_date, status, marked_by) VALUES
('ST2024001', 'CSE401', 'A', '2024-03-15', 'present', 'FC2024001'),
('ST2024045', 'CSE401', 'A', '2024-03-15', 'present', 'FC2024001'),
('ST2024002', 'CSE401', 'A', '2024-03-15', 'absent', 'FC2024001'),
('ZPRN101556', 'CSE402', 'B', '2024-03-15', 'present', 'FC2024001'),
('ST2024003', 'CSE402', 'B', '2024-03-15', 'present', 'FC2024001');

-- Insert Sample Notifications
INSERT INTO notifications (subject, message, sender_id, recipient_id, recipient_name, is_read, sent_date, sent_time) VALUES
('Class Cancelled', 'Tomorrow\'s class is cancelled due to faculty meeting.', 'FC2024001', 'ST2024001', 'John Doe', FALSE, '2024-03-16', '14:30:00'),
('Assignment Reminder', 'Reminder: Database Design Project is due on March 25th.', 'FC2024002', 'ST2024045', 'Alvi Hasan', FALSE, '2024-03-16', '15:00:00'),
('Mid-Term Schedule', 'Mid-term exams will be held from April 5-10. Check the schedule.', 'FC2024001', 'ST2024001', 'John Doe', TRUE, '2024-03-15', '10:00:00');

-- ================================================
-- USEFUL QUERIES
-- ================================================

-- Get all students in a specific section
-- SELECT * FROM users WHERE role = 'student' AND section = 'A';

-- Get attendance report for a course
-- SELECT u.full_name, u.user_id, a.attendance_date, a.status 
-- FROM attendance a 
-- JOIN users u ON a.student_id = u.user_id 
-- WHERE a.course_id = 'CSE401' 
-- ORDER BY a.attendance_date DESC;

-- Get unread notifications for a student
-- SELECT * FROM notifications 
-- WHERE recipient_id = 'ST2024001' AND is_read = FALSE 
-- ORDER BY sent_date DESC, sent_time DESC;

-- Calculate attendance percentage for a student in a course
-- SELECT 
--     student_id,
--     course_id,
--     COUNT(*) as total_classes,
--     SUM(CASE WHEN status = 'present' THEN 1 ELSE 0 END) as classes_attended,
--     ROUND((SUM(CASE WHEN status = 'present' THEN 1 ELSE 0 END) / COUNT(*)) * 100, 2) as attendance_percentage
-- FROM attendance
-- WHERE student_id = 'ST2024001' AND course_id = 'CSE401'
-- GROUP BY student_id, course_id;

-- ================================================
-- END OF SCHEMA
-- ================================================
