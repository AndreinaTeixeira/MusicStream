USE nombre_BBDD;

-- 1. ¿Cuál es el artista con más albums? 

-- 2. ¿Qué género es el más valorado?

-- 3. ¿En qué año se lanzaron más álbumes?

-- 4. ¿Cuál es la canción mejor valorada? 

-- 5. ¿Cuál es el artista con más valoración?

-- 6. ¿Cuál es el album más valorado de los años pares de mi selección?

-- 7. ¿Qué país tiene más artistas? (ordenar por popularidad)

-- 8. ¿Qué artista estuvo más tiempo y cuántos albums tiene?  
                     
-- 9. ¿Cuántas canciones y artistas tenemos en nuestra BBDD? 

-- 10. Ranking géneros con más oyentes y reproducciones de mayor a menor.

-- 11. Top 5 de artistas más y  escuchados de cada genero y su biografía y artistas similares.

-- 12. Top 10 canciones canciones mas escuchadas 



use db_music_stream

-- 1. ¿Cuál es el artista con más popularidad y a qué género pertenece? 
-- Tomando listeners (seguidores) como medida de popularidad(listeners y playcount colocan a Coldplay de primero)

SELECT a.artist_name, s.genre
FROM songs s
INNER JOIN artist a USING(id_artist)
WHERE id_artist = (
    SELECT id_artist
    FROM artist
    ORDER BY listeners DESC
    LIMIT 1
);

-- 2. ¿En qué año se lanzaron más canciones, 2020 o 2021?

SELECT release_year, COUNT(id_song) AS total_songs
FROM songs
GROUP BY release_year
ORDER BY total_songs DESC
LIMIT 1;

-- 3. ¿Cuántas canciones y artistas tenemos en nuestra BBDD? 

SELECT COUNT(DISTINCT s.id_song) AS total_songs,
       COUNT(DISTINCT a.id_artist) AS total_artists
FROM songs s
JOIN artist a USING(id_artist);

-- 4. Ranking géneros con más oyentes y reproducciones de mayor a menor.

SELECT genre, SUM(listeners) AS total_listeners, SUM(playcount) AS total_playcount
FROM artist
INNER JOIN songs USING(id_artist)
GROUP BY genre
ORDER BY total_listeners DESC;

-- 5. Top 5 de artistas más escuchados de cada género y su biografía y artistas similares.

SELECT 
    a.artist_name,
    s.genre,
    a.listeners AS total_listeners,
    a.biography,
    GROUP_CONCAT(DISTINCT sa.similar_artist SEPARATOR ', ') AS similar_artists
FROM artist a
INNER JOIN songs s ON a.id_artist = s.id_artist
LEFT JOIN similar_artists sa ON sa.id_primary_artist = a.id_artist
WHERE
    (
        SELECT COUNT(DISTINCT a2.id_artist)
        FROM artist a2
        INNER JOIN songs s2 ON a2.id_artist = s2.id_artist
        WHERE s2.genre = s.genre AND a2.listeners > a.listeners
    ) < 5
GROUP BY a.artist_name, s.genre, a.listeners, a.biography
ORDER BY s.genre, a.listeners DESC;

-- 6. ¿Qué canciones tienen distintas versiones en la BBDD y en qué géneros aparecen?

SELECT
    song_name,
    GROUP_CONCAT(DISTINCT genre SEPARATOR ', ') AS genre
FROM songs
GROUP BY song_name
HAVING COUNT(DISTINCT genre) > 1;

-- 7. ¿Qué artista tiene más canciones en la BBDD?

SELECT
    artist_name,
    COUNT(id_song) AS total_songs
FROM artist
INNER JOIN songs USING(id_artist)
GROUP BY artist_name
HAVING total_songs >1
ORDER BY total_songs DESC
LIMIT 1;

                            