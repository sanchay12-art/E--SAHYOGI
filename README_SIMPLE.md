# 🚀 eSahyogi - Government Citizen Complaint Portal

A Django-based web application for managing citizen complaints with MySQL database.

---

## 📦 Quick Start (3 Steps)

### 1️⃣ Install Prerequisites
- **Python 3.8+** - https://www.python.org/ (✅ Check "Add to PATH")
- **MySQL 8.0+** - https://dev.mysql.com/downloads/
- **Visual C++ Build Tools** - https://visualstudio.microsoft.com/visual-cpp-build-tools/

### 2️⃣ Setup Database
```bash
mysql -u root -p
CREATE DATABASE esahyogi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
exit;
```
Or use `CREATE_DATABASE.sql` in MySQL Workbench.

Update `backend\.env` with your MySQL password:
```
MYSQL_PASSWORD=your_actual_password
```

### 3️⃣ Run Setup
Double-click **`SETUP_EASY.bat`** - it will:
- Create virtual environment
- Install all packages
- Setup database tables
- Load sample data

---

## ▶️ Running the Website

**Simply double-click:** `start.bat`

Then open: **http://127.0.0.1:8000**

To stop: Press `Ctrl + C` in the terminal

---

## 🛠️ Available Scripts

| Script | Purpose | When to Use |
|--------|---------|-------------|
| **SETUP_EASY.bat** | Complete setup | First time only |
| **start.bat** | Start server | Every time you want to run the site |
| **FIX_ISSUES.bat** | Fix common problems | If something breaks |
| **CLEANUP.bat** | Remove temp files | Clean up project |
| **CREATE_DATABASE.sql** | Create MySQL DB | Before setup |

---

## 📁 Project Structure

```
├── backend/                   # Django backend
│   ├── venv/                 # Virtual environment (auto-created)
│   ├── esahyogi/            # Main Django settings
│   │   ├── settings.py      # Configuration
│   │   └── urls.py          # URL routing
│   ├── complaints/          # Complaints app
│   │   ├── models.py        # Database models
│   │   ├── views.py         # API endpoints
│   │   └── urls.py          # App URLs
│   ├── .env                 # Database credentials ⚠️
│   ├── manage.py            # Django CLI
│   └── requirements.txt     # Python dependencies
│
├── public/                   # Frontend (HTML/CSS/JS)
│   ├── index.html           # Main website
│   ├── js/                  # JavaScript
│   └── locales/             # Translations
│
├── SETUP_EASY.bat           # 🔧 One-time setup
├── start.bat                # ▶️ Run server
├── FIX_ISSUES.bat           # 🛠️ Fix problems
├── CLEANUP.bat              # 🧹 Clean files
├── CREATE_DATABASE.sql      # 💾 DB creation
├── AASAN_GUIDE.md           # 📖 Hindi guide
└── README_SIMPLE.md         # 📄 This file
```

---

## 🌐 Using the Website

### File a Complaint
1. Click **"File Complaint"**
2. Fill all required fields
3. Upload supporting documents (optional)
4. Submit and **save your Tracking ID**

### Track a Complaint
1. Click **"Track Complaint"**
2. Enter your Tracking ID
3. View status and updates

### Admin Panel
Access: http://127.0.0.1:8000/admin/

First create a superuser:
```bash
cd backend
venv\Scripts\activate
python manage.py createsuperuser
```

---

## ❌ Troubleshooting

### Problem: "Python not found"
**Fix:**
- Install Python from https://www.python.org/
- Make sure "Add to PATH" is checked during installation
- Restart computer

### Problem: "MySQL connection failed"
**Fix:**
1. Check if MySQL service is running (services.msc)
2. Verify password in `backend\.env`
3. Ensure MySQL is on port 3306

### Problem: "mysqlclient won't install"
**Fix:**
- Install Visual C++ Build Tools
- Select "Desktop development with C++"
- Restart and run `SETUP_EASY.bat` again

### Problem: "Strange characters on website"
**Fix:**
- All scripts now use UTF-8 encoding (chcp 65001)
- Refresh browser (F5)
- Clear browser cache

### Problem: "Database error"
**Fix:**
```bash
cd backend
venv\Scripts\activate
python manage.py makemigrations
python manage.py migrate
```
Or run `FIX_ISSUES.bat`

### Problem: "Port 8000 already in use"
**Fix:**
```bash
# Kill process on port 8000 (Windows)
netstat -ano | findstr :8000
taskkill /PID <PID> /F
```

---

## 🔧 Manual Commands

If scripts don't work, use these commands:

### Setup
```bash
# Navigate to backend
cd backend

# Create virtual environment
python -m venv venv

# Activate it
venv\Scripts\activate

# Install packages
pip install -r requirements.txt

# Setup database
python manage.py makemigrations
python manage.py migrate
python manage.py seed

# Create admin user (optional)
python manage.py createsuperuser
```

### Run Server
```bash
cd backend
venv\Scripts\activate
python manage.py runserver 8000
```

---

## 🔐 Security Notes

- ⚠️ **Never commit `backend\.env` to Git** - contains password
- ⚠️ Change `SECRET_KEY` in production
- ⚠️ Set `DEBUG = False` in production
- ⚠️ Configure `ALLOWED_HOSTS` properly

---

## 📊 Database Schema

**Complaints Table:**
- Tracking ID (unique)
- Title, Description
- Category, Department
- Status (New, In Progress, Resolved, Closed)
- Priority (Low, Medium, High, Critical)
- Citizen details (Name, Email, Phone, Address)
- Supporting documents
- Timestamps

---

## 🎯 Features

✅ User-friendly complaint filing  
✅ Unique tracking ID generation  
✅ Department categorization  
✅ Priority levels  
✅ File upload support  
✅ Status tracking  
✅ Mobile responsive design  
✅ Multi-language support (Hindi/English)  
✅ Admin panel  
✅ UTF-8 support (Indian languages)  

---

## 🔄 Workflow

1. **Citizen** files complaint → Gets Tracking ID
2. **System** stores in MySQL database
3. **Admin** can view/update via admin panel
4. **Citizen** tracks using Tracking ID
5. **Status** updates automatically

---

## 💡 Tips

1. **First time?** → Run `SETUP_EASY.bat`
2. **Every time?** → Just run `start.bat`
3. **Something broke?** → Try `FIX_ISSUES.bat`
4. **Project messy?** → Run `CLEANUP.bat`
5. **Keep MySQL service running** when using the site
6. **Save Tracking IDs** - no way to recover without it

---

## 📞 Support

For issues:
1. Check `AASAN_GUIDE.md` for detailed Hindi instructions
2. Read error messages carefully
3. Try `FIX_ISSUES.bat`
4. Check if all prerequisites are installed
5. Verify MySQL is running

---

## 🚀 Production Deployment

For production:
1. Set `DEBUG = False` in settings.py
2. Configure proper `SECRET_KEY`
3. Set up `ALLOWED_HOSTS`
4. Use a production WSGI server (Gunicorn/uWSGI)
5. Set up Nginx/Apache as reverse proxy
6. Enable HTTPS
7. Regular backups of MySQL database

---

## 📝 License

Government of India Digital Initiative Project

---

**Happy Coding! 🎉**

For Hindi guide, see: `AASAN_GUIDE.md`
