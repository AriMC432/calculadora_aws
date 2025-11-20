from flask import Flask, request, jsonify

app = Flask(__name__)

@app.route('/resolver', methods=['POST'])
def resolver():
    data = request.json
    operacion = data.get("operacion")

    try:
        resultado = eval(operacion)
        return jsonify({"resultado": resultado})
    except:
        return jsonify({"error": "Operacion invalida"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
