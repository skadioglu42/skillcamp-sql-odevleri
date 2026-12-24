-- Ödev 8: test veritabanında çalıştırın.
-- Not: Ödev veriyi Mockaroo ile istiyor; buradaki 50 satır elle üretilmiş örnek veridir.
CREATE TABLE employee (id INTEGER, name VARCHAR(50), birthday DATE, email VARCHAR(100));

INSERT INTO employee (id, name, birthday, email)
SELECT i, 'Calisan ' || i, DATE '1980-01-01' + i * 137, 'calisan' || i || '@example.com'
FROM generate_series(1, 50) AS i;

-- 5 UPDATE
UPDATE employee SET name = 'Ayse Yilmaz' WHERE id = 1;
UPDATE employee SET birthday = DATE '1990-05-05' WHERE name = 'Calisan 2';
UPDATE employee SET email = 'uc@example.com' WHERE birthday = DATE '1980-01-01' + 3 * 137;
UPDATE employee SET id = 104 WHERE email = 'calisan4@example.com';
UPDATE employee SET name = 'Mehmet Demir', email = 'mehmet@example.com' WHERE id = 5;

-- 5 DELETE
DELETE FROM employee WHERE id = 10;
DELETE FROM employee WHERE name = 'Calisan 11';
DELETE FROM employee WHERE birthday = DATE '1980-01-01' + 12 * 137;
DELETE FROM employee WHERE email = 'calisan13@example.com';
DELETE FROM employee WHERE name LIKE '%14';
