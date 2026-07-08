import duckdb
import os
def setup_database():
    """
    Create the DuckDB database file and the essential schemas (raw, staging, analytics).
    """
    # Build the database path using os.path.join for cross-platform compatibility
    db_path=os.path.join("data", "climate_analysis.duckdb")
    # Connect to the database (creates the file if it doesn't exist)
    conn=duckdb.connect(db_path)
    # Create the three schemas if they don't already exist
    conn.execute("CREATE SCHEMA IF NOT EXISTS raw;")
    conn.execute("CREATE SCHEMA IF NOT EXISTS staging;")
    conn.execute("CREATE SCHEMA IF NOT EXISTS analytics;")
    print(f"Database and layers created successfully in: {db_path}")
    print("Available layers: raw, staging, analytics")
    # Close the connection
    conn.close()
if __name__ =="__main__":
    setup_database()
