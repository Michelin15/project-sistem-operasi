import os
import pymysql
from flask import Flask, jsonify

app = Flask(__name__)

def get_db_connection():
    return pymysql.connect(
        host="127.0.0.1",
        user=os.getenv("DB_USER", "webapp_user"),
        password=os.getenv("DB_PASS", ""),
        database=os.getenv("DB_NAME", "webapp_db"),
        connect_timeout=2
    )

@app.route("/")
def index():
    return "<h1>Infrastruktur Multi-Tier Aktif & Terisolasi!</h1>"

@app.route("/health")
def health():
    try:
        conn = get_db_connection()
        with conn.cursor() as cursor:
            cursor.execute("SELECT 1")
        conn.close()
        return jsonify({"status": "healthy", "database": "connected"}), 200
    except Exception:
        return jsonify({"status": "unhealthy", "database": "unreachable"}), 503

if __name__ == "__main__":
    app.run(host="127.0.0.1", port=int(os.getenv("APP_PORT", 8000)))
