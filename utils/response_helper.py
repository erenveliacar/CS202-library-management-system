from flask import jsonify

def success(data=None, message="OK", status=200):
    return jsonify({
        "status": "success",
        "message": message,
        "data": data
    }), status

def error(message="Error", status=400):
    return jsonify({
        "status": "error",
        "message": message
    }), status