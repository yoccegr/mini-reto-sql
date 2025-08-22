USE mini_reto;

-- Esta consulta devolverá las 10 personas que más aparecen las producciones, su rol y la cantidad de veces que aparecen
SELECT p.name AS nombre, c.role AS rol, COUNT(*) AS apariciones
FROM credit c
JOIN person p ON p.id_person = c.id_person
GROUP BY p.id_person, p.name, c.role
ORDER BY apariciones DESC
LIMIT 10;

-- Esta consulta muestra el TOP 10 de películas mejor evaluadas y su año de lanzamiento
SELECT title AS película, release_year AS lanzamiento, imdb_score AS evaluación
FROM title
WHERE type='MOVIE'
ORDER BY imdb_score DESC
LIMIT 10;

-- Esta consulta es un poco más compleja
-- Muestra las obras de cada director que superan su propio promedio de evaluación
SELECT t.title AS título, t.release_year AS lanzamiento, p.name AS director, t.imdb_score AS evaluación
FROM title t
JOIN credit c ON c.id_title=t.id_title AND c.role='DIRECTOR'
JOIN person p ON p.id_person=c.id_person
WHERE t.imdb_score > (
  SELECT AVG(t2.imdb_score)
  FROM title t2
  JOIN credit c2 ON c2.id_title=t2.id_title AND c2.role='DIRECTOR'
  WHERE c2.id_person = p.id_person
)
ORDER BY evaluación DESC
LIMIT 10;






