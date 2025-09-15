-- Клиент покупает билет
-- 1) списание денег со счета клиента (wallets - таблица с кошельками клинетов)
-- 2) создание билета (tickets)
-- 3) создание платежа (payments)





BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
    WITH wallet_check AS (
        SELECT cash FROM wallets WHERE client_id = 1 AND cash >= 30
    ),
    creating_new_ticket AS (
    INSERT INTO tickets(screening_id, client_id, line, place, price, date_of_purchase)
    SELECT 1, 1, 2, 23, 30, NOW()
    FROM wallet_check
             RETURNING id
    ),
    update_wallet AS (
    UPDATE wallets
    SET cash = cash - 30
    WHERE client_id = 1 AND EXISTS (SELECT 1 FROM wallet_check)
    )
    INSERT INTO payments (client_id, ticket_id, sum, datetime) SELECT 1, id, 30, NOW() FROM creating_new_ticket;
COMMIT