from flask import Flask, render_template
import mysql.connector

app = Flask(__name__)

# =========================
# DATABASE CONNECTION
# =========================

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Veda@240200060",
    database="RetailInventoryDB"
)

cursor = db.cursor()

# =========================
# HOME PAGE
# =========================

@app.route("/")
def home():

    query = """
    SELECT ProductID,
           ProductName,
           Price
    FROM Products
    """

    cursor.execute(query)

    products = cursor.fetchall()

    return render_template(
        "index.html",
        products=products
    )

# =========================
# RUN APP
# =========================

if __name__ == "__main__":
    app.run(debug=True)