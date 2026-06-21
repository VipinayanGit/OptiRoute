from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/battery')
def battery():
    return jsonify({
        "soc": 62,
        "battery_capacity": 40,
        "voltage": 350,
        "current": 18
    })

app.run(host="0.0.0.0", port=5000)

