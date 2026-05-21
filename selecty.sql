"""5. Postavte dotaz, který vybere všechny klienty (např. id_klient, jméno a příjmení) pro něž bude platit, že suma jistin všech jejich účtů na konci měsíce bude větší než číslo c."""

	SELECT
		c.client_id,
		c.first_name,
		c.second_name,
		SUM (b.jistina_amount) AS "Suma jistin"
	FROM client c
	JOIN account a 
        ON c.client_id = a.client_id
	JOIN balance b 
        ON a.acc_no = b.acc_no
	WHERE b.created_at = '2026-01-31'
	GROUP BY
        c.client_id,
        c.first_name,
        c.second_name
	HAVING "Suma jistin" > C;
	
"""6. Postavte dotaz, který zobrazí 10 klientů s maximální celkovou výší pohledávky (suma všech pohledávek klienta) k ultimu měsíce a tuto na konci řádku vždy zobrazte."""

	SELECT 
		c.client_id,
		c.full_name,
		SUM (b.balance_all) AS "Celkova vyse pohledavky"
	FROM client c
	JOIN account a
        ON c.client_id = a.client_id
	JOIN balance b 
        ON a.acc_no = b.acc_no
	WHERE b.created_at = '2026-01-31'
	GROUP BY
        c.client_id,
        c.full_name
	ORDER BY "Celkova vyse pohledavky" DESC
	LIMIT 10;
