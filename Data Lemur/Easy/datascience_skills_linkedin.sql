-- Problem:Create a list to show candidates with knowledge of Python,Tableau and PostgreSQ.
-- Method:Use of count and aggregation
-- Solution:
SELECT candidate_id
FROM candidates
WHERE skill IN ('Python', 'Tableau','PostgreSQL')
GROUP BY candidate_id
HAVING COUNT(*)=3
ORDER BY candidate_id ASC;