from flask import Blueprint, request
from services.book_service import get_all_books, get_book_by_isbn, add_book
from utils.response_helper import success, error

book_bp = Blueprint('book', __name__, url_prefix='/books')

@book_bp.route('/', methods=['GET'])
def list_books():
    books = get_all_books()
    return success(books)

@book_bp.route('/<string:isbn>', methods=['GET'])
def get_book(isbn):
    book = get_book_by_isbn(isbn)
    if not book:
        return error("Book not found", 404)
    return success(book)

@book_bp.route('/', methods=['POST'])
def create_book():
    data = request.get_json()
    if not data or 'isbn' not in data or 'title' not in data:
        return error("isbn and title are required")
    add_book(
        data['isbn'],
        data['title'],
        data.get('pub_year'),
        data.get('edition'),
        data.get('language')
    )
    return success(message="Book created", status=201)