import pyodbc

# Connection string for SQL Server Express
connection_string = (
    'Driver={ODBC Driver 17 for SQL Server};'
    'Server=localhost\\SQLEXPRESS;'
    'Database=Northwind;'
    'Trusted_Connection=yes;'
)

try:
    # Connect to the database
    conn = pyodbc.connect(connection_string)
    cursor = conn.cursor()
    
    # Query the Customers table
    cursor.execute('SELECT customerID, contactName,City, country FROM Customers')
    
    # Fetch and display results
    # columns = [description[0] for description in cursor.description]
    # for column in columns:
    #     print(f"{column:20}", end=' | ')
    # print("\n" + "-" * 90)
    
    for row in cursor.fetchall():
        for item in row:
            print(f"{str(item):20}", end=' | ')
        print()
    
except pyodbc.Error as e:
    print(f"Database error: {e}")
finally:
    cursor.close()
    conn.close()