
# 🎧 Proyecto MusicStream 

## Descripción General

Stream Music es un proyecto de análisis de datos musicales cuyo objetivo es extraer información proveniente la APIs Spotify y Last.fm para explorar el comportamiento de los oyentes, tendencias de géneros musicales, artistas y canciones entre 2020 y 2022. 
Este proyecto se divide en cuatro fases principales: extracción de datos, modelado de base de datos, análisis mediante SQL y visualización de resultados.

---

## Fase 1: Extracción de Datos

En esta fase se lleva a cabo la recopilación de información desde fuentes externas:

- API de Spotify: Se extrae información relevante sobre artistas, canciones, géneros musicales, tipo (canción o álbum), nombre de la canción, año de lanzamiento, etc.

- API de Last.fm: Se obtiene información complementaria como biografías de artistas, popularidad y estadisticas de reproducción, artistas similares, etc.

- Almacenamiento: Los datos recopilados son procesados y almacenados en archivos CSV estructurados, que servirán como fuente para la posterior carga en la base de datos.

---

## Fase 2: Modelado de Base de Datos

Esta fase comprende la modelización y carga de los datos:

- Diseño del modelo relacional: Se definen las entidades principales (artistas, canciones, géneros, años, etc.) y sus relaciones.

- Creación de la base de datos: Implementación del modelo en un motor de bases de datos en lenguaje Python.

- Carga de datos: Inserción de los datos provenientes de los archivos CSV en las tablas correspondientes usando lenguaje Python.

---

## Fase 3: Análisis de Datos (Consultas SQL)

El objetivo de esta fase es extraer conocimiento útil a partir de los datos almacenados. Se desarrollaron diversas consultas para responder preguntas generales y específicas del comportamiento musical:

### Consultas Generales:

1. ¿Cuál es el artista con más albums?

2. ¿Qué género es el más valorado?

3. ¿En qué año se lanzaron más álbumes?

4. ¿Cuál es la canción mejor valorada?

5. ¿Cuál es el artista con más valoración?

6. ¿Cuál es el album más valorado de los años pares de mi selección

7. ¿Qué país tiene más artistas? (ordenar por popularidad).

8. ¿Qué artista estuvo más tiempo y cuántos albums tiene?  
                     
9. ¿Cuántas canciones y artistas tenemos en nuestra BBDD?.

10. Ranking géneros con más oyentes y reproducciones de mayor a menor

11. Top 5 de artistas más y  escuchados de cada genero y su biografía y artistas similares

12. Top 10 canciones canciones mas escuchadas

---

## Fase 4: Presentación Visual (Demo)

La última fase consiste en una presentación visual de los resultados obtenidos, creada en unas diapositivas, donde se resumen los hallazgos más relevantes mediante un diagrama, tablas y visualizaciones de imagenes que facilitan la comprensión del análisis realizado.

---

## Tecnologías Utilizadas

- Jupyter Notebook y Visual Studio Code
- Python para la conexión y consumo de APIs (Spotify, Last FM).
- Librerias: Pandas y Requests, para extracción de datos de las APIs. CSV para procesamiento y almacenamiento temporal.
- MySQL para crear el modelo relacional y consultas.
- SQL para consulta de la base de datos, extraer y analizar la información.
- Powerpoint para la presentación visual (demo).

---

## Instrucciones de uso

1. Clona el repositorio
2. Ejecuta el archivo principal: `extraccion_spotidy_english.ipynb`
3. Sigue las instrucciones en el archivo para la extracción de datos y creación de los archivos CSV
4. Ejecuta el archivo secundario: `Prueba_estructura.ipynb` 
5. Sigue las instrucciones en el archivo para la creacióon de la BBDD
6. Abre MySQL Workbench para realizar las consultasgit style

---

## Estructura del repositorio

da-project-promo-54-modulo-2-team-2/
│
├── README.md
│
├── .gitignore
│
├── artists.csv
│
├── artists_data.csv
│
├── extraccion_spotify_english.ipynb
│
├── similar_artist_data.csv
│
└── songs.csv

---

## Autoras

- Julia
- Andreina
- Marta
- Maria del Mar
- Estefanía Moreno Delmo

---

## Estado del proyecto

- En proceso

---

## Capturas de pantalla

- En proceso

---