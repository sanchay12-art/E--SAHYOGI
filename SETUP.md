# eSahyogi – Django + MySQL Setup और Use (पूरी गाइड)

## क्या चल रहा है

- **Backend:** Django (Python)  
- **Database:** MySQL – सारा डेटा यहीं सेव होता है  
- **Website:** एक ही साइट – सब क्लिक काम करते हैं, डेटा MySQL में जाता है  
- **Gov-style:** Professional government-type citizen complaint portal  

---

## 1. जरूरी चीजें इंस्टॉल करें

### Python
- Python 3.10+ डाउनलोड करें: https://www.python.org/downloads/  
- इंस्टॉल करते समय **“Add Python to PATH”** चेक करें  

### MySQL
- MySQL पहले से इंस्टॉल होना चाहिए  
- MySQL Service चालू रखें (Windows: Services में MySQL, Mac/Linux: `sudo service mysql start`)  

---

## 2. MySQL में Database बनाएं

```bash
mysql -u root -p
```

MySQL में:

```sql
CREATE DATABASE esahyogi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
exit;
```

---

## 3. Django Backend Setup

### 3.1 Backend folder में जाएं

```bash
cd backend
```

### 3.2 Virtual environment (optional लेकिन अच्छा)

**Windows:**
```bash
python -m venv venv
venv\Scripts\activate
```

**Mac/Linux:**
```bash
python3 -m venv venv
source venv/bin/activate
```

### 3.3 Packages इंस्टॉल करें

```bash
pip install -r requirements.txt
```

### 3.4 Environment variables (MySQL password)

**Windows (CMD):**
```cmd
set MYSQL_PASSWORD=your_mysql_password
set MYSQL_USER=root
set MYSQL_DATABASE=esahyogi
```

**Windows (PowerShell):**
```powershell
$env:MYSQL_PASSWORD="your_mysql_password"
$env:MYSQL_USER="root"
$env:MYSQL_DATABASE="esahyogi"
```

**Mac/Linux:**
```bash
export MYSQL_PASSWORD=your_mysql_password
export MYSQL_USER=root
export MYSQL_DATABASE=esahyogi
```

`your_mysql_password` की जगह अपना MySQL root password लिखें।  

या **`backend/.env`** बनाकर (नाम सिर्फ .env हो) इसमें लिखें:

```
MYSQL_USER=root
MYSQL_PASSWORD=your_mysql_password
MYSQL_DATABASE=esahyogi
MYSQL_HOST=localhost
MYSQL_PORT=3306
```

फिर Django में .env load करने के लिए:

```bash
pip install python-dotenv
```

और `backend/esahyogi/settings.py` में सबसे ऊपर:

```python
import os
from pathlib import Path
from dotenv import load_dotenv
load_dotenv(BASE_DIR.parent / '.env')
load_dotenv(BASE_DIR / '.env')
```

या बिना .env के हर बार run करने से पहले CMD/PowerShell में `set MYSQL_PASSWORD=...` / `$env:MYSQL_PASSWORD="..."` चला लें।

### 3.5 Migrations और Tables बनाएं

```bash
python manage.py makemigrations
python manage.py migrate
```

### 3.6 Departments (seed) डालें

```bash
python manage.py seed
```

### 3.7 Admin user (optional – admin panel के लिए)

```bash
python manage.py createsuperuser
```

Username, email, password डालें। बाद में **http://127.0.0.1:8000/admin/** से login कर सकते हैं।

---

## 4. Website चलाना

### Option A: Root से (आसान)

प्रोजेक्ट के root folder में जाकर:

```bash
start.bat
```

(या `backend` folder में जाकर `run.bat` चलाएं।)

### Option B: Manual

```bash
cd backend
python manage.py runserver 8000
```

ब्राउज़र में खोलें:

**http://127.0.0.1:8000**

यही आपकी पूरी website है – सब पेज और बटन यहीं से चलेंगे।

---

## 5. Website कैसे Use करें

### File Complaint (शिकायत दर्ज करें)

1. होम पेज पर **“File Complaint”** या **“File New Complaint”** पर क्लिक करें।  
2. सारे फील्ड भरें:  
   - Name, Email, Phone (10 digits), State, City, PIN Code (6 digits), Area  
   - Complaint Title, Priority, Category, Department  
   - Description (जरूर भरें)  
   - अगर चाहें तो Photos/Audio/Video अपलोड करें (optional)  
   - CAPTCHA दर्ज करें  
