USE mini_reto;

-- Relleno de tablas DDL

INSERT INTO title (
  id_title, title, type, release_year, age_certification,
  runtime, seasons, imdb_score, imdb_votes, tmdb_popularity, tmdb_score
)
SELECT
  TRIM(t.id),
  t.title,
  CASE UPPER(COALESCE(t.type,'')) WHEN 'MOVIE' THEN 'MOVIE'
                                  WHEN 'SHOW'  THEN 'SHOW'
                                  ELSE 'OTHER' END,
  NULLIF(t.release_year,'') + 0,
  NULLIF(t.age_certification,''),
  NULLIF(t.runtime,'') + 0,
  NULLIF(t.seasons,'') + 0,
  NULLIF(t.imdb_score,'') + 0.0,
  CAST(FLOOR(COALESCE(NULLIF(t.imdb_votes,''),'0') + 0.0) AS SIGNED),
  NULLIF(t.tmdb_popularity,'') + 0.0,
  NULLIF(t.tmdb_score,'') + 0.0
FROM titles t
WHERE LEFT(TRIM(t.id),2) IN ('tm','ts');


INSERT INTO person (id_person, name)
SELECT DISTINCT CAST(c.person_id AS SIGNED), c.name
FROM credits c
WHERE c.person_id IS NOT NULL AND c.person_id <> '';


INSERT INTO credit (id_title, id_person, role)
SELECT
  TRIM(c.id),
  CAST(c.person_id AS SIGNED),
  CASE UPPER(COALESCE(c.role,'')) WHEN 'ACTOR' THEN 'ACTOR'
                                  WHEN 'DIRECTOR' THEN 'DIRECTOR'
                                  WHEN 'WRITER' THEN 'WRITER'
                                  WHEN 'PRODUCER' THEN 'PRODUCER'
                                  ELSE 'OTHER' END
FROM credits c
JOIN title  t ON t.id_title = TRIM(c.id)
JOIN person p ON p.id_person = CAST(c.person_id AS SIGNED)
WHERE LEFT(TRIM(c.id),2) IN ('tm','ts');

-- Índices
CREATE INDEX idx_title_type_year ON title (type, release_year);
CREATE INDEX idx_person_name     ON person (name);
CREATE INDEX idx_credit_title    ON credit (id_title);
CREATE INDEX idx_credit_person   ON credit (id_person);
CREATE INDEX idx_credit_role     ON credit (role);
