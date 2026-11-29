/*
Calculates top 10 agencies by their for-rent listing count.
*/

CREATE OR REPLACE VIEW top_agencies_rent_v AS (
    (
    SELECT 
        agency,
        COUNT(ad_id) AS ads_per_agency
    FROM sofia_for_rent_scraped
    WHERE agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')
    GROUP BY agency
    ORDER BY COUNT(ad_id) DESC
    LIMIT 10
    )

    UNION ALL

    SELECT
        'Other',
        COUNT(ad_id) - 
            (SELECT
                SUM(ads_per_agency)
            FROM 
            (
                SELECT 
                    agency,
                    COUNT(ad_id) AS ads_per_agency
                FROM sofia_for_rent_scraped
                WHERE agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')
                GROUP BY agency
                ORDER BY COUNT(ad_id) DESC
                LIMIT 10
            ))
    FROM sofia_for_rent_scraped
);


