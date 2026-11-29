/*
Calculates median sale prices for each district taking into consideration the percentage of districts taken by neighborhoods, creates a view.
*/

CREATE OR REPLACE VIEW sale_prices_districts_v AS
    WITH neighborhood_prices AS (
        SELECT  
            sale.location_standardized,
            sale.listing_type,
            PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY sale.price_eur) AS median_sale_price_eur
        FROM sofia_for_sale_scraped AS sale
        GROUP BY sale.location_standardized, sale.listing_type
    )
    SELECT 
        s.obns_lat AS district,
        p.listing_type,
        ROUND((SUM(p.median_sale_price_eur * s.pct_of_district_normalized)
                / SUM(s.pct_of_district_normalized))::numeric) AS weighted_median_sale_price_eur
    FROM neighborhood_share_in_districts AS s
    LEFT JOIN neighborhood_prices AS p ON p.location_standardized = s.kvname_latin_standardized
    GROUP BY s.obns_lat, p.listing_type
    ORDER BY s.obns_lat DESC;






