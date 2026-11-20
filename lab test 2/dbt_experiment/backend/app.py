import os
from flask import Flask, request, jsonify
from flask_cors import CORS
import mysql.connector
from datetime import datetime

app = Flask(__name__)
CORS(app)

db_config = {
    'host': os.getenv('DB_HOST', 'localhost'),
    'user': os.getenv('DB_USER', 'root'),
    'password': os.getenv('DB_PASSWORD', 'Shiv@23Tiger!Moon'),
    'database': os.getenv('DB_NAME', 'lab_db')
}

def get_db_connection():
    return mysql.connector.connect(**db_config)

@app.route('/api/inbox', methods=['GET'])
def get_inbox():
    try:
        conn = get_db_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM inbox ORDER BY sent DESC")
        messages = cursor.fetchall()
        return jsonify(messages)
    except Exception as e:
        import traceback
        traceback.print_exc()
        return jsonify({"error": str(e)}), 500
    finally:
        if 'conn' in locals() and conn.is_connected():
            cursor.close()
            conn.close()

@app.route('/api/inbox', methods=['POST'])
def add_message():
    data = request.json
    name = data.get('name')
    ibx = data.get('ibx')
    
    if not name or not ibx:
        return jsonify({"error": "Missing name or message"}), 400
        
    try:
        conn = get_db_connection()
        cursor = conn.cursor()
        query = "INSERT INTO inbox (name, ibx, sent) VALUES (%s, %s, %s)"
        cursor.execute(query, (name, ibx, datetime.now()))
        conn.commit()
        return jsonify({"message": "Message sent successfully"}), 201
    except Exception as e:
        return jsonify({"error": str(e)}), 500
    finally:
        if 'conn' in locals() and conn.is_connected():
            cursor.close()
            conn.close()

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
