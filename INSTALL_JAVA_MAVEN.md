# 📥 دليل تثبيت Java و Maven - خطوة بخطوة

---

## 🎯 الطريقة الأسهل (Chocolatey) - مُوصى به!

### الخطوة 1: تثبيت Chocolatey
1. افتح **PowerShell كـ Administrator**:
   - اضغط `Win + X`
   - اختر "Windows PowerShell (Admin)" أو "Terminal (Admin)"

2. انسخ والصق هذا الأمر:
```powershell
Set-ExecutionPolicy Bypass -Scope Process -Force; [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072; iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
```

3. اضغط Enter وانتظر حتى ينتهي

4. أعد تشغيل PowerShell

### الخطوة 2: تثبيت Java و Maven
في PowerShell (Admin)، انسخ والصق:
```powershell
choco install openjdk17 maven -y
```

5. انتظر حتى ينتهي التثبيت (قد يأخذ 5-10 دقائق)

6. أعد تشغيل Terminal

7. تحقق من التثبيت:
```powershell
java -version
mvn -version
```

✅ **جاهز!** الآن شغّل `backend/QUICK_START.bat`

---

## 🔧 الطريقة اليدوية (بدون Chocolatey)

### 1️⃣ تثبيت Java 17

#### أ) تحميل Java:
1. افتح المتصفح واذهب إلى: **https://adoptium.net/**
2. اختر:
   - **Version:** 17 (LTS)
   - **Operating System:** Windows
   - **Architecture:** x64
3. اضغط **"Download JDK"**

#### ب) تثبيت Java:
1. شغّل الملف المحمّل (مثلاً: `OpenJDK17U-jdk_x64_windows_hotspot_17.0.9_9.msi`)
2. اضغط **Next**
3. اختر مسار التثبيت (اتركه افتراضي)
4. ✅ **مهم جداً:** تأكد من تحديد "Add to PATH"
5. اضغط **Install**
6. انتظر حتى ينتهي
7. اضغط **Close**

#### ج) التحقق:
1. افتح Terminal جديد
2. اكتب:
```bash
java -version
```
3. يجب أن ترى شيء مثل:
```
openjdk version "17.0.9" 2023-10-17
```

---

### 2️⃣ تثبيت Maven

#### أ) تحميل Maven:
1. افتح: **https://maven.apache.org/download.cgi**
2. تحت "Files" → "apache-maven-3.9.x"
3. حمّل: **apache-maven-3.9.x-bin.zip**
   (مثلاً: `apache-maven-3.9.5-bin.zip`)

#### ب) فك الضغط:
1. افتح الملف المحمّل
2. استخرج المجلد إلى: `C:\Program Files\Apache\`
3. يجب أن يكون المسار: `C:\Program Files\Apache\apache-maven-3.9.5`

#### ج) إضافة Maven إلى PATH:
1. اضغط `Win + R`
2. اكتب: `sysdm.cpl` واضغط Enter
3. اضغط تبويب **"Advanced"**
4. اضغط **"Environment Variables"**
5. في "System variables"، ابحث عن **"Path"** واختره
6. اضغط **"Edit"**
7. اضغط **"New"**
8. أضف: `C:\Program Files\Apache\apache-maven-3.9.5\bin`
   (استبدل `3.9.5` برقم النسخة التي حمّلتها)
9. اضغط **OK** في جميع النوافذ

#### د) التحقق:
1. **أعد فتح Terminal** (مهم جداً!)
2. اكتب:
```bash
mvn -version
```
3. يجب أن ترى:
```
Apache Maven 3.9.5
Maven home: C:\Program Files\Apache\apache-maven-3.9.5
```

---

## ✅ بعد التثبيت:

### 1. أعد فتح Terminal (مهم!)

### 2. تحقق من كل شيء:
```bash
java -version
mvn -version
```

### 3. شغّل Backend:
```bash
cd backend
QUICK_START.bat
```

---

## 🐛 حل المشاكل:

### مشكلة: "java غير معروف"
**الحل:**
1. أعد فتح Terminal
2. إذا لم يعمل، أضف Java يدوياً:
   - ابحث عن Java في: `C:\Program Files\Java\` أو `C:\Program Files\Eclipse Adoptium\`
   - أضف: `C:\Program Files\Java\jdk-17\bin` إلى PATH
   - (استبدل المسار بالمسار الصحيح)

### مشكلة: "mvn غير معروف"
**الحل:**
1. تأكد من إعادة فتح Terminal
2. تحقق من المسار في Environment Variables
3. تأكد من أن المسار صحيح: `C:\Program Files\Apache\apache-maven-3.9.x\bin`

### مشكلة: "Access Denied" عند تثبيت Chocolatey
**الحل:**
- تأكد من فتح PowerShell **كـ Administrator**

---

## 🎯 ملخص سريع:

### Chocolatey (أسهل):
```powershell
# في PowerShell (Admin)
choco install openjdk17 maven -y
```

### يدوياً:
1. حمّل Java من https://adoptium.net/
2. ثبتّه (تأكد من "Add to PATH")
3. حمّل Maven من https://maven.apache.org/download.cgi
4. فك الضغط في `C:\Program Files\Apache\`
5. أضف `\bin` إلى PATH
6. أعد فتح Terminal

---

## 📞 مساعدة إضافية:

- **Java:** https://adoptium.net/installation/
- **Maven:** https://maven.apache.org/install.html
- **Chocolatey:** https://chocolatey.org/install

---

**بعد التثبيت، شغّل `backend/QUICK_START.bat`! 🚀**


