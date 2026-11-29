/*
Creates a view with median 1-bedroom apartment prices and infrastructure measures for districts.
*/

CREATE OR REPLACE VIEW reporting_v AS (
    WITH rent_prices_cte AS (
        SELECT 
        district,
        weighted_median_rent_price_eur
    FROM rent_prices_districts_v
    WHERE listing_type = '1 bedroom'
    ),

    sale_prices_cte AS (
        SELECT 
        district,
        weighted_median_sale_price_eur
    FROM sale_prices_districts_v
    WHERE listing_type = '1 bedroom'
    )

    SELECT 
        da.obns_lat AS district,
        ROUND(1000000.0 * da.population_2021 / da.district_area_m2) AS residents_per_km2,
        rp.weighted_median_rent_price_eur AS median_rent_price_1_bedroom,
        sp.weighted_median_sale_price_eur AS median_sale_price_1_bedroom,
        ROUND(sp.weighted_median_sale_price_eur / rp.weighted_median_rent_price_eur) AS rent_payback_months,
        ROUND(1000.0 * da.school_count / da.population_2021, 2) AS schools_per_1000_residents,
        ROUND((1000000.0 * da.school_count / da.district_area_m2)::NUMERIC, 2) AS schools_per_1km2,
        ROUND(1000.0 * da.kindergarten_count / da.population_2021, 2) AS kindergartens_per_1000_residents,
        ROUND((1000000.0 * da.kindergarten_count / da.district_area_m2)::NUMERIC, 2) AS kindergartens_per_1km2,
        ROUND(1000.0 * da.parking_space_count / da.population_2021, 2) AS parking_spaces_per_1000_residents,
        ROUND((1000000.0 * da.parking_space_count / da.district_area_m2)::NUMERIC, 2) AS parking_spaces_per_1km2,
        ROUND(1000.0 * da.dissolved_public_transport_catchment_area_count / da.population_2021, 2) 
            AS accessible_public_transport_stops_per_1000_residents,
        ROUND((1000000.0 * da.dissolved_public_transport_catchment_area_count / da.district_area_m2)::NUMERIC, 2) 
            AS accessible_public_transport_stops_per_1km2,
        ROUND(1000.0 * da.healthcare_facility_count / da.population_2021, 2) AS healthcare_facilities_per_1000_residents,
        ROUND((1000000.0 * da.healthcare_facility_count / da.district_area_m2)::NUMERIC, 2) AS healthcare_facilities_per_1km2,
        park_800m_pct
    FROM districts_analysis AS da
    LEFT JOIN rent_prices_cte AS rp ON rp.district = da.obns_lat
    LEFT JOIN sale_prices_cte AS sp ON sp.district = da.obns_lat
);

SELECT *
FROM reporting_v
