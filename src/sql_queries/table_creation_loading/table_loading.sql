TRUNCATE TABLE districts_analysis;

COPY districts_analysis
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\districts_analysis.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);


TRUNCATE TABLE neighborhoods_analysis;

COPY neighborhoods_analysis
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\neighborhoods_analysis.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);


TRUNCATE TABLE sofia_for_rent_scraped;

COPY sofia_for_rent_scraped
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\sofia_for_rent_scraped_standardized_locations.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);
    

TRUNCATE TABLE sofia_for_sale_scraped;

COPY sofia_for_sale_scraped
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\sofia_for_sale_scraped_standardized_locations.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);
    

TRUNCATE TABLE neighborhood_share_in_districts;

COPY neighborhood_share_in_districts
FROM 'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\results\intermediate\neighborhoods_share_in_districts.csv'
WITH (
    FORMAT csv,
    HEADER true,
    DELIMITER ','
);