3. **Submit Complaint** क्लिक करें।  
4. सब ठीक रहा तो एक **Tracking ID** (जैसे CMP-1234) दिखेगा – इसे नोट कर लें।  
5. डेटा **MySQL database** में सेव हो जाता है।  

### Track Complaint (शिकायत ट्रैक करें)

1. ऊपर **“Track Complaint”** या नेव में **“Track Status”** पर क्लिक करें।  
2. जो **Tracking ID** मिला था (जैसे CMP-1234) वह डालें।  
3. **Search** / Track बटन क्लिक करें।  
4. अगर ID सही है तो status और details **database से** दिखेंगी।  

### बाकी पेज

- **Home** – होम पेज  
- **Services** – सेवाएं  
- **About Us** – हमारे बारे में  
- **Our Team** – टीम  
- **Contact** – संपर्क  
- **Language** – हिन्दी / English / Hinglish  
- **Dark Mode** – थीम बदलने के लिए  

सब क्लिक काम करने चाहिए; डेटा वाला हिस्सा MySQL में जाता है।

---

## 6. Database कहाँ और कैसे use हो रहा है

- **Database name:** `esahyogi` (MySQL में जो बनाया था)  
- **Tables:**  
  - `complaints_complaint` – सारी शिकायतें (नाम, ईमेल, फोन, state, city, pincode, title, description, department, status, आदि)  
  - `complaints_department` – विभागों की लिस्ट  
  - `complaints_attachment` – अपलोड की गई फाइलों का रेकॉर्ड  
- **Admin panel:**  
  - **http://127.0.0.1:8000/admin/**  
  - यहाँ login करके complaints, departments सब देख/एडिट कर सकते हैं (createsuperuser करने के बाद)।  

---

## 7. Faltu Files – क्या हटाया / क्या रखा

- **Node (Express) server** वाला पुराना `server` folder अब use नहीं हो रहा – अगर चाहें तो पूरा `server` folder डिलीट कर सकते हैं।  
- **रखी हुई चीजें:**  
  - `public/` – पूरी website (index.html, js, locales)  
  - `backend/` – Django project (manage.py, esahyogi, complaints app)  
  - `README.md`, `SETUP.md`, `HOW_TO_RUN.md`, `start.bat`  

---

## 8. अगर Error आए

### “Can’t connect to MySQL”
- MySQL service चालू है या नहीं चेक करें।  
- `MYSQL_PASSWORD`, `MYSQL_USER`, `MYSQL_DATABASE` सही सेट हैं या नहीं देखें।  
- Database `esahyogi` बना हुआ है या नहीं चेक करें।  

### “No module named django” / “mysqlclient”
- `pip install -r requirements.txt` फिर से चलाएं।  
- जिस Python से चला रहे हो उसी का `pip` use हो रहा है यह देख लें (venv use कर रहे हैं तो पहले activate करें)।  

### “Complaint not found” ट्रैक करते समय
- Tracking ID बिल्कुल वैसा ही डालें जैसा दिखा था (जैसे CMP-1234)।  
- पहले एक नई complaint submit करके उसी ID से track करके टेस्ट करें।  

---

## Short Summary

| काम              | कैसे करें |
|------------------|-----------|
| Database बनाना   | MySQL में `CREATE DATABASE esahyogi;` |
| Backend setup    | `cd backend` → `pip install -r requirements.txt` → `python manage.py migrate` → `python manage.py seed` |
| चलाना            | `start.bat` या `cd backend` और `python manage.py runserver 8000` |
| खोलना            | ब्राउज़र में **http://127.0.0.1:8000** |
| शिकायत दर्ज      | File Complaint फॉर्म भरकर Submit → ID नोट करें |
| ट्रैक करना       | Track Complaint पेज पर वही ID डालकर Search |
| डेटा कहाँ        | MySQL की `esahyogi` database, tables: `complaints_*` |
| Admin            | http://127.0.0.1:8000/admin/ (createsuperuser के बाद) |

इसके बाद Django backend + MySQL full working रहेगा और पूरी website proper government-type professional तरीके से चलेगी।
