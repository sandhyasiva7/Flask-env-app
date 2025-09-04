from flask import Flask, jsonify
import os

app = Flask(__name__)

@app.route("/")
def show_env():
    # Get all environment variables as a dictionary
    env_vars = dict(os.environ)
    return jsonify(env_vars)

if __name__ == "__main__":
    # Run the app on port 5000, accessible from any host
    app.run(host="0.0.0.0", port=5000, debug=True)
