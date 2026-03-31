# eSahyogi - How to Run

Project ab Django backend ke saath database support use karta hai. Local development ke liye SQLite default hai, aur MySQL optional hai.

## Quick Start (SQLite)

1. `backend` folder me jaayein:
   ```bash
   cd backend
   ```

2. Example env copy karein:
   ```bash
   copy .env.example .env
   ```

3. Packages install karein:
   ```bash
   pip install -r requirements.txt
   ```

4. Database migrate aur seed karein:
   ```bash
   python manage.py migrate
   python manage.py seed
   ```

5. Server start karein:
   ```bash
   python manage.py runserver 8000
   ```

6. Browser me kholein:
   ```
   http://127.0.0.1:8000
   ```

## MySQL Configuration

1. MySQL me database banayein:
   ```sql
   CREATE DATABASE esahyogi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   ```

2. `backend/.env` me yeh values set karein:
   ```env
   DB_ENGINE=mysql
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_DATABASE=esahyogi
   MYSQL_USER=root
   MYSQL_PASSWORD=your_password
   ```

3. Fir migrations aur seed dobara run karein:
   ```bash
   python manage.py migrate
   python manage.py seed
   ```

## Data Kahan Save Hoga

- SQLite mode: `backend/db.sqlite3`
- MySQL mode: database `esahyogi`
- Media uploads: `backend/media/`

## Useful Commands

```bash
python manage.py createsuperuser
python manage.py runserver 8000
python manage.py seed
```

Admin panel: `http://127.0.0.1:8000/admin/`
