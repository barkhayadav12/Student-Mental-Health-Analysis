CREATE DATABASE mental_health_db;
USE mental_health_db;

CREATE TABLE mental_health (
    gender VARCHAR(10),
    age INT,
    course VARCHAR(50),
    year_of_study INT,
    cgpa VARCHAR(10),
    marital_status VARCHAR(10),
    depression VARCHAR(5),
    anxiety VARCHAR(5),
    panic_attack VARCHAR(5),
    treatment VARCHAR(5)
);

SELECT * FROM mental_health_data;

#total students

SELECT COUNT(*) AS total_students
FROM mental_health_data;

#depression distribution
SELECT `Do you have Depression?`, COUNT(*) AS count
FROM mental_health_data
GROUP BY `Do you have Depression?`;


#anxiety by gender

SELECT `Choose your gender`, `Do you have Anxiety?`, COUNT(*) AS count
FROM mental_health_data
GROUP BY `Choose your gender`, `Do you have Anxiety?`;

#panic attack by course

SELECT `What is your course?`, COUNT(*) AS panic_cases
FROM mental_health_data
WHERE `Do you have Panic attack?` = 'Yes'
GROUP BY `What is your course?`
ORDER BY panic_cases DESC;

#treatment vs depression
SELECT `Did you seek any specialist for a treatment?`, 
       `Do you have Depression?`, 
       COUNT(*) AS count
FROM mental_health_data
GROUP BY `Did you seek any specialist for a treatment?`, 
         `Do you have Depression?`;

