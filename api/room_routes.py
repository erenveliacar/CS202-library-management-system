from flask import Blueprint, request
from services.room_service import (
    add_room, get_all_reservations,
    create_reservation, update_reservation_status,
    cancel_reservation
)
from utils.response_helper import success, error

room_bp = Blueprint('room', __name__, url_prefix='/rooms')

@room_bp.route('/', methods=['POST'])
def new_room():
    data = request.get_json()
    if not data or 'capacity' not in data or 'branch_id' not in data:
        return error("capacity and branch_id are required")
    new_id = add_room(data['capacity'], data.get('room_type'), data['branch_id'])
    return success({"room_id": new_id}, "Room created", 201)

@room_bp.route('/reservations', methods=['GET'])
def list_reservations():
    return success(get_all_reservations())

@room_bp.route('/reservations', methods=['POST'])
def new_reservation():
    data = request.get_json()
    required = ['member_id', 'room_id', 'date', 'start_time', 'end_time']
    if not data or not all(k in data for k in required):
        return error("Missing required fields")
    new_id = create_reservation(
        data['member_id'], data['room_id'],
        data['date'], data['start_time'], data['end_time']
    )
    if not new_id:
        return error("Time conflict for this room", 400)
    return success({"res_id": new_id}, "Reservation created", 201)

@room_bp.route('/reservations/<int:res_id>', methods=['PUT'])
def update_reservation(res_id):
    data = request.get_json()
    if not data or 'status' not in data:
        return error("status is required")
    update_reservation_status(res_id, data['status'])
    return success(message="Reservation updated")

@room_bp.route('/reservations/<int:res_id>/cancel', methods=['PUT'])
def cancel(res_id):
    cancel_reservation(res_id)
    return success(message="Reservation cancelled")