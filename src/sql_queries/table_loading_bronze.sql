TRUNCATE TABLE bronze.districts_analysis;

COPY bronze.districts_analysis
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\districts_analysis.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);


TRUNCATE TABLE bronze.neighborhoods_analysis;

COPY bronze.neighborhoods_analysis
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\neighborhoods_analysis.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);


TRUNCATE TABLE bronze.sofia_for_rent_scraped;

COPY bronze.sofia_for_rent_scraped
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\sofia_for_rent_scraped_standardized_locations.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);
    

TRUNCATE TABLE bronze.sofia_for_sale_scraped;

COPY bronze.sofia_for_sale_scraped
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\sofia_for_sale_scraped_standardized_locations.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);
    

TRUNCATE TABLE bronze.neighborhood_share_in_districts;

COPY bronze.neighborhood_share_in_districts
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\neighborhoods_share_in_districts.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);