# eSahyogi – पूरा Setup Step by Step (Website चलाने के लिए)

नीचे दिए गए स्टेप्स **ऊपर से नीचे** क्रम से करें। एक स्टेप पूरा होने के बाद अगला करें।

---

## Step 1: Python और MySQL चेक करें

### Python
- **खोलें:** Command Prompt (Win+R → `cmd` → Enter)
- टाइप करें: `python --version`
- अगर "Python 3.10" या उससे ऊपर दिखे तो ठीक है।
- अगर error आए तो Python इंस्टॉल करें: https://www.python.org/downloads/  
  इंस्टॉल करते समय **"Add Python to PATH"** जरूर चेक करें।

### MySQL
- MySQL पहले से इंस्टॉल होना चाहिए।
- **चेक करें:** MySQL Service चालू है या नहीं  
  (Windows: `services.msc` खोलें → "MySQL" ढूंढें → Status "Running" हो)

---

## Step 2: MySQL में Database बनाएं

1. Command Prompt खोलें।
2. टाइप करें:
   ```cmd
   mysql -u root -p
   ```
3. Enter दबाने के बाद **MySQL का password** डालें (जो आपने MySQL इंस्टॉल करते समय रखा था)।
4. अंदर आने के बाद ये दो लाइनें टाइप करें (एक-एक करके Enter दबाएं):
   ```sql
   CREATE DATABASE esahyogi CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
   exit;
   ```
5. अब आप फिर से CMD में होंगे। Database बन चुका है।

---

## Step 3: Backend के लिए .env फाइल बनाएं

1. प्रोजेक्ट फोल्डर में जाएं जहाँ **backend** फोल्डर है।
2. **backend** फोल्डर के अंदर जाएं।
3. वहाँ **नई फाइल** बनाएं नाम: **`.env`** (बिना किसी और extension के)  
   (अगर पहले से `.env.example` दिखे तो उसकी कॉपी बनाकर नाम `.env` रख सकते हैं।)
4. `.env` फाइल को नोटपैड से खोलें और अंदर **बस ये लाइनें** डालें (अपना MySQL password लिखें):

   ```text
   MYSQL_USER=root
   MYSQL_PASSWORD=आपका_MySQL_पासवर्ड
   MYSQL_DATABASE=esahyogi
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   ```

   **जहाँ लिखा है "आपका_MySQL_पासवर्ड"** – वहाँ वही पासवर्ड लिखें जो Step 2 में MySQL login करते समय डाला था।  
   फाइल सेव करें और बंद करें।

---

## Step 4: Backend में Packages इंस्टॉल करें

1. Command Prompt खोलें।
2. प्रोजेक्ट के **backend** फोल्डर में जाएं।  
   उदाहरण (अपना path लगाएं):
   ```cmd
   cd "C:\Users\hrish\Downloads\Desktop\Projects\New folder (2) - Copy\backend"
   ```
3. नीचे दिया कमांड चलाएं (एक बार में एक लाइन):

   ```cmd
   pip install -r requirements.txt
   ```

   जब तक सब पैकेज इंस्टॉल न हो जाएं तब तक इंतजार करें। अगर कोई error आए तो उसका पूरा मैसेज कॉपी करके रख लें।

---

## Step 5: Database Tables बनाएं (Migrations)

**अभी भी `backend` फोल्डर में ही रहें।** नीचे दो कमांड एक-एक करके चलाएं:

```cmd
python manage.py makemigrations
```

फिर:

```cmd
python manage.py migrate
```

हर कमांड के बाद "OK" / "Applying" जैसा मैसेज दिखे तो ठीक है।

---

## Step 6: Departments की डेटा भरें (Seed)

**अभी भी `backend` फोल्डर में।** ये कमांड चलाएं:

```cmd
python manage.py seed
```

"Created X departments" जैसा मैसेज आना चाहिए।

---

## Step 7: Website चलाएं

**अभी भी `backend` फोल्डर में।** ये कमांड चलाएं:

```cmd
python manage.py runserver 8000
```

जब "Starting development server at http://127.0.0.1:8000/" दिखे तो:

1. ब्राउज़र खोलें (Chrome / Edge आदि)।
2. एड्रेस बार में टाइप करें: **http://127.0.0.1:8000**
3. Enter दबाएं।

अब आपकी **पूरी website** खुल जानी चाहिए।  
- Home, File Complaint, Track Complaint, Services, About, Contact सब क्लिक करके चेक करें।  
- एक बार **File Complaint** से एक शिकायत दर्ज करें और जो **Tracking ID** मिले उससे **Track Complaint** में ट्रैक करें।  
- डेटा MySQL में सेव हो रहा होगा।

---

## अगली बार सिर्फ Website चलाना हो तो

1. Command Prompt खोलें।
2. `backend` फोल्डर में जाएं:
   ```cmd
   cd "C:\Users\hrish\Downloads\Desktop\Projects\New folder (2) - Copy\backend"
   ```
3. चलाएं:
   ```cmd
   python manage.py runserver 8000
   ```
4. ब्राउज़र में खोलें: **http://127.0.0.1:8000**

या प्रोजेक्ट फोल्डर (जहाँ `backend` और `public` दिखते हैं) में **start.bat** डबल-क्लिक करें। वह खुद `backend` में जाकर server चला देगा।

---

## अगर Error आए

| Error | क्या करें |
|-------|-----------|
| `python` नहीं मिलता | Python इंस्टॉल करें और "Add to PATH" चेक करें। |
| MySQL connect नहीं हो रहा | MySQL service चालू करें। `.env` में `MYSQL_PASSWORD` सही लिखें। |
| `pip install` में error | पहले चलाएं: `python -m pip install --upgrade pip` फिर दोबारा `pip install -r requirements.txt`। |
| `No module named 'MySQLdb'` | `pip install mysqlclient` चलाएं। (Windows पर कभी-कभी wheel/installer से इंस्टॉल करना पड़ता है।) |
| पेज खुलता नहीं | ब्राउज़र में सिर्फ `http://127.0.0.1:8000` लिखें, बिना किसी आगे का path। |

---

## Short Checklist (एक नजर में)

- [ ] Python 3.10+ इंस्टॉल, PATH में है  
- [ ] MySQL इंस्टॉल, service Running  
- [ ] MySQL में `esahyogi` database बनाया  
- [ ] `backend` फोल्डर में `.env` बनाया, `MYSQL_PASSWORD` सही  
- [ ] `cd backend` → `pip install -r requirements.txt`  
- [ ] `python manage.py makemigrations` → `python manage.py migrate`  
- [ ] `python manage.py seed`  
- [ ] `python manage.py runserver 8000`  
- [ ] ब्राउज़र में http://127.0.0.1:8000 खोला  

इन सब के बाद website proper चलनी चाहिए। किसी स्टेप पर अटकें तो उस स्टेप का पूरा error मैसेज लिखकर पूछ सकते हैं।
