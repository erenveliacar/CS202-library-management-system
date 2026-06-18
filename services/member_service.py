from db_config import get_connection

def get_all_members():
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM Member")
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_all_members: {e}")
        return []

def get_member_by_id(member_id):
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM Member WHERE member_id = %s", (member_id,))
        result = cursor.fetchone()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_member_by_id: {e}")
        return None

def add_member(name):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("INSERT INTO Member (name) VALUES (%s)", (name,))
        conn.commit()
        new_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return new_id
    except Exception as e:
        print(f"Error in add_member: {e}")
        return None

def update_member(member_id, name):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("UPDATE Member SET name=%s WHERE member_id=%s", (name, member_id))
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in update_member: {e}")

def delete_member(member_id):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("DELETE FROM Member WHERE member_id=%s", (member_id,))
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in delete_member: {e}")
