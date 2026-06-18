from flask import Blueprint, request
from services.borrow_service import (
    get_all_borrows, get_borrow_by_id,
    create_borrow, update_borrow_status,
    get_overdue_borrows, get_members_most_borrows
)
from utils.response_helper import success, error

borrow_bp = Blueprint('borrow', __name__, url_prefix='/borrows')

@borrow_bp.route('/', methods=['GET'])
def list_borrows():
    return success(get_all_borrows())

@borrow_bp.route('/<int:txn_id>', methods=['GET'])
def get_borrow(txn_id):
    borrow = get_borrow_by_id(txn_id)
    if not borrow:
        return error("Borrow not found", 404)
    return success(borrow)

@borrow_bp.route('/', methods=['POST'])
def new_borrow():
    data = request.get_json()
    required = ['member_id', 'isbn', 'copy_num', 'borrow_date', 'due_date']
    if not data or not all(k in data for k in required):
        return error("Missing required fields")
    new_id = create_borrow(
        data['member_id'], data['isbn'], data['copy_num'],
        data['borrow_date'], data['due_date'],
        data.get('librarian_id')
    )
    if not new_id:
        return error("Book copy is not available", 400)
    return success({"txn_id": new_id}, "Borrow created", 201)

@borrow_bp.route('/<int:txn_id>', methods=['PUT'])
def update_borrow(txn_id):
    data = request.get_json()
    if not data or 'status' not in data:
        return error("status is required")
    update_borrow_status(txn_id, data['status'], data.get('return_date'))
    return success(message="Borrow updated")

@borrow_bp.route('/overdue', methods=['GET'])
def overdue():
    return success(get_overdue_borrows())

@borrow_bp.route('/top-members', methods=['GET'])
def top_members():
    return success(get_members_most_borrows())