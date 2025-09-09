/* LEFT JOIN и RIGHT JOIN */;
SELECT films.title, genres.title as genre, screenings.datetime
FROM films
LEFT JOIN genres ON films.genre_id = genres.id
RIGHT JOIN screenings ON films.id = screenings.film_id; /* RIGHT отсекает данные из films, т.е. screening только 1  */


-- Cross Join или перекрестное соединение создает набор строк,
-- где каждая строка из одной таблицы соединяется с каждой строкой из второй таблицы
-- Т.е. К каждому залу (halls) привязываются все жанры (genres)
SELECT halls.title as holl, genres.title as genre FROM halls CROSS JOIN genres;