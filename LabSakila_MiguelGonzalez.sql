
USE sakila;
 
SELECT * FROM actor;
SELECT * FROM film;
SELECT * FROM customer;

SELECT title FROM film;

SELECT DISTINCT name AS language
FROM language;

SELECT COUNT(*) AS total_stores
FROM store;

SELECT COUNT(*) AS total_employees
FROM staff;

SELECT first_name, last_name
FROM staff;

SELECT * FROM actor
WHERE first_name = 'SCARLETT';

SELECT * FROM actor
WHERE last_name = 'JOHANSSON';

SELECT COUNT(*) AS films_available
FROM inventory;

SELECT COUNT(*) AS films_rented
FROM rental;
 
SELECT MIN(rental_duration) AS min_period,
       MAX(rental_duration) AS max_period
FROM film;

SELECT MIN(length) AS min_duration,
       MAX(length) AS max_duration
FROM film;

SELECT AVG(length) AS avg_duration
FROM film;

SELECT FLOOR(AVG(length) / 60) AS hours,
       ROUND(AVG(length) % 60) AS minutes
FROM film;
 
SELECT COUNT(*) AS films_over_3h
FROM film
WHERE length > 180;

SELECT CONCAT(first_name, ' ', UPPER(last_name), ' - ', email) AS formatted
FROM customer;

SELECT MAX(LENGTH(title)) AS longest_title_length
FROM film;