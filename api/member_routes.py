from flask import Blueprint, request
from services.member_service import (
    get_all_members, get_member_by_id,
    add_member, update_member, delete_member
)
from utils.response_helper import success, error

member_bp = Blueprint('member', __name__, url_prefix='/members')

@member_bp.route('/', methods=['GET'])
def list_members():
    members = get_all_members()
    return success(members)

@member_bp.route('/<int:member_id>', methods=['GET'])
def get_member(member_id):
    member = get_member_by_id(member_id)
    if not member:
        return error("Member not found", 404)
    return success(member)

@member_bp.route('/', methods=['POST'])
def create_member():
    data = request.get_json()
    if not data or 'name' not in data:
        return error("name is required")
    new_id = add_member(data['name'])
    return success({"member_id": new_id}, "Member created", 201)

@member_bp.route('/<int:member_id>', methods=['PUT'])
def edit_member(member_id):
    data = request.get_json()
    if not data or 'name' not in data:
        return error("name is required")
    update_member(member_id, data['name'])
    return success(message="Member updated")

@member_bp.route('/<int:member_id>', methods=['DELETE'])
def remove_member(member_id):
    delete_member(member_id)
    return success(message="Member deleted")