/*
Gets a median listing count for agencies. NOT summed up between for-rent and for-sale listings.
*/

WITH listing_counts_by_agencies_union_cte AS (
    SELECT
        agency,
        COUNT(ad_id) AS listing_count
    FROM sofia_for_rent_scraped
    WHERE agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')
    GROUP BY agency

    UNION ALL

    SELECT
        agency,
        COUNT(ad_id) AS listing_count
    FROM sofia_for_sale_scraped
    WHERE agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')
    GROUP BY agency
)

SELECT 
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY listing_count) AS median_listing_count
FROM listing_counts_by_agencies_union_cte