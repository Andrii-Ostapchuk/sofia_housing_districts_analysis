CREATE VIEW bronze.prices_v AS
    WITH neighborhood_prices AS (
        SELECT sale.location_standardized,
            PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY rent.price_eur) AS median_rent_price_eur,
            PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY sale.price_eur) AS median_sale_price_eur
        FROM bronze.sofia_for_rent_scraped rent
        JOIN bronze.sofia_for_sale_scraped sale ON sale.location_standardized = rent.location_standardized
        WHERE sale.price_eur IS NOT NULL
        GROUP BY sale.location_standardized
        HAVING COUNT(*) >= 5
    )
    SELECT 
        s.obns_lat AS district,
        ROUND((SUM(p.median_rent_price_eur * s.pct_of_district_normalized)
                / SUM(s.pct_of_district_normalized))::numeric) AS weighted_median_rent_price_eur,
        ROUND((SUM(p.median_sale_price_eur * s.pct_of_district_normalized)
                / SUM(s.pct_of_district_normalized))::numeric) AS weighted_median_sale_price_eur
    FROM bronze.neighborhood_share_in_districts AS s
    JOIN neighborhood_prices AS p ON p.location_standardized = s.kvname_latin_standardized
    GROUP BY s.obns_lat
    ORDER BY weighted_median_rent_price_eur DESC;
