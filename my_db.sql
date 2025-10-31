-- auto-generated definition
-- create schema my_db collate utf8mb4_0900_ai_ci;

DROP TABLE IF EXISTS talons;
DROP TABLE IF EXISTS patients;
DROP TABLE IF EXISTS med_area;
DROP TABLE IF EXISTS doctors;

CREATE TABLE med_area
(
    area_num TINYINT AUTO_INCREMENT PRIMARY KEY,
    area_address VARCHAR(1000)
);

CREATE TABLE patients
(
    full_name VARCHAR(100) NOT NULL,
    sex CHAR(1) DEFAULT 'm',
    birth_date DATE,
    oms_num BIGINT UNIQUE PRIMARY KEY ,
    card_num INT,
    area_num TINYINT,
    FOREIGN KEY (area_num) REFERENCES med_area(area_num)
);

CREATE TABLE doctors
(
    doctor_num INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(250) NOT NULL,
    spec VARCHAR(100),
    cabinet_num TINYINT
);

CREATE TABLE talons
(
    doctor_num INT,
    oms_num BIGINT,
    visit_time DATETIME NOT NULL,
    FOREIGN KEY (doctor_num) REFERENCES doctors(doctor_num),
    FOREIGN KEY (oms_num) REFERENCES patients(oms_num)
);

INSERT doctors(doctor_name, spec, cabinet_num)
    VALUE ('Вахтин Петр Семенович', 'терапевт', 11),
          ('Мурзина Наталья Сергеевна', null, 16),
            ('Жуков Василий Петрович', 'кардиолог', 21);
INSERT med_area (area_address)
    VALUE ('ул. Ленина'),
            ('ул. Рижская'),
            ('ул. Вавилова');
INSERT med_area(area_address)
    VALUE ('ул. Зеленая'),
            ('ул. Керамическая');
INSERT patients(full_name, sex, birth_date, oms_num, card_num, area_num)
    VALUE ('Скрипкина Надежда Константиновна', 'ж', '1965-06-23', 47327844534, 1677, 2),
    ('Чусов Виктор Петрович', 'м', '1978-09-01', 36327844534, 235, 3),
    ('Калинина Юлия Васильевна', 'ж', '1995-03-15', 78327844534, 3265, 1);
INSERT patients(full_name, sex, birth_date, oms_num, card_num, area_num)
    VALUE ('Быкова Светлана Ивановна', 'ж', '2001-12-16', 48324544531, 5623, 2),
    ('Иванов Сергей Эдуардович	', 'м', '1965-08-15	', 3224584531, 2345, 1),
    ('Скрябин Евгений Дмитриевич	', 'м', '1985-11-25	', 45320544731, 2678, 3);
INSERT talons(doctor_num, oms_num, visit_time)
    VALUE (3, 45320544731, '2023-08-19 00:00'),
            (1, 48324544531, '2023-08-21 00:00'),
            (3, 78327844534, '2023-08-22 00:00'),
            (2, 3224584531, '2024-08-17 00:00'),
            (1, 36327844534, '2023-08-18 00:00'),
            (1, 48324544531, '2024-08-18 00:00');
UPDATE doctors
    SET spec = 'невролог'
    WHERE doctor_num = 2;
# UPDATE doctors
#     SET cabinet_num = 14
#     WHERE doctor_name = 'Жуков Василий Петрович';
UPDATE med_area
    SET area_address = CONCAT('г. Москва, ', area_address)
    WHERE TRUE;
# DELETE FROM talons
#     WHERE doctor_num = 2

INSERT doctors(doctor_name, spec, cabinet_num)
    VALUE ('Андрейченко Петр Иванович', null, 35);
SELECT * FROM doctors
WHERE spec is null;

SELECT CURDATE() AS summa;
SELECT full_name, oms_num, year(curdate()) - year(birth_date) FROM patients;

SELECT doctor_num, doctor_name,
       IF (doctors.spec is null, 'Не заполнена', spec) AS spec
       FROM doctors;

SELECT * FROM doctors;

SELECT UPPER(doctors.doctor_name) AS up_full_name FROM doctors;

ALTER TABLE talons ADD  visit_amount DECIMAL(10,2);
UPDATE talons SET talons.visit_amount = 1500;

SELECT * FROM talons;

UPDATE talons
    SET talons.visit_amount = visit_amount * 0.9
    WHERE doctor_num = 3;
#
SELECT * FROM patients
    ORDER BY sex;

SELECT spec FROM doctors
    ORDER BY spec;

SELECT * FROM patients
    ORDER BY birth_date DESC
    LIMIT 3;

SELECT * FROM doctors
    LIMIT 2;

SELECT AVG(talons.visit_amount) AS avg_amount
    FROM talons;

SELECT MAX(doctors.cabinet_num) AS max_cabinet
    FROM doctors;

SELECT COUNT(doctors.doctor_name) AS count_docs
    FROM doctors;

SELECT SUM(talons.visit_amount) AS  sum_amount_2023
    FROM talons
    WHERE YEAR(visit_time) = 2023;

SELECT talons.doctor_num, SUM(talons.visit_amount)
        FROM talons
        GROUP BY  doctor_num;

SELECT doctors.spec, COUNT(*) AS count_docs
    FROM doctors
    GROUP BY spec;

SELECT talons.oms_num, SUM(talons.visit_amount) AS sum_visit
    FROM talons
    GROUP BY oms_num;

SELECT sex, COUNT(*) AS count_pacient
    FROM patients
    WHERE year(birth_date) > 1970
    GROUP BY sex;

SELECT talons.doctor_num, SUM(talons.visit_amount) AS sum_amount
    FROM talons
    GROUP BY doctor_num
    HAVING SUM(talons.visit_amount) > 2000;

SELECT talons.doctor_num
    FROM talons
    GROUP BY doctor_num
    HAVING count(doctor_num) > 1;

CREATE DATABASE IF NOT EXISTS library;