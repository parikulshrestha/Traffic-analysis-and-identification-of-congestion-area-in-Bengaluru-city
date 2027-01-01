```sql

-- SQL MURDER MYSTERY SOLUTION
  
-- Query 1: Find the murder crime scene report
-- Date: 15 January 2018 | City: SQL City

SELECT *
FROM crime_scene_report
WHERE date = 20180115
AND type = 'murder'
AND city = 'SQL City';


-- Query 2: Find the first witness
-- The witness lives at the last house on Northwestern Dr.

SELECT *
FROM person
WHERE address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC
LIMIT 1;


-- Query 3: Find the second witness
-- The witness named Annabel lives on Franklin Ave.

SELECT *
FROM person
WHERE address_street_name = 'Franklin Ave'
AND name LIKE 'Annabel%';


-- Query 4: Retrieve both witnesses' interviews

SELECT p.name, i.transcript
FROM person p
INNER JOIN interview i
ON p.id = i.person_id
WHERE p.id IN (14887, 16371);


-- Query 5: Find gold gym members
-- Search for membership IDs beginning with 48Z.

SELECT *
FROM get_fit_now_member
WHERE id LIKE '48Z%'
AND membership_status = 'gold';


-- Query 6: Check gym attendance
-- Find members who checked in on 9 January 2018.

SELECT *
FROM get_fit_now_check_in
WHERE check_in_date = 20180109
AND membership_id LIKE '48Z%';


-- Query 7: Find vehicles matching the partial plate number
-- Search for license plates containing H42W.

SELECT p.id, p.name, d.plate_number
FROM person p
INNER JOIN drivers_license d
ON p.license_id = d.id
WHERE d.plate_number LIKE '%H42W%';


-- Query 8: Match gym membership and vehicle details
-- Identify the person matching the witness clues.

SELECT p.name, p.id, m.id AS membership_id,
       d.plate_number
FROM person p
INNER JOIN get_fit_now_member m
ON p.id = m.person_id
INNER JOIN drivers_license d
ON p.license_id = d.id
WHERE m.id LIKE '48Z%'
AND m.membership_status = 'gold'
AND d.plate_number LIKE '%H42W%';


-- Query 9: SQL Murder Mystery Solution
-- Verify the identified murderer.

INSERT INTO solution
VALUES (1, 'Jeremy Bowers');

SELECT value
FROM solution;
```
