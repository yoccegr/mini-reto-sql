# 📊 Misión 2 – Guardianes de la Base de Datos

El objetivo es **diseñar y consultar una base de datos relacional** a partir de archivos CSV, aplicando:

- Modelado MER  
- Creación de tablas normalizadas (DDL)  
- Limpieza de datos (filtrado de IDs válidos)  
- Consultas SQL (joins, subconsultas, agrupaciones)  
- Optimización con índices 

---

## 📂 Estructura del proyecto

```
mini-reto-sql/
 ├── data/
 │    ├── titles.csv       # dataset original de títulos
 │    ├── credits.csv      # dataset original de créditos
 │    ├── title.csv        # tabla final normalizada (títulos)
 │    ├── person.csv       # tabla final normalizada (personas)
 │    └── credit.csv       # tabla final normalizada (relaciones)
 ├── docs/
 │    └── MER.docx         # diagrama MER del modelo
 ├── results/
 │    ├── 1             # resultado 1 
 │    ├── 2             # resultado 2 
 │    └── 3             # resultado 3 
 ├── sql/
 │    ├── correcion_tablas.sql   # DDL y normalización
 │    └── queries.sql             # consultas de evidencia
 └── README.md
```

---

## 🗂 Modelo Entidad-Relación (MER)

- Entidad **Title** → películas y series  
- Entidad **Person** → actores, directores, etc.  
- Relación **Credit** → une títulos y personas, con atributo `role`  
- Justificación: relación **N:M** resuelta con entidad intermedia  

*(El diagrama se encuentra en `docs/MER.docx`)*

---

## 🛠️ Preparación de la base de datos

Para la realización de este proyecto usé los datasets **titles** y **credits** con los cuales diseñé el MER
para que sean fáciles de usar limpié y mejoré el formato dejando como datasets finales **title**, 
**credit** y **person** que pueden encontrar en la carpeta `data/`

---

## 🔎 Consultas principales

Consultas implementadas en `sql/queries.sql`:

### TOP 10 Apariciones en shows
```sql
SELECT p.name AS nombre, c.role AS rol, COUNT(*) AS apariciones
FROM credit c
JOIN person p ON p.id_person = c.id_person
GROUP BY p.id_person, p.name, c.role
ORDER BY apariciones DESC
LIMIT 10;
```
![Top actores](results/1.png)

### TOP 10 películas con mejor evaluación
```sql
SELECT title AS película, release_year AS lanzamiento, imdb_score AS evaluación
FROM title
WHERE type='MOVIE'
ORDER BY imdb_score DESC
LIMIT 10;
```
![Top películas](results/2.png)

### 10 mejores obras que superan el promedio de evaluación de su director
```sql
SELECT t.title AS título, t.release_year AS lanzamiento, p.name AS director, t.imdb_score AS evaluación
FROM title t
JOIN credit c ON c.id_title=t.id_title AND c.role='DIRECTOR'
JOIN person p ON p.id_person=c.id_person
WHERE t.imdb_score > (
  SELECT AVG(t2.imdb_score)
  FROM title t2
  JOIN credit c2 ON c2.id_title=t2.id_title AND c2.role='DIRECTOR'
  WHERE c2.id_person = p.id_person)
ORDER BY evaluación DESC
LIMIT 10;
```
![Películas y directores](results/3.png)
---

## ⚡ Optimización

Se agregaron índices en las columnas más utilizadas, para cumplir con la optimización:

```sql
CREATE INDEX idx_person_name  ON person(name);
CREATE INDEX idx_credit_title ON credit(id_title);
CREATE INDEX idx_credit_role  ON credit(role);
CREATE INDEX idx_title_type   ON title(type);
```

---

## 🏆 Conclusión

Este mini-reto permitió practicar:  
- **Modelado y normalización de datos** a partir de fuentes crudas.  
- **Consultas SQL variadas**: joins, agregaciones, subconsultas.  
- **Optimización básica** con índices.

El resultado es una base de datos limpia y consultable, con ejemplos claros para evidenciar las competencias de **SQL intermedio**.  

# Este fue mi desempeño para el reto 2 de competencias digitales 360, espero les guste.
