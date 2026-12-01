CREATE table sections (
  section_id INT PRIMARY KEY AUTO_INCREMENT,
  section_name VARCHAR(50),
);

CREATE TABLE teachers (
  teacher_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
);

CREATE TABLE subjects (
  subject_id INT PRIMARY KEY AUTO_INCREMENT,
  subject_name VARCHAR(50) NOT NULL,
  teacher_id INT,
  FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

CREATE TABLE students (
  student_id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  section_id INT,
  FOREIGN KEY (section_id) REFERENCES sections(section_id)
);

CREATE TABLE grades (
  grade_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT,
  subject_id INT,
  q1_grade DECIMAL(5,2),
  q2_grade DECIMAL(5,2),
  FOREIGN KEY (student_id) REFERENCES students(student_id),
  FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

INSERT INTO sections (section_name) VALUES
('Grade 8 - Sampaguita'),
('Grade 8 - Narra'),
('Grade 8 - Rizal'),
('Grade 8 - Bonifacio');
('Grade 8 - Mabini');

INSERT INTO teachers (first_name, last_name) VALUES
('Maria', 'Santos'),
('Juan', 'Dela Cruz'),
('Ana', 'Reyes'),
('Pedro', 'Penduko'),
('Elena', 'Torres');

INSERT INTO subjects (subject_name, teacher_id) VALUES
('Mathematics', 1),
('Science', 2),
('English', 3),
('Filipino', 4),
('Araling Panlipunan', 5);
('MAPEH', 1);
('TLE', 2);
('EsP', 3);

-- 20 Students
INSERT INTO students (first_name, last_name, section_id) VALUES
('Angelo', 'Garcia', 1), ('Bea', 'Mendoza', 1), ('Carlo', 'Aquino', 1), ('Davao', 'Ramos', 1),
('Ella', 'Cruz', 2), ('Francis', 'Bautista', 2), ('Giselle', 'Villanueva', 2), ('Harvey', 'Castillo', 2),
('Ian', 'Mercado', 3), ('Julia', 'Soriano', 3), ('Kevin', 'Navarro', 3), ('Liza', 'Fernandez', 3),
('Mark', 'Villanueva', 4), ('Nicole', 'Alvarez', 4), ('Oscar', 'Delos Santos', 4), ('Patricia', 'Gomez', 4),
('Quirino', 'Valdez', 5), ('Rhea', 'Domingo', 5), ('Sam', 'Ocampo', 5), ('Tina', 'Padilla', 5);

-- 80+ Grade Records (4 grades per student across subjects)
INSERT INTO grades (student_id, subject_id, q1_grade, q2_grade) VALUES
(1, 1, 88.0, 90.0), (1, 2, 85.0, 87.0), (1, 3, 92.0, 94.0), (1, 4, 90.0, 91.0),
(2, 1, 78.0, 82.0), (2, 2, 80.0, 84.0), (2, 3, 85.0, 88.0), (2, 4, 83.0, 86.0),
(3, 1, 95.0, 96.0), (3, 2, 92.0, 94.0), (3, 3, 94.0, 95.0), (3, 4, 91.0, 93.0),
(4, 1, 70.0, 74.0), (4, 2, 72.0, 73.0), (4, 3, 80.0, 81.0), (4, 4, 75.0, 76.0),
(5, 1, 88.0, 89.0), (5, 2, 90.0, 92.0), (5, 3, 87.0, 88.0), (5, 4, 86.0, 89.0),
(6, 1, 65.0, 72.0), (6, 2, 70.0, 71.0), (6, 3, 75.0, 78.0), (6, 4, 74.0, 74.0),
(7, 1, 93.0, 95.0), (7, 2, 91.0, 93.0), (7, 3, 90.0, 92.0), (7, 4, 94.0, 96.0),
(8, 1, 82.0, 85.0), (8, 2, 84.0, 86.0), (8, 3, 81.0, 83.0), (8, 4, 80.0, 82.0),
(9, 1, 90.0, 91.0), (9, 2, 88.0, 89.0), (9, 3, 93.0, 95.0), (9, 4, 92.0, 94.0),
(10, 1, 74.0, 73.0), (10, 2, 76.0, 78.0), (10, 3, 79.0, 80.0), (10, 4, 81.0, 82.0),
(11, 1, 89.0, 91.0), (11, 2, 87.0, 88.0), (11, 3, 90.0, 92.0), (11, 4, 91.0, 93.0),
(12, 1, 83.0, 85.0), (12, 2, 81.0, 82.0), (12, 3, 85.0, 86.0), (12, 4, 84.0, 87.0),
(13, 1, 96.0, 98.0), (13, 2, 94.0, 97.0), (13, 3, 95.0, 96.0), (13, 4, 97.0, 98.0),
(14, 1, 72.0, 70.0), (14, 2, 75.0, 76.0), (14, 3, 78.0, 80.0), (14, 4, 77.0, 79.0),
(15, 1, 86.0, 88.0), (15, 2, 85.0, 87.0), (15, 3, 89.0, 90.0), (15, 4, 88.0, 89.0),
(16, 1, 91.0, 93.0), (16, 2, 89.0, 90.0), (16, 3, 92.0, 94.0), (16, 4, 93.0, 95.0),
(17, 1, 68.0, 69.0), (17, 2, 71.0, 73.0), (17, 3, 76.0, 77.0), (17, 4, 75.0, 74.0),
(18, 1, 87.0, 89.0), (18, 2, 89.0, 91.0), (18, 3, 88.0, 90.0), (18, 4, 90.0, 92.0),
(19, 1, 80.0, 83.0), (19, 2, 82.0, 84.0), (19, 3, 84.0, 85.0), (19, 4, 83.0, 86.0),
(20, 1, 94.0, 95.0), (20, 2, 93.0, 94.0), (20, 3, 96.0, 97.0), (20, 4, 95.0, 96.0);

CREATE VIEW q2_grade_report AS
SELECT
    st.student_id,
    CONCAT(st.first_name, ' ', st.last_name) AS student_name,
    sec.section_name,
    sub.subject_name,
    g.q2_grade,
    CASE
        WHEN g.q2_grade >= 90 THEN 'Outstanding'
        WHEN g.q2_grade >= 85 THEN 'Very Satisfactory'
        WHEN g.q2_grade >= 80 THEN 'Satisfactory'
        WHEN g.q2_grade >= 75 THEN 'Fairly Satisfactory'
        ELSE 'Did Not Meet Expectations'
    END AS deped_descriptor
FROM grades g
JOIN students st ON g.student_id = st.student_id
JOIN sections sec ON st.section_id = sec.section_id
JOIN subjects sub ON g.subject_id = sub.subject_id;
