"""
Tugas 12 - Aplikasi Flask sederhana untuk dideploy ke platform PaaS.
"""

import os
import datetime
from flask import Flask, jsonify

app = Flask(__name__)

NAMA_KELOMPOK = "Kelompok Jus Cihuy"


@app.route("/")
def index():
    # TODO 1: kembalikan response yang menampilkan NAMA_KELOMPOK dan
    # waktu server saat ini (datetime.datetime.now()).
    now = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    return(
        f"<h1>FoodGo - {NAMA_KELOMPOK}</h1>"
        f"<p>Waktu Server: {now}</p>"
        f"<p>Cek status: <a href='/health'>/health</a></p>"
    )
    return f"TODO: tampilkan info kelompok - {NAMA_KELOMPOK}"


@app.route("/health")
def health():
    return jsonify({
        "status": "ok", 
        "timestamp": datetime.datetime.now().isoformat()
    })


if __name__ == "__main__":
    # Platform PaaS umumnya menyediakan PORT lewat environment variable.
    port = int(os.environ.get("PORT", 5000))
    app.run(host="0.0.0.0", port=port)
