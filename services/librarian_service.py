from db_config import get_connection

def add_book_copy(isbn, copy_num, condition, branch_id):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            """INSERT INTO BookCopy (isbn, copy_num, `condition`, availability, branch_id)
            VALUES (%s, %s, %s, 'available', %s)""",
            (isbn, copy_num, condition, branch_id)
        )
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in add_book_copy: {e}")

def add_equipment(type):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("INSERT INTO Equipment (type) VALUES (%s)", (type,))
        conn.commit()
        new_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return new_id
    except Exception as e:
        print(f"Error in add_equipment: {e}")
        return None

def assign_equipment(room_id, equip_id):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            "INSERT INTO HasEquip (room_id, equip_id) VALUES (%s, %s)",
            (room_id, equip_id)
        )
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in assign_equipment: {e}")

def create_fine(txn_id, amount):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            "INSERT INTO Fine (txn_id, amount) VALUES (%s, %s)",
            (txn_id, amount)
        )
        conn.commit()
        new_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return new_id
    except Exception as e:
        print(f"Error in create_fine: {e}")
        return None

def get_all_fines():
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM Fine")
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_all_fines: {e}")
        return []
