import pyodbc

def getConnection():
    # Connection string for SQL Server Express
    connection_string = (
        'Driver={ODBC Driver 17 for SQL Server};'
        'Server=localhost\\SQLEXPRESS;'
        'Database=Northwind;'
        'Trusted_Connection=yes;'
    )
    return pyodbc.connect(connection_string)
#----------------------------------------------------

def getData(sql):
    try:
        conn = getConnection()
        cursor = conn.cursor()
        
        cursor.execute(sql)

        for row in cursor.fetchall():
            for item in row:
                print(f"{str(item):20}", end=' | ')
            print()
        
    except pyodbc.Error as e:
        print(f"Database error: {e}")
    finally:
        cursor.close()
        conn.close()
#----------------------------------------------------

if __name__ == "__main__":
    # sql = 'SELECT customerID, contactName,City, country FROM Customers'
    # getData(sql)

    sql='''SELECT 
                employeeID, 
                lastName, 
                firstName 
            FROM Employees'''
    getData(sql)