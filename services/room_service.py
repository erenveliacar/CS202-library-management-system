from db_config import get_connection

def add_room(capacity, room_type, branch_id):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            "INSERT INTO StudyRoom (capacity, room_type, branch_id) VALUES (%s, %s, %s)",
            (capacity, room_type, branch_id)
        )
        conn.commit()
        new_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return new_id
    except Exception as e:
        print(f"Error in add_room: {e}")
        return None

def get_all_reservations():
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM RoomReservation")
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        for row in result:
            if row.get('start_time') is not None:
                row['start_time'] = str(row['start_time'])
            if row.get('end_time') is not None:
                row['end_time'] = str(row['end_time'])
        return result
    except Exception as e:
        print(f"Error in get_all_reservations: {e}")
        return []

def create_reservation(member_id, room_id, date, start_time, end_time):
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT * FROM RoomReservation
            WHERE room_id = %s AND date = %s AND status = 'active'
            AND NOT (end_time <= %s OR start_time >= %s)
        """, (room_id, date, start_time, end_time))
        conflict = cursor.fetchone()
        if conflict:
            cursor.close()
            conn.close()
            return None
        cursor.execute(
            """INSERT INTO RoomReservation
            (member_id, room_id, date, start_time, end_time, status)
            VALUES (%s, %s, %s, %s, %s, 'active')""",
            (member_id, room_id, date, start_time, end_time)
        )
        conn.commit()
        new_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return new_id
    except Exception as e:
        print(f"Error in create_reservation: {e}")
        return None

def update_reservation_status(res_id, status):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            "UPDATE RoomReservation SET status=%s WHERE res_id=%s",
            (status, res_id)
        )
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in update_reservation_status: {e}")

def cancel_reservation(res_id):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            "UPDATE RoomReservation SET status='cancelled' WHERE res_id=%s",
            (res_id,)
        )
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in cancel_reservation: {e}")
