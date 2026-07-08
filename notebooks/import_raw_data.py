import duckdb
import os

def import_raw_data():
    """
    Import all raw CSV files into the 'raw' schema of the DuckDB database.
    """
    # Paths
    db_path = os.path.join("data", "climate_analysis.duckdb")
    raw_data_dir = os.path.join("data", "raw")

    # Connect to the database
    conn = duckdb.connect(db_path)

    # Make sure the raw schema exists (safety check)
    conn.execute("CREATE SCHEMA IF NOT EXISTS raw;")

    # 1. Annual Temperature Anomalies Data
    temp_path = os.path.join(raw_data_dir, "annual_temperature_anomalies.csv")
    try:
        conn.execute(f"""
            CREATE OR REPLACE TABLE raw.annual_temperature_anomalies AS
            SELECT * FROM read_csv_auto('{temp_path}');
        """)
        print("raw.annual_temperature_anomalies imported successfully.")
    except Exception as e:
        print(f"Failed to import temperature anomalies data: {e}")

    # 2. OWID Annual CO2 Emissions
    owid_path = os.path.join(raw_data_dir, "owid_annual_co2_emissions.csv")
    try:
        conn.execute(f"""
            CREATE OR REPLACE TABLE raw.owid_annual_co2_emissions AS
            SELECT * FROM read_csv_auto('{owid_path}');
        """)
        print("raw.owid_annual_co2_emissions imported successfully.")
    except Exception as e:
        print(f"Failed to import OWID CO2 data: {e}")

    # 3. OWID Renewable Energy Data
    energy_path = os.path.join(raw_data_dir, "renewable_energy_raw.csv")
    try:
        conn.execute(f"""
            CREATE OR REPLACE TABLE raw.renewable_energy_raw AS
            SELECT * FROM read_csv_auto('{energy_path}');
        """)
        print("raw.renewable_energy_raw imported successfully.")
    except Exception as e:
        print(f"Failed to import renewable energy data: {e}")
    # 4. OWID Country Classification Data 
    classif_path = os.path.join(raw_data_dir, "country_classification_raw.csv")
    try:
        conn.execute(f"""
            CREATE OR REPLACE TABLE raw.country_classification_raw AS
            SELECT * FROM read_csv_auto('{classif_path}');
        """)
        print("raw.country_classification_raw imported successfully.")
    except Exception as e:
        print(f"Failed to import country classification data: {e}")

    # Close the connection
    conn.close()
    print("\nAll raw data import tasks completed.")

if __name__ == "__main__":
    import_raw_data()