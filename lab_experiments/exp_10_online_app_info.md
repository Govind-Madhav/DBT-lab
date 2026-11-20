# Experiment 10: Online Application (Python + MySQL)

1. **Install library**: `pip install mysql-connector-python`
2. **Setup**: Start MySQL (e.g., using Docker).
3. **Application (`online_app.py`)**:
```python
import mysql.connector
try:
    db = mysql.connector.connect(host="localhost", user="root", password="password", database="lab_db")
    cur = db.cursor()
    cur.execute("CREATE TABLE IF NOT EXISTS students (id INT PRIMARY KEY AUTO_INCREMENT, name VARCHAR(20))")
    cur.execute("INSERT INTO students (name) VALUES ('Alice')")
    db.commit()
    cur.execute("SELECT * FROM students")
    for r in cur.fetchall(): print(r)
except Exception as e: print(e)
finally: 
    if 'db' in locals(): db.close()
```
4. **Run**: `python lab_experiments/online_app.py`


