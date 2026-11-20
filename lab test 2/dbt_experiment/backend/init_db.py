import os
import mysql.connector

def init_db():
    try:
        db = mysql.connector.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            user=os.getenv('DB_USER', 'root'),
            password=os.getenv('DB_PASSWORD', 'Shiv@23Tiger!Moon')
        )
        cursor = db.cursor()
        
        # Create database
        cursor.execute("CREATE DATABASE IF NOT EXISTS lab_db")
        cursor.execute("USE lab_db")
        
        # Create table inbox
        cursor.execute("""
            CREATE TABLE IF NOT EXISTS inbox (
                id INT AUTO_INCREMENT PRIMARY KEY,
                name VARCHAR(255) NOT NULL,
                ibx TEXT,
                sent TIMESTAMP DEFAULT CURRENT_TIMESTAMP
            )
        """)
        
        print("Database 'lab_db' and table 'inbox' initialized successfully.")
        db.commit()
    except mysql.connector.Error as err:
        print(f"Error: {err}")
    finally:
        if 'db' in locals() and db.is_connected():
            cursor.close()
            db.close()

if __name__ == "__main__":
    init_db()
