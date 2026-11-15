CREATE SCHEMA IF NOT EXISTS bronze;


-- =============================================================================
-- 1. bronze.districts_analysis   (24 rows, one per district)
-- =============================================================================
DROP TABLE IF EXISTS bronze.districts_analysis;

CREATE TABLE bronze.districts_analysis (
    district_id                                      INTEGER,
    obns_cyr                                         VARCHAR(15),              -- district name in Cyrillic
    obns_lat                                         VARCHAR(15),              -- district name in Latin letters
    district_area_m2                                 DOUBLE PRECISION,  -- area in square meters
    population_2021                                  INTEGER,
    school_count                                     INTEGER,
    kindergarten_count                               INTEGER,
    parking_space_count                              INTEGER,
    dissolved_public_transport_catchment_area_count  INTEGER,           -- number of public transport stops reaching the district
    healthcare_facility_count                        NUMERIC(10,2),     -- can have decimals (border facilities are shared)
    park_800m_covered_area                           DOUBLE PRECISION,  -- m2 within 800 m of a park
    park_800m_pct                                    NUMERIC(5,2),      -- same, in % of the district
    park_2000m_covered_area                          DOUBLE PRECISION,  -- m2 within 2000 m of a park
    park_2000m_pct                                   NUMERIC(5,2)       -- same, in % of the district
);


-- =============================================================================
-- 2. bronze.neighborhoods_analysis   (286 rows, one per neighborhood)
-- =============================================================================
DROP TABLE IF EXISTS bronze.neighborhoods_analysis;

CREATE TABLE bronze.neighborhoods_analysis (
    object_id                                         INTEGER,
    kvname                                            VARCHAR(30),              -- original neighborhood name
    kvname_latin_standardized                         VARCHAR(50),              -- clean Latin name (empty in 1 row, see notes)
    neighborhood_area_m2                              DOUBLE PRECISION,
    neighborhood_population_estimated                 NUMERIC(12,2),     -- an estimate, not a real count
    school_count                                      INTEGER,
    kindergarten_count                                INTEGER,
    parking_space_count                               INTEGER,
    dissolved_public_transport_catchment_area_count   INTEGER,
    neighborhood_healthcare_facility_count_estimated  NUMERIC(10,2),     -- an estimate, not a real count
    park_800m_covered_area                            DOUBLE PRECISION,
    park_800m_pct                                     NUMERIC(5,2),
    park_2000m_covered_area                           DOUBLE PRECISION,
    park_2000m_pct                                    NUMERIC(5,2)
);


-- =============================================================================
-- 3. bronze.sofia_for_rent_scraped   (10,462 rows, one per scraped listing)
-- =============================================================================
DROP TABLE IF EXISTS bronze.sofia_for_rent_scraped;

CREATE TABLE bronze.sofia_for_rent_scraped (
    url                    TEXT,
    ad_id                  BIGINT,           -- NOT unique: some listings were scraped twice
    listing_type           VARCHAR(12),             -- Studio, 1 bedroom, House, ...
    location               VARCHAR(40),             -- location text as shown on the website
    location_standardized  VARCHAR(40),             -- cleaned name made in district_mapping.ipynb
    price_eur              NUMERIC(12,2),
    area_sqm               INTEGER,
    price_per_sqm_eur      NUMERIC(12,2),
    floor                  SMALLINT,             
    central_heating        VARCHAR(15),             -- YES / NO / LOCAL HEATING / INSTALLING / -
    gas                    VARCHAR(5),             -- YES / NO / -
    description_bulgarian  TEXT,             -- long text, has line breaks
    features               TEXT,             -- a list written as JSON text, e.g. ["Furnished", "Lift"]
    views                  INTEGER,
    saves                  INTEGER,
    ad_published_date      DATE,             
    agency                 TEXT,
    date_scraped           TIMESTAMP         -- date and time of scraping, e.g. 2026-09-25 13:41:10
);


-- =============================================================================
-- 4. bronze.sofia_for_sale_scraped   (24,714 rows, one per scraped listing)
--    Same as the rent table, plus construction_type and construction_year.
-- =============================================================================
DROP TABLE IF EXISTS bronze.sofia_for_sale_scraped;

CREATE TABLE bronze.sofia_for_sale_scraped (
    url                    TEXT,
    ad_id                  BIGINT,           -- NOT unique: some listings were scraped twice
    listing_type           VARCHAR(12),
    location               VARCHAR(40),
    location_standardized  VARCHAR(40),
    price_eur              NUMERIC(12,2),
    area_sqm               INTEGER,
    price_per_sqm_eur      NUMERIC(12,2),
    floor                  SMALLINT,             -- empty in every row for now, so TEXT is the safe type
    central_heating        VARCHAR(15),
    gas                    VARCHAR(5),
    construction_type      VARCHAR(30),             -- Brick, Panel, ...
    construction_year      INTEGER,     -- the file contains "1970.0", which a whole-number type would reject
    description_bulgarian  TEXT,
    features               TEXT,
    views                  INTEGER,
    saves                  INTEGER,
    ad_published_date      DATE,             
    agency                 TEXT,
    date_scraped           TIMESTAMP
);


DROP TABLE IF EXISTS bronze.neighborhood_share_in_districts;

CREATE TABLE bronze.neighborhood_share_in_districts (
    kvname_latin_standardized  VARCHAR(50),
    obns_lat                   VARCHAR(15),
    pct_of_district            NUMERIC,
    pct_of_district_normalized NUMERIC
);