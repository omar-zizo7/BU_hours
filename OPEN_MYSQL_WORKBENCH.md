# 🗄️ فتح MySQL Workbench (GUI) من PowerShell
## How to Open MySQL Workbench GUI

---

## 🚀 الطريقة السريعة

### استخدام السكريبت:
```powershell
.\OPEN_MYSQL_GUI.ps1
```

---

## 📋 الطرق المختلفة

### 1️⃣ الطريقة الأولى: استخدام السكريبت (الأسهل)

```powershell
# تشغيل السكريبت
.\OPEN_MYSQL_GUI.ps1
```

**السكريبت سيقوم بـ:**
- ✅ التحقق من أن MySQL Service يعمل
- ✅ البحث عن MySQL Workbench
- ✅ فتح MySQL Workbench تلقائياً
- ✅ عرض معلومات الاتصال

---

### 2️⃣ الطريقة الثانية: فتح مباشر من PowerShell

#### إذا كان MySQL Workbench مثبت في المسار الافتراضي:

```powershell
# فتح MySQL Workbench مباشرة
Start-Process "C:\Program Files\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe"
```

أو:

```powershell
# البحث عن MySQL Workbench تلقائياً
$workbench = Get-ChildItem -Path "C:\Program Files" -Recurse -Filter "MySQLWorkbench.exe" -ErrorAction SilentlyContinue | Select-Object -First 1
if ($workbench) {
    Start-Process $workbench.FullName
} else {
    Write-Host "MySQL Workbench not found!"
}
```

---

### 3️⃣ الطريقة الثالثة: من قائمة Start

1. اضغط `Win + S`
2. ابحث عن "MySQL Workbench"
3. اضغط Enter

---

### 4️⃣ الطريقة الرابعة: من Command Line (CMD)

```cmd
"C:\Program Files\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe"
```

---

## 🔌 معلومات الاتصال

بعد فتح MySQL Workbench، استخدم هذه المعلومات للاتصال:

### Connection Details:
```
Connection Name: Advising Office Hours
Hostname: localhost
Port: 3306
Username: root
Password: 123456
Default Schema: advising_office_hours
```

### خطوات الاتصال:

1. **افتح MySQL Workbench**
2. **اضغط على "+" بجانب "MySQL Connections"**
3. **املأ البيانات:**
   - Connection Name: `Advising Office Hours`
   - Hostname: `localhost`
   - Port: `3306`
   - Username: `root`
   - Password: `123456`
   - Default Schema: `advising_office_hours`
4. **اضغط "Test Connection"**
5. **اضغط "OK"**
6. **اضغط على الاتصال للدخول**

---

## 🛠️ إذا لم يكن MySQL Workbench مثبت

### تحميل وتثبيت:

1. **اذهب إلى:**
   ```
   https://dev.mysql.com/downloads/workbench/
   ```

2. **حمّل MySQL Workbench 8.0**

3. **ثبّت التطبيق**

4. **شغّل السكريبت مرة أخرى:**
   ```powershell
   .\OPEN_MYSQL_GUI.ps1
   ```

---

## 🔍 بدائل MySQL Workbench

### 1. MySQL Command Line:
```powershell
mysql -u root -p123456
USE advising_office_hours;
SHOW TABLES;
```

### 2. DBeaver (مجاني):
- تحميل من: https://dbeaver.io/
- يدعم MySQL وعدة قواعد بيانات

### 3. HeidiSQL (مجاني):
- تحميل من: https://www.heidisql.com/
- خفيف وسريع

### 4. phpMyAdmin (إذا كان لديك XAMPP/WAMP):
- عادة على: `http://localhost/phpmyadmin`

---

## 📊 عرض الجداول بعد الاتصال

### في MySQL Workbench:

1. **اتصل بقاعدة البيانات**
2. **في الـ Navigator، اضغط على `advising_office_hours`**
3. **ستجد 4 جداول:**
   - `users`
   - `advisors`
   - `office_hours`
   - `appointments`

### عرض البيانات:

```sql
-- عرض جميع المستخدمين
SELECT * FROM users;

-- عرض جميع المستشارين
SELECT * FROM advisors;

-- عرض جميع المواعيد
SELECT * FROM appointments;

-- عرض ساعات المكتب
SELECT * FROM office_hours;
```

---

## ⚡ أوامر سريعة من PowerShell

### فتح MySQL Workbench مباشرة:
```powershell
& "C:\Program Files\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe"
```

### فتح مع قاعدة بيانات محددة:
```powershell
$workbench = "C:\Program Files\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe"
Start-Process $workbench -ArgumentList "--query", "advising_office_hours"
```

### التحقق من MySQL Service:
```powershell
Get-Service MySQL80
```

### تشغيل MySQL Service:
```powershell
Start-Service MySQL80
```

---

## 🐛 حل المشاكل

### مشكلة: MySQL Workbench غير موجود
**الحل:** ثبّت MySQL Workbench من الموقع الرسمي

### مشكلة: لا يمكن الاتصال
**الحل:** تأكد من أن MySQL Service يعمل:
```powershell
Start-Service MySQL80
```

### مشكلة: كلمة المرور خاطئة
**الحل:** استخدم: `123456`

### مشكلة: قاعدة البيانات غير موجودة
**الحل:** شغّل Backend مرة واحدة لإنشاء قاعدة البيانات تلقائياً

---

## ✅ الخلاصة

**أسهل طريقة:**
```powershell
.\OPEN_MYSQL_GUI.ps1
```

**أو فتح مباشر:**
```powershell
Start-Process "C:\Program Files\MySQL\MySQL Workbench 8.0\MySQLWorkbench.exe"
```

---

**تم إنشاء الدليل:** 2025-01-XX  
**الإصدار:** 1.0

