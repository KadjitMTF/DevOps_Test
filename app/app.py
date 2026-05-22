from flask import Flask, request

app = Flask(__name__)


@app.route("/")
def show_x_forwarded_for():
    x_forwarded_for = request.headers.get("X-Forwarded-For", "Не указан")

    return f"""
    <h2>Информация о клиенте:</h2>
    <ul>
        <li><strong>X-Forwarded-For:</strong> {x_forwarded_for}</li>
    </ul>
    """


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
