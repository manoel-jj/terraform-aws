from flask import Flask, make_response

app = Flask(__name__)

@app.route("/")
def hello():
    response = make_response("Backend funcionando com Docker + ECS 🚀", 200)
    response.headers["Access-Control-Allow-Origin"] = "*"
    response.headers["Access-Control-Allow-Methods"] = "GET, OPTIONS"
    response.headers["Access-Control-Allow-Headers"] = "*"
    return response

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)