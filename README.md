# Library Room and Book Borrowing Management System

## Requirements

- Python 3.11
- MySQL 9.6
- Flask
- mysql-connector-python

## Setup

### 1. Install dependencies

```bash
pip install Flask mysql-connector-python
```

### 2. Setup MySQL Database

Open MySQL terminal:
```bash
mysql -u root -p
```

Run DDL and DML scripts:
```bash
mysql -u root -p < sql/ddl.sql
mysql -u root -p < sql/dml.sql
```

### 3. Configure database connection

Open `db_config.py` and set your MySQL password:
```python
def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="YOUR_PASSWORD",
        database="library_db"
    )
```

### 4. Run the Flask application

```bash
python app.py
```

The server will start at `http://127.0.0.1:5000`

---

## API Endpoints

### Members
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /members/ | List all members |
| GET | /members/<id> | Get member by ID |
| POST | /members/ | Add new member |
| PUT | /members/<id> | Update member |
| DELETE | /members/<id> | Delete member |

### Books
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /books/ | List all books |
| GET | /books/<isbn> | Get book by ISBN |
| POST | /books/ | Add new book |

### Borrow Transactions
| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | /borrows/ | List all transactions |
| GET | /borrows/<id> | Get transaction by ID |
| POST | /borrows/ | Create borrow transaction |
| PUT | /borrows/<id> | Update transaction status |
| GET | /borrows/overdue | List overdue borrowings |
| GET | /borrows/top-members | Members with most borrows |

### Study Rooms & Reservations
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | /rooms/ | Add study room |
| GET | /rooms/reservations | List all reservations |
| POST | /rooms/reservations | Create reservation |
| PUT | /rooms/reservations/<id> | Update reservation status |
| PUT | /rooms/reservations/<id>/cancel | Cancel reservation |

### Librarian
| Method | Endpoint | Description |
|--------|----------|-------------|
| POST | /librarian/copies | Add book copy |
| POST | /librarian/equipment | Add equipment |
| POST | /librarian/equipment/assign | Assign equipment to room |
| GET | /librarian/fines | List all fines |
| POST | /librarian/fines | Create fine |

---

## Testing Examples

```bash
# List all members
curl http://127.0.0.1:5000/members/

# Get member by ID
curl http://127.0.0.1:5000/members/1

# Add new member
curl -X POST http://127.0.0.1:5000/members/ \
  -H "Content-Type: application/json" \
  -d '{"name": "New Member"}'

# List all books
curl http://127.0.0.1:5000/books/

# Create borrow transaction
curl -X POST http://127.0.0.1:5000/borrows/ \
  -H "Content-Type: application/json" \
  -d '{"member_id": 1, "isbn": "978-0-13-468599-1", "copy_num": 1, "borrow_date": "2026-04-01", "due_date": "2026-04-15", "librarian_id": 8}'

# List overdue borrowings
curl http://127.0.0.1:5000/borrows/overdue

# List members with most borrows
curl http://127.0.0.1:5000/borrows/top-members

# Create room reservation
curl -X POST http://127.0.0.1:5000/rooms/reservations \
  -H "Content-Type: application/json" \
  -d '{"member_id": 1, "room_id": 1, "date": "2026-04-15", "start_time": "10:00", "end_time": "12:00"}'

# List all fines
curl http://127.0.0.1:5000/librarian/fines
```
