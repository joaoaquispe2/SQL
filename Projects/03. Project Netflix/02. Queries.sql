SELECT * FROM netflix;

-- Número de Películas y Series

SELECT type, count(*) AS total FROM netflix
GROUP BY type;

-- Rating más común en Películas y Series

WITH ratingCounts AS (
	SELECT type, rating, count(*) as total_ratings FROM netflix
	GROUP BY type, rating
),
rankingRatings AS (
	SELECT type, rating, total_ratings, 
	rank() over(PARTITION BY type ORDER BY total_ratings DESC) AS ranking
	FROM ratingCounts
)

SELECT type, rating, total_ratings FROM rankingRatings
WHERE ranking = 1;

-- Lista de las películas lanzadas en el año 200

SELECT * FROM netflix
WHERE release_year = 2000

-- Top 5 países con más contenido en Netflix

SELECT country, count(*) AS content_number FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY content_number DESC
LIMIT 5;

-- Película más larga

SELECT * FROM netflix
WHERE type = 'Movie' AND split_part(duration, ' ', 1)::INT IS NOT NULL
ORDER BY split_part(duration, ' ', 1)::INT DESC;

-- Películas añadidas en los útlimos 8 años

SELECT * FROM netflix
WHERE release_year > extract(year from current_date) - 8
ORDER BY release_year;

-- Todas las películas y series dirigidas por Rajiv Chilaka

SELECT * FROM netflix
WHERE director = 'Rajiv Chilaka'

-- Lista de series con más de 5 temporadas

SELECT * FROM netflix
WHERE type = 'TV Show' AND left(duration, 1)::INT > 5;

-- Cantidad de elementos por cada género

SELECT unnest(string_to_array(listed_in, ', ')) AS genre, count(*) AS total_content
FROM netflix
GROUP BY genre
ORDER BY total_content DESC;

-- Top 5 años en los que se lanzó más contenido de India en Netflix

SELECT release_year, count(*) total_content FROM netflix
WHERE country = 'India'
GROUP BY release_year
ORDER BY total_content DESC
LIMIT 5;

-- Lista de documentales

WITH contentGenre AS (
	SELECT show_id, unnest(string_to_array(listed_in, ', ')) AS genre FROM netflix
)

SELECT n.* FROM netflix AS n
INNER JOIN contentGenre AS cg ON n.show_id = cg.show_id
WHERE cg.genre = 'Documentaries';

-- Contenido sin director

SELECT * FROM netflix
WHERE director IS NULL;

-- Películas en las que aparece el actor Salman Khan en los últimos 15 años

WITH contentCasts AS (
	SELECT show_id, unnest(string_to_array(casts, ', ')) AS actors FROM netflix
)

SELECT n.* FROM netflix AS n
INNER JOIN contentCasts AS cc ON n.show_id = cc.show_id
WHERE cc.actors = 'Salman Khan' AND n.release_year > extract(year from current_date) - 15;

-- Top 10 actores que han aparecido en más películas de la India

SELECT unnest(string_to_array(casts, ', ')) AS actors, count(*) AS total_movies
FROM netflix
WHERE country = 'India' AND type = 'Movie'
GROUP BY actors
ORDER BY total_movies DESC
LIMIT 10;

/*
Categorizar contenido como bueno y malo si contiene las palabras 'kill' y 'violence',
contar cuantos items hay de cada tipo
*/

WITH contentCategory AS (
	SELECT show_id,
		CASE
			WHEN description ILIKE '%kill%' OR description ILIKE '%violence%' THEN 'Bad'
			ELSE 'Good'
		END AS category
	FROM netflix
)

SELECT category, count(*) FROM contentCategory 
GROUP BY category;