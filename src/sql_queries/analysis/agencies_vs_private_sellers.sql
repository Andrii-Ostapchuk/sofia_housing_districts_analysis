/*
Shows median and average 1-bedroom apartment prices for rent and sale by agencies and private sellers.
*/

SELECT
    'rent' AS transaction_type,
    'private seller' AS seller_type,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_eur) AS median_price_eur,
    ROUND(AVG(price_eur)) AS average_price_eur
FROM sofia_for_rent_scraped
WHERE listing_type = '1 bedroom' AND agency IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')

UNION ALL

SELECT
    'rent' AS transaction_type,
    'agencies' AS seller_type,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_eur) AS median_price_eur,
    ROUND(AVG(price_eur)) AS average_price_eur
FROM sofia_for_rent_scraped
WHERE listing_type = '1 bedroom' AND agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')


UNION ALL


SELECT
    'sale' AS transaction_type,
    'private seller' AS seller_type,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_eur) AS median_price_eur,
    ROUND(AVG(price_eur)) AS average_price_eur
FROM sofia_for_sale_scraped
WHERE listing_type = '1 bedroom' AND agency IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')

UNION ALL

SELECT
    'sale' AS transaction_type,
    'agencies' AS seller_type,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_eur) AS median_price_eur,
    ROUND(AVG(price_eur)) AS average_price_eur
FROM sofia_for_sale_scraped
WHERE listing_type = '1 bedroom' AND agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')