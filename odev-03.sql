-- dvdrental örnek veritabanı (PostgreSQL)
-- 1
SELECT country FROM country WHERE country LIKE 'A%a';
-- 2: en az 6 karakter, sonu n
SELECT country FROM country WHERE country LIKE '_____%n';
-- 3: en az 4 adet T/t
SELECT title FROM film WHERE title ILIKE '%T%T%T%T%';
-- 4
SELECT * FROM film WHERE title LIKE 'C%' AND length > 90 AND rental_rate = 2.99;
