INSERT INTO halls (code, title) VALUES
('action_movies_hall', 'Зал боевиков'),
('love_movies_hall', 'Зал мелодрам'),
('comedy_movies_hall', 'Зал комедий');

INSERT INTO hall_line(hall_id, line_number, line_capacity) VALUES
((SELECT halls.id FROM halls WHERE id = 1 LIMIT 1), 1, 10),
((SELECT halls.id FROM halls WHERE id = 1 LIMIT 1), 2, 10),
((SELECT halls.id FROM halls WHERE id = 1 LIMIT 1), 3, 10);

INSERT INTO genres (code, title) VALUES ('action', 'Боевики'), ('love', 'Мелодрамы'), ('comedy', 'Комедии'), ('fantasy', 'Фентези');

-- creating films
INSERT INTO films(title, genre_id) VALUES ('Терминатор', (SELECT genres.id FROM genres WHERE code = 'action'));
INSERT INTO films(title, genre_id) VALUES ('Матрица', (SELECT genres.id FROM genres WHERE code = 'action'));
INSERT INTO films(title, genre_id) VALUES ('Властелин колец', (SELECT genres.id FROM genres WHERE code = 'fantasy'));

INSERT INTO clients (fio, phone) VALUES ('Лысенко Игорь Петрович', '+11121111111');
INSERT INTO clients (fio, phone) VALUES ('Георгиев Станислав Игоревич', '+33354111166');
INSERT INTO clients (fio, phone) VALUES ('Иригоров Павел Викторович', '+77754673266');


INSERT INTO screenings(hall_id, film_id, base_price, datetime) VALUES
       ((SELECT halls.id FROM halls ORDER BY random() LIMIT 1),
       (SELECT films.id FROM films ORDER BY random() LIMIT 1),
        CEILING(RANDOM() * 20),
        NOW() + interval '1 second');

INSERT INTO tickets(screening_id, client_id, line,place,price,date_of_purchase) VALUES
       ((SELECT screenings.id FROM screenings ORDER BY random() LIMIT 1),
         (SELECT clients.id FROM clients ORDER BY random() LIMIT 1),
    CEILING(RANDOM() * 3),
    CEILING(RANDOM() * 10),
    CEILING(RANDOM() * 20),
    NOW());