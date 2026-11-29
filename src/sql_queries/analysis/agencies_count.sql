/*
Counts agencies figuring in for-rent and for-sale ads.
*/

SELECT
    'for rent' AS listing_type,
    COUNT(DISTINCT agency) AS agency_count
FROM sofia_for_rent_scraped
WHERE agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')

UNION ALL

SELECT
    'for sale' AS listing_type,
    COUNT(DISTINCT agency) AS agency_count
FROM sofia_for_sale_scraped
WHERE agency NOT IN ('Private seller', 'Prywatny sprzedawca', 'Vendeur particulier', 'Приватни продавац', 'Soukromý prodejce', 'Yksityinen myyjä', 'Приватний продавець', 'Ιδιωτικός πωλητής', 'Privat selger', 'Vânzător privat', 'Venditore privato', 'Particuliere verkoper', 'Privat sælger', 'Privat säljare', 'Vendedor particular', 'Privát eladó', 'Частно лице', 'Vendedor privado', 'Частный продавец', 'Özel satıcı')