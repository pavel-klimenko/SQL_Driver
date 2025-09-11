/* сгруппировано по фильмам, получаем кол-во проданных билетов по каждому фильму,
   среднюю, минимальную, максимальную цену
*/
SELECT
    films.title AS film_title,
    COUNT(tickets.id) AS amount_of_tickets,
    AVG(tickets.price) AS average_ticket_price,
    MAX(tickets.price) AS max_ticket_price,
    MIN(tickets.price) AS min_ticket_price
FROM tickets
         LEFT JOIN screenings ON tickets.screening_id = screenings.id
         LEFT JOIN films ON screenings.film_id = films.id
GROUP BY GROUPING SETS (
    (films.title),  -- группировка по названию фильма
    ()              -- агрегаты по всем фильмам (итого)
    );