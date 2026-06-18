from db_config import get_connection

def get_all_books():
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM Book")
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_all_books: {e}")
        return []

def get_book_by_isbn(isbn):
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute("SELECT * FROM Book WHERE isbn = %s", (isbn,))
        result = cursor.fetchone()
        cursor.close()
        conn.close()
        return result
    except Exception as e:
        print(f"Error in get_book_by_isbn: {e}")
        return None

def add_book(isbn, title, pub_year, edition, language):
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(
            "INSERT INTO Book (isbn, title, pub_year, edition, language) VALUES (%s, %s, %s, %s, %s)",
            (isbn, title, pub_year, edition, language)
        )
        conn.commit()
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"Error in add_book: {e}")
