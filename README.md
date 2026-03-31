# eSahyogi - नागरिक शिकायत पोर्टल

**भारत सरकार | डिजिटल इंडिया पहल**

एक आधुनिक, बहुभाषी नागरिक शिकायत प्रबंधन प्रणाली। नागरिक आसानी से शिकायतें दर्ज कर सकते हैं, उन्हें ट्रैक कर सकते हैं और सरकारी विभागों के साथ जुड़ सकते हैं।

## 🌟 मुख्य विशेषताएं

### 📱 नागरिक के लिए
- **आसान शिकायत दर्ज करना**: सरल फॉर्म के साथ शिकायत दर्ज करें
- **रियल-टाइम ट्रैकिंग**: अपनी शिकायत की स्थिति लाइव देखें
- **मल्टी-लैंग्वेज सपोर्ट**: हिन्दी और अंग्रेजी में उपलब्ध
- **फोटो/वीडियो अपलोड**: सबूत के लिए मीडिया फाइलें अपलोड करें
- **एनोनिमस रिपोर्टिंग**: गुमनाम रूप से शिकायत दर्ज करें
- **मोबाइल फ्रेंडली**: सभी डिवाइस पर काम करता है

### 🏛️ सरकारी विभाग के लिए
- **डैशबोर्ड**: सभी शिकायतों का एक नज़र में अवलोकन
- **कैटेगरी फ़िल्टरिंग**: विभिन्न श्रेणियों के आधार पर शिकायतें देखें
- **प्रायोरिटी मैनेजमेंट**: महत्वपूर्ण शिकायतों को प्राथमिकता दें
- **स्टेटस अपडेट**: नागरिकों को स्थिति की जानकारी दें
- **एनालिटिक्स**: विस्तृत रिपोर्ट और आंकड़े

### 🔐 सुरक्षा
- JWT Authentication
- Data Encryption
- Secure File Upload
- Rate Limiting
- CORS Protection

## 🚀 तुरंत शुरू करें

### आवश्यकताएं
- Node.js (v16 या उससे ऊपर)
- npm या yarn

### इंस्टॉलेशन

1. **Dependencies Install करें**
   ```bash
   cd server
   npm install
   ```

2. **Environment Variables सेट करें**
   
   `server/.env` फाइल में निम्नलिखित जोड़ें:
   ```env
   PORT=5050
   NODE_ENV=development
   JWT_SECRET=your-secret-key-here
   FRONTEND_URL=http://localhost:5050
   
   # File Upload Settings
   MAX_FILE_SIZE=10485760
   UPLOAD_PATH=./uploads
   
   # Rate Limiting
   RATE_LIMIT_WINDOW_MS=900000
   RATE_LIMIT_MAX_REQUESTS=100
   ```

3. **Server चालू करें**
   
   **Windows पर:**
   ```bash
   start.bat
   ```
   
   **Manual:**
   ```bash
   cd server
   npm run dev
   ```

4. **ब्राउज़र में खोलें**
   ```
   http://localhost:5050
   ```

## 📁 प्रोजेक्ट स्ट्रक्चर

```
eSahyogi/
├── public/                    # Frontend files
│   ├── index.html            # Main HTML file (esahyogi-complete)
│   ├── locales/              # Translation files
│   │   ├── hi.json          # Hindi translations
│   │   └── en.json          # English translations
│   ├── js/                   # JavaScript files
│   │   └── i18n.js          # Multilanguage support
│   ├── css/                  # Stylesheets
│   └── assets/               # Images, icons, etc.
│
├── server/                    # Backend server
│   ├── server.js             # Main server file
│   ├── package.json          # Dependencies
│   ├── .env                  # Environment variables
│   ├── data/                 # JSON data storage
│   ├── uploads/              # Uploaded files
│   └── prisma/               # Database schema (optional)
│
├── start.bat                  # Quick start script
└── README.md                  # This file
```

## 🌐 भाषा समर्थन

यह सिस्टम निम्नलिखित भाषाओं में उपलब्ध है:

- 🇮🇳 **हिन्दी** (डिफ़ॉल्ट)
- 🇬🇧 **English**

### भाषा बदलने के लिए:
- हेडर में भाषा चयनकर्ता (Language Selector) का उपयोग करें
- भाषा स्वचालित रूप से localStorage में सहेजी जाती है

## 🎯 उपयोग गाइड

### शिकायत दर्ज करना

1. होम पेज पर "शिकायत दर्ज करें" बटन क्लिक करें
2. आवश्यक जानकारी भरें:
   - नाम, ईमेल, फ़ोन नंबर
   - शिकायत की श्रेणी (सड़क, बिजली, पानी, आदि)
   - विवरण
   - स्थान
3. फोटो/वीडियो अपलोड करें (वैकल्पिक)
4. "सबमिट" करें
5. शिकायत ID नोट करें

### शिकायत ट्रैक करना

1. "ट्रैक करें" पेज पर जाएं
2. अपनी शिकायत ID दर्ज करें
3. वर्तमान स्थिति और अपडेट देखें

### Admin लॉगिन

- Email: `admin@esahyogi.gov.in`
- Password: `admin123`

## 🛠️ तकनीकी स्टैक

### Frontend
- HTML5, CSS3, JavaScript (Vanilla)
- Responsive Design
- Progressive Web App (PWA) ready
- i18n (Internationalization)

### Backend
- Node.js + Express.js
- JWT Authentication
- Multer (File Upload)
- Prisma ORM (Optional)
- Socket.io (Real-time updates)
- RESTful API

### Security
- Helmet.js
- CORS
- Rate Limiting
- Input Validation
- File Type Checking

## 📊 API Endpoints

### Public Endpoints
```
GET  /api/languages              - Get available languages
GET  /api/translations/:lang     - Get translations
GET  /api/complaints             - Get all complaints
GET  /api/complaints/:id         - Get complaint by ID
POST /api/complaints             - Create new complaint
```

### Protected Endpoints
```
POST /api/auth/login             - Admin login
PUT  /api/complaints/:id         - Update complaint
DELETE /api/complaints/:id       - Delete complaint
GET  /api/dashboard/stats        - Get statistics
```

## 🔧 विकास

### Development Mode
```bash
cd server
npm run dev
```

### Production Mode
```bash
cd server
npm start
```

### API Documentation
Server चलने के बाद Swagger docs यहां उपलब्ध होंगे:
```
http://localhost:5050/api-docs
```

## 📝 लाइसेंस

© 2025 eSahyogi - भारत सरकार। सर्वाधिकार सुरक्षित।

## 💡 समर्थन

### तकनीकी सहायता
- Email: support@esahyogi.gov.in
- Phone: 1800-XXX-XXXX

---

Made with ❤️ for भारत 🇮🇳
