from flask import Blueprint, request
from services.librarian_service import (
    add_book_copy, add_equipment,
    assign_equipment, create_fine, get_all_fines
)
from utils.response_helper import success, error

librarian_bp = Blueprint('librarian', __name__, url_prefix='/librarian')

@librarian_bp.route('/copies', methods=['POST'])
def new_copy():
    data = request.get_json()
    required = ['isbn', 'copy_num', 'branch_id']
    if not data or not all(k in data for k in required):
        return error("Missing required fields")
    add_book_copy(
        data['isbn'], data['copy_num'],
        data.get('condition', 'Good'), data['branch_id']
    )
    return success(message="Book copy added", status=201)

@librarian_bp.route('/equipment', methods=['POST'])
def new_equipment():
    data = request.get_json()
    if not data or 'type' not in data:
        return error("type is required")
    new_id = add_equipment(data['type'])
    return success({"equip_id": new_id}, "Equipment added", 201)

@librarian_bp.route('/equipment/assign', methods=['POST'])
def assign():
    data = request.get_json()
    if not data or 'room_id' not in data or 'equip_id' not in data:
        return error("room_id and equip_id are required")
    assign_equipment(data['room_id'], data['equip_id'])
    return success(message="Equipment assigned")

@librarian_bp.route('/fines', methods=['GET'])
def list_fines():
    return success(get_all_fines())

@librarian_bp.route('/fines', methods=['POST'])
def new_fine():
    data = request.get_json()
    if not data or 'txn_id' not in data or 'amount' not in data:
        return error("txn_id and amount are required")
    new_id = create_fine(data['txn_id'], data['amount'])
    return success({"fine_id": new_id}, "Fine created", 201)