"""
Module for variables and functions.v
"""

import pandas as pd
import geopandas as gpd
import cyrtranslit

# Gets the folder directory where urban data is located to avoid duplication
folder = r'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\data\sofia_data\urbandata_sofia_bg'


# Variables
districts = gpd.read_file(folder + r'\districts_26_nag_20170101.geojson')
neighborhoods = gpd.read_file(folder + r'\kvartali_26_sofpr_20190101.geojson')

kindergartens = gpd.read_file(folder + r'\dg_points_26_sofpr_20180808.geojson')
schools = gpd.read_file(folder + r'\uchilishta_points_26_sofpr_20180808.geojson')
parking_spaces = gpd.read_file(folder + r'\parkomesta_25_cgm_20200900.geojson')

parks_catchment_areas = gpd.read_file(folder + r'\parkove_400_800_1200_2000m_25_sofpr_20190000.geojson')
public_transport_catchment_areas = gpd.read_file(folder + r'\dostup_mgt_all_400_600_800m_overlap_20210300.geojson')

healthcare_facilities = gpd.read_file(folder + r'\zdravna_infr_ge_26_sofpl_20210000.geojson')

population = pd.read_csv(r'D:\Data Analysis\5_Projects\sofia_housing_districts_analysis\data\sofia_data\sofia_population_2011_2021.csv')


# Functions
def to_latin_bg(name):
    """
    Transcribes a bulgarian cyrillic name into latin.
    """
    name = cyrtranslit.to_latin(name, 'bg')
    return name.replace('Ă', 'A').replace('ă', 'a') # Removing special characters

def string_to_numeric(name):
    """
    Converts string values into numeric.
    """
    name = pd.to_numeric(
    name
    .astype(str)
    .str.replace('\xa0', '', regex=False)  # Remove non-breaking spaces
    .str.replace(' ', '', regex=False)     # Remove standard spaces
    .str.replace(',', '.', regex=False),   # Replace decimal commas with dots
    errors='coerce'                        # Turns 'On request' into NaN
)
    return name

