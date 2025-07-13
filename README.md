
🎧 Proyecto MusicStream 
Descripción General
Stream Music es un proyecto de análisis de datos musicales cuyo objetivo es extraer información proveniente la APIs Spotify y last.fm para explorar el comportamiento de los oyentes, tendencias de géneros musicales, artistas y canciones entre 2020 y 2022. 
Este proyecto se divide en cuatro fases principales: extracción de datos, modelado de base de datos, análisis mediante SQL y visualización de resultados.
________________________________________

Fase 1: Extracción de Datos
En esta fase se lleva a cabo la recopilación de información desde fuentes externas:
•  API de Spotify: Se extrae información relevante sobre artistas, canciones, géneros musicales, tipo(canción o álbum), nombre de la canción, año de lanzamiento, etc.
•  API de Last FM: Se obtiene información complementaria como biografías de artistas, popularidad y estadisticas de reproducción, artistas similares, etc.
• Almacenamiento: Los datos recopilados son procesados y almacenados en archivos .csv estructurados, que servirán como fuente para la posterior carga en base de datos.
________________________________________

Fase 2: Modelado de Base de Datos
Esta fase comprende la modelización y carga de los datos:
• Diseño del modelo relacional: Se definen las entidades principales (artistas, canciones, géneros, años, etc.) y sus relaciones.
• Creación de la base de datos: Implementación del modelo en un motor de bases de datos en lenguaje pyton.
• Carga de datos: Inserción de los datos provenientes de los archivos .csv en las tablas correspondientes mediante lenguaje pyton.
________________________________________

Fase 3: Análisis de Datos (Consultas SQL)
El objetivo de esta fase es extraer conocimiento útil a partir de los datos almacenados. Se desarrollaron diversas consultas para responder preguntas generales y específicas del comportamiento musical:
Consultas Generales:
1. ¿Cuál es el artista con más albums?.

2. ¿Qué género es el más valorado?.

3. ¿En qué año se lanzaron más álbumes?.

4. ¿Cuál es la canción mejor valorada?. 

5. ¿Cuál es el artista con más valoración?.

6. ¿Cuál es el album más valorado de los años pares de mi selección?.

7. ¿Qué país tiene más artistas? (ordenar por popularidad).

8. ¿Qué artista estuvo más tiempo y cuántos albums tiene?.  
                     
9. ¿Cuántas canciones y artistas tenemos en nuestra BBDD?. 

10. Ranking géneros con más oyentes y reproducciones de mayor a menor.

11. Top 5 de artistas más y  escuchados de cada genero y su biografía y artistas similares.

12. Top 10 canciones canciones mas escuchadas. 

________________________________________

Fase 4: Presentación Visual (Demo)
La última fase consiste en una presentación visual de los resultados obtenidos, creada en unas diapositivas, donde se resumen los hallazgos más relevantes mediante un diagrama, tablas y visualizaciones de imagenes que facilitan la comprensión del análisis realizado.
________________________________________

Tecnologías Utilizadas
•	Python para la conexión y consumo de APIs (Spotify, Last FM).
•	Pandas y CSV para procesamiento y almacenamiento temporal.
•	MySQL paramodelado relacional y consultas.
•	SQL para extracción de información.
•	Powerpoint para la presentación visual.

________________________________________

Estructura del repositorio
da-project-promo-54-modulo-2-team-2
├── .gitignore
├── README.md
├── artists.csv
├── artists_data.csv
├── extraccion_spotify_english.ipynb
├── similar_artist_data.csv
├── songs.csv
________________________________________

Autoras
•	Julia
•	Andreina
•	Marta
•	Maria del Mar
•	Estefanía Moreno Delmo
________________________________________

Estado del proyecto
•	En proceso

________________________________________

Capturas de pantalla.

________________________________________

