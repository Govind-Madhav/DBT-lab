import mysql.connector

try:
    db = mysql.connector.connect(host="localhost", user="root", password="Shiv@23Tiger!Moon", database="lab_db")
    cur = db.cursor()
    
    cur.execute("DROP TABLE IF EXISTS students")
    cur.execute("CREATE TABLE students (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(20))")
    cur.execute("INSERT INTO students (name) VALUES ('Alice')")
    db.commit()
    
    cur.execute("SELECT * FROM students")
    for r in cur.fetchall(): print(r)

except Exception as e: print(e)
finally: 
    if 'db' in locals(): db.close()
