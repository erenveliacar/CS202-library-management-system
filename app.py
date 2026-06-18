from flask import Flask
from api.member_routes import member_bp
from api.book_routes import book_bp
from api.borrow_routes import borrow_bp
from api.room_routes import room_bp
from api.librarian_routes import librarian_bp

app = Flask(__name__)

app.register_blueprint(member_bp)
app.register_blueprint(book_bp)
app.register_blueprint(borrow_bp)
app.register_blueprint(room_bp)
app.register_blueprint(librarian_bp)

if __name__ == "__main__":
    app.run(debug=True)