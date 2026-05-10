/*Q1*/

CREATE TABLE departments (
  department_id INT unsigned AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
  );

/*Q2*/

ALTER TABLE people add department_id INT unsigned after email;

/*Q3*/

INSERT INTO departments (name) 
VALUES 
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, department_id, age, gender) 
VALUES
('user1', 1, 20, 1),
('user2', 1, 30, 2),
('user3', 1, 40, 1),

('user4', 2, 50, 2),
('user5', 2, 20, 1),
('user6', 2, 30, 2),
('user7', 2, 40, 1),

('user8', 3, 50, 2),

('user9', 4, 20, 1),

('user10', 5, 30, 2);

INSERT INTO reports (person_id, content, created_at, updated_at) 
VALUES
(1, '日報1', '2026-05-01', '2026-05-09'), (2, '日報2', '2026-05-01', '2026-05-09'),
(3, '日報3', '2026-05-01', '2026-05-09'), (4, '日報4', '2026-05-01', '2026-05-09'),
(5, '日報5', '2026-05-01', '2026-05-09'), (6, '日報6', '2026-05-01', '2026-05-09'),
(7, '日報7', '2026-05-01', '2026-05-09'), (8, '日報8', '2026-05-01', '2026-05-09'),
(9, '日報9', '2026-05-01', '2026-05-09'), (10, '日報10', '2026-05-01', '2026-05-09');

/*Q4*/

SELECT * FROM people WHERE department_id = 1;

/*Q5*/

SELECT name, age 
FROM people 
WHERE gender = 1 
ORDER BY age DESC;

/*Q6*/
SELECT
  `name`, `email`, `age`
FROM
  `people`
WHERE
  `department_id` = 1
ORDER BY
  `created_at`;

peopleテーブルからdepartment_idが１で完全一致するレコードを検索し、
その中からname,email,ageのカラムだけcreated_atの昇順に並べて取得する文。

/*Q7*/

SELECT name, age
FROM people
WHERE (gender = 2 AND age BETWEEN 20 AND 29)
OR (gender = 1 AND age BETWEEN 40 AND 49);

/*Q8*/

SELECT * 
FROM people 
WHERE department_id = 1 
ORDER BY age;

/*Q9*/

SELECT AVG(age) AS average_age 
FROM people WHERE (department_id = 2 AND gender);

/*Q10*/

SELECT d.name, p.name,
r.content,r.created_at
FROM
reports r
JOIN
people p
USING (person_id)
JOIN
departments d
USING (department_id);

/*Q11*/

SELECT p.name
FROM
people p
LEFT OUTER JOIN
reports r
USING (person_id)
WHERE
r.person_id IS NULL;