/*
Shows numbers of ads for each listing type for rent and sale and their median prices.
*/

SELECT
    listing_type,
    'for sale' AS rent_or_sale,
    COUNT(*) AS cnt,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_eur) AS median_price_eur
FROM sofia_for_sale_scraped
GROUP BY listing_type

UNION ALL

SELECT
    listing_type,
    'for rent' AS rent_or_sale,
    COUNT(*) AS cnt,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY price_eur) AS median_price_eur
FROM sofia_for_rent_scraped
GROUP BY listing_type

ORDER BY listing_type, rent_or_sale DESC