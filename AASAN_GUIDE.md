# 🚀 eSahyogi - आसान गाइड (Easy Guide)

## 📋 पहले ये Install करो

### 1. Python Install करो
- **Download:** https://www.python.org/downloads/
- Install करते समय **"Add Python to PATH"** ✅ check करना mat bhoolna!
- Version: Python 3.8 या इससे ऊपर

### 2. MySQL Install करो
- **Download:** https://dev.mysql.com/downloads/installer/
- MySQL Community Server install करो
- Installation में **root password** set करो (याद रखना!)
- MySQL Workbench bhi install ho jayega (optional but helpful)

### 3. Visual C++ Build Tools Install करो (mysqlclient के लिए जरूरी)
- **Download:** https://visualstudio.microsoft.com/visual-cpp-build-tools/
- Install करो और "Desktop development with C++" select करो

---

## 🔧 Setup (पहली बार के लिए)

### Step 1: MySQL Database बनाओ

**Option A - MySQL Command Line से:**
```bash
mysql -u root -p
```
Password डालने के बाद:
```sql
CREATE DATABASE esahyogi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
exit;
```

**Option B - MySQL Workbench से:**
1. MySQL Workbench खोलो
2. `CREATE_DATABASE.sql` file को open करो
3. Execute (⚡ बिजली का icon) click करो

### Step 2: Password Check करो
`backend\.env` file खोलो और अपना MySQL password check करो:
```
MYSQL_USER=root
MYSQL_PASSWORD=Hrishabh@007    👈 ये अपना password डालो
MYSQL_DATABASE=esahyogi
MYSQL_HOST=localhost
MYSQL_PORT=3306
```

### Step 3: Setup चलाओ
**बस double-click करो:** `SETUP_EASY.bat`

ये automatically:
- ✅ Virtual environment बनाएगा
- ✅ सारे packages install करेगा
- ✅ Database tables बनाएगा
- ✅ Sample data डालेगा

---

## ▶️ Website चलाओ (हर बार)

**बस double-click करो:** `start.bat` या `START.bat`

Website खुल जाएगी: **http://127.0.0.1:8000**

### Stop करना है?
Terminal में `Ctrl + C` press करो

---

## 🌐 Website कैसे Use करें

### 1️⃣ Complaint File करो
- "File Complaint" button click करो
- Form भरो (सब fields जरूरी हैं)
- Submit करो
- **Tracking ID** मिलेगा - इसे save करो!

### 2️⃣ Complaint Track करो
- "Track Complaint" click करो
- अपना Tracking ID डालो
- Status देख सकते हो

### 3️⃣ Admin Panel (optional)
**URL:** http://127.0.0.1:8000/admin/

पहले superuser बनाना होगा:
```bash
cd backend
venv\Scripts\activate
python manage.py createsuperuser
```

---

## 🛠️ Common Problems और Solutions

### ❌ Problem: "Python not found"
**Solution:** 
- Python install करो: https://www.python.org/
- Installation में "Add to PATH" ✅ check करो
- Computer restart करो

### ❌ Problem: "Can't connect to MySQL"
**Solution:**
1. MySQL service running hai? Services.msc में check करो
2. `backend\.env` में password sahi hai?
3. MySQL port 3306 पर चल रहा है?

### ❌ Problem: "mysqlclient install failed"
**Solution:**
- Visual C++ Build Tools install करो
- Link: https://visualstudio.microsoft.com/visual-cpp-build-tools/
- फिर `SETUP_EASY.bat` फिर से चलाओ

### ❌ Problem: "अजीब characters दिख रहे हैं"
**Solution:**
- Terminal में `chcp 65001` run करो (UTF-8 enable करने के लिए)
- Browser में F5 press करके refresh करो
- अब scripts में already `chcp 65001` add कर दिया है

### ❌ Problem: "Database error"
**Solution:**
```bash
cd backend
venv\Scripts\activate
python manage.py makemigrations
python manage.py migrate
```

---

## 📂 Project Structure

```
New folder (2) - Copy/
│
├── backend/                  # Django backend
│   ├── venv/                # Virtual environment (auto-created)
│   ├── esahyogi/            # Main settings
│   ├── complaints/          # Complaint app
│   ├── manage.py            # Django management
│   ├── .env                 # Database password 👈 IMPORTANT
│   └── requirements.txt     # Python packages
│
├── public/                   # Frontend files
│   ├── index.html           # Main website
│   ├── js/                  # JavaScript files
│   └── css/                 # Styles
│
├── SETUP_EASY.bat           # 🔧 Setup script (पहली बार)
├── start.bat                # ▶️ Start server (हर बार)
├── CREATE_DATABASE.sql      # Database creation script
└── AASAN_GUIDE.md           # ये guide 📖
```

---

## 🎯 Quick Commands Reference

### Setup (पहली बार):
```
1. Double-click: SETUP_EASY.bat
```

### Start Server (हर बार):
```
2. Double-click: start.bat
3. Browser में जाओ: http://127.0.0.1:8000
```

### Manual Commands (अगर जरूरत हो):
```bash
# Virtual environment activate
cd backend
venv\Scripts\activate

# Migrations run करो
python manage.py makemigrations
python manage.py migrate

# Server चलाओ
python manage.py runserver 8000

# Superuser बनाओ
python manage.py createsuperuser
```

---

## 💡 Tips

1. **हर बार setup नहीं चलाना है** - बस पहली बार `SETUP_EASY.bat`
2. **Website चलाने के लिए** - `start.bat` double-click करो
3. **Tracking ID save करो** - बिना इसके complaint track नहीं कर सकते
4. **MySQL service running रखो** - नहीं तो database error आएगी
5. **Port 8000 free रखो** - कोई और app use न करे

---

## 📞 Help

अगर कोई problem आए:

1. ✅ सारे prerequisites install हैं? (Python, MySQL, Build Tools)
2. ✅ MySQL service चल रही है?
3. ✅ `backend\.env` में password sahi है?
4. ✅ Port 8000 किसी और app से occupied तो नहीं?

**Error message ko carefully पढ़ो** - usually wo problem बता देता है!

---

## ✨ Features

- 📝 Complaint filing system
- 🔍 Tracking system with unique ID
- 📊 Department-wise categorization
- 📱 Mobile responsive design
- 🌐 Multi-language support
- 🎨 Clean and modern UI
- 🔐 Secure file uploads
- 📈 Status tracking

---

**बस itna hi! अब enjoy करो website! 🎉**
