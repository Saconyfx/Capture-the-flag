from flask import Flask, render_template, make_response

app = Flask(__name__)

@app.route("/")
def index():
    response = make_response(render_template("index.html"))
    response.headers["X-Storage-Backend"] = "azurevaultctfstorage.blob.core.windows.net"
    response.headers["X-Container"]       = "vault-files"
    return response

if __name__ == "__main__":
    app.run(debug=False, host="0.0.0.0", port=5000)
