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
    
   
    cursor.execute('SELECT customerID, contactName,City, country FROM Customers')
    for row in cursor.fetchall():
        for col in row:
            print(f"{str(col):20}", end=' | ')
        print()
    
except pyodbc.Error as e:
    print(f"Database error: {e}")
finally:
    cursor.close()
    conn.close()