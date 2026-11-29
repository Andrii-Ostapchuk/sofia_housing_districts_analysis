/*
Calculates median rent prices for each district taking into consideration the percentage of districts taken by neighborhoods, creates a view.
*/


CREATE OR REPLACE VIEW rent_prices_districts_v AS
    WITH neighborhood_prices AS (
        SELECT  
            rent.location_standardized,
            rent.listing_type,
            PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY rent.price_eur) AS median_rent_price_eur
        FROM sofia_for_rent_scraped AS rent
        GROUP BY rent.location_standardized, rent.listing_type
    )
    SELECT 
        s.obns_lat AS district,
        p.listing_type,
        ROUND((SUM(p.median_rent_price_eur * s.pct_of_district_normalized)
                / SUM(s.pct_of_district_normalized))::numeric) AS weighted_median_rent_price_eur
    FROM neighborhood_share_in_districts AS s
    LEFT JOIN neighborhood_prices AS p ON p.location_standardized = s.kvname_latin_standardized
    GROUP BY s.obns_lat, p.listing_type
    ORDER BY s.obns_lat DESC;

SELECT *
FROM rent_prices_districts_v;









