from db_config import get_connection

def get_all_borrows():
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM BorrowTxn")
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_all_borrows: {e}")
        return []

def get_borrow_by_id(txn_id):
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM BorrowTxn WHERE txn_id = %s", (txn_id,))
        result = cursor.fetchone()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_borrow_by_id: {e}")
        return None

def create_borrow(member_id, isbn, copy_num, borrow_date, due_date, librarian_id):
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute(
            "SELECT availability FROM BookCopy WHERE isbn=%s AND copy_num=%s",
            (isbn, copy_num)
        )
        copy = cursor.fetchone()
        if not copy or copy['availability'] != 'available':
            cursor.close()
            conn.close()
            return None
        cursor.execute(
            """INSERT INTO BorrowTxn
            (member_id, isbn, copy_num, borrow_date, due_date, status, librarian_id)
            VALUES (%s, %s, %s, %s, %s, 'active', %s)""",
            (member_id, isbn, copy_num, borrow_date, due_date, librarian_id)
        )
        cursor.execute(
            "UPDATE BookCopy SET availability='borrowed' WHERE isbn=%s AND copy_num=%s",
            (isbn, copy_num)
        )
        conn.commit()
        new_id = cursor.lastrowid
        cursor.close()
        conn.close()
        return new_id
    except Exception as e:
        print(f"Error in create_borrow: {e}")
        return None

def update_borrow_status(txn_id, status, return_date=None):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            "UPDATE BorrowTxn SET status=%s, return_date=%s WHERE txn_id=%s",
            (status, return_date, txn_id)
        )
        if status == 'returned':
            cursor.execute(
                "SELECT isbn, copy_num FROM BorrowTxn WHERE txn_id=%s", (txn_id,)
            )
            txn = cursor.fetchone()
            if txn:
                cursor.execute(
                    "UPDATE BookCopy SET availability='available' WHERE isbn=%s AND copy_num=%s",
                    (txn[0], txn[1])
                )
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in update_borrow_status: {e}")

def get_overdue_borrows():
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT * FROM BorrowTxn
            WHERE status='active' AND due_date < CURDATE()
        """)
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_overdue_borrows: {e}")
        return []

def get_members_most_borrows():
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("""
            SELECT m.member_id, m.name, COUNT(b.txn_id) as total_borrows
            FROM Member m
            JOIN BorrowTxn b ON m.member_id = b.member_id
            GROUP BY m.member_id, m.name
            ORDER BY total_borrows DESC
        """)
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_members_most_borrows: {e}")
        return []
