# Complete MySQL 8.0 Setup Guide for Spring Boot
## دليل إعداد MySQL الكامل لمشروع Spring Boot

---

## 📋 المتطلبات (Requirements)

- Windows 10/11
- PowerShell (Administrator)
- MySQL 8.0 Installer (إذا لم يكن مثبتاً)

---

## 🚀 الطريقة السريعة (Quick Method)

### الخطوة 1: تشغيل السكريبت

افتح PowerShell **كـ Administrator** واكتب:

```powershell
cd "E:\uni_content\year-2\SoftWare-Eng\Project\Main - Part"
.\COMPLETE_MYSQL_FIX.ps1
```

السكريبت سيقوم بـ:
1. ✅ إيقاف MySQL Service
2. ✅ إزالة MySQL Service القديم
3. ✅ تنظيف Data Directory
4. ✅ تهيئة MySQL من جديد
5. ✅ تثبيت MySQL Service
6. ✅ تشغيل MySQL Service
7. ✅ تعيين كلمة مرور root = 123456
8. ✅ إنشاء قاعدة البيانات advising_office_hours

---

## 📝 الطريقة اليدوية (Manual Method)

### الخطوة 1: إيقاف MySQL Service

```powershell
# في PowerShell (Administrator)
Stop-Service MySQL80 -Force
```

### الخطوة 2: إزالة MySQL Service

```powershell
# إذا كان MySQL مثبت في:
$mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe"

# إزالة Service
& $mysqlPath --remove MySQL80
# أو
sc.exe delete MySQL80
```

### الخطوة 3: تنظيف Data Directory

```powershell
$dataDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data"

# Backup (اختياري)
$backupDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data_backup_$(Get-Date -Format 'yyyyMMdd_HHmmss')"
Copy-Item -Path $dataDir -Destination $backupDir -Recurse -ErrorAction SilentlyContinue

# حذف Data Directory القديم
Remove-Item -Path $dataDir -Recurse -Force -ErrorAction SilentlyContinue

# إنشاء Data Directory جديد
New-Item -ItemType Directory -Path $dataDir -Force
```

### الخطوة 4: تهيئة MySQL

```powershell
$mysqlPath = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe"
$dataDir = "C:\ProgramData\MySQL\MySQL Server 8.0\Data"

& $mysqlPath --initialize-insecure --datadir=$dataDir
```

### الخطوة 5: تثبيت MySQL Service

```powershell
& $mysqlPath --install MySQL80 --datadir=$dataDir
```

### الخطوة 6: تشغيل MySQL Service

```powershell
Start-Service MySQL80
Start-Sleep -Seconds 5

# التحقق
Get-Service MySQL80
```

### الخطوة 7: تعيين كلمة مرور root

```powershell
$mysqlExe = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"

$passwordScript = @"
ALTER USER 'root'@'localhost' IDENTIFIED BY '123456';
FLUSH PRIVILEGES;
"@

$passwordScript | & $mysqlExe -u root
```

### الخطوة 8: اختبار الاتصال وإنشاء Database

```powershell
# اختبار الاتصال
"SELECT 'Connection OK!' AS Status;" | & $mysqlExe -u root -p123456

# إنشاء Database
"CREATE DATABASE IF NOT EXISTS advising_office_hours;" | & $mysqlExe -u root -p123456

# التحقق
"SHOW DATABASES;" | & $mysqlExe -u root -p123456
```

---

## 🔧 إذا لم يكن MySQL مثبتاً

### تثبيت MySQL 8.0:

1. **تحميل MySQL Installer:**
   - https://dev.mysql.com/downloads/installer/
   - اختر: **MySQL Installer for Windows**

2. **خلال التثبيت:**
   - اختر: **Developer Default**
   - Port: **3306**
   - Username: **root**
   - Password: **اتركه فارغ** (سنضبطه لاحقاً)
   - Service Name: **MySQL80**
   - Startup Type: **Automatic**

3. **بعد التثبيت:**
   - شغّل سكريبت `COMPLETE_MYSQL_FIX.ps1`
   - أو اتبع الخطوات اليدوية أعلاه

---

## ✅ التحقق من الإعداد

### 1. التحقق من MySQL Service:

```powershell
Get-Service MySQL80
```

**يجب أن يظهر:**
```
Status: Running
```

### 2. اختبار الاتصال:

```powershell
mysql -u root -p123456
```

**يجب أن تدخل MySQL بدون أخطاء.**

### 3. التحقق من Database:

```sql
SHOW DATABASES;
```

**يجب أن ترى:**
```
advising_office_hours
```

### 4. التحقق من Port:

```powershell
Test-NetConnection -ComputerName localhost -Port 3306
```

**يجب أن يظهر:**
```
TcpTestSucceeded: True
```

---

## 🎯 إعدادات Spring Boot

بعد إصلاح MySQL، تأكد من أن `backend/src/main/resources/application.properties` يحتوي على:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/advising_office_hours?createDatabaseIfNotExist=true&useSSL=false&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=123456
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver
spring.jpa.hibernate.ddl-auto=update
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQLDialect
```

---

## 🐛 حل المشاكل

### مشكلة: Service لا يبدأ

```powershell
# تحقق من الأخطاء
Get-EventLog -LogName Application -Source MySQL* -Newest 10

# حاول إعادة التثبيت
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe" --remove MySQL80
& "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysqld.exe" --install MySQL80
Start-Service MySQL80
```

### مشكلة: Port 3306 مستخدم

```powershell
# ابحث عن Process يستخدم Port 3306
netstat -ano | findstr :3306

# أوقف Process (استبدل PID بالرقم الفعلي)
taskkill /PID <PID> /F
```

### مشكلة: كلمة المرور لا تعمل

```powershell
# أعد تعيين كلمة المرور
$mysqlExe = "C:\Program Files\MySQL\MySQL Server 8.0\bin\mysql.exe"
"ALTER USER 'root'@'localhost' IDENTIFIED BY '123456'; FLUSH PRIVILEGES;" | & $mysqlExe -u root
```

---

## 📊 الملخص النهائي

بعد تشغيل السكريبت، يجب أن يكون:

- ✅ MySQL Service: **Running**
- ✅ Root Password: **123456**
- ✅ Port: **3306** (Open)
- ✅ Database: **advising_office_hours** (Exists)
- ✅ Spring Boot: **Ready to connect**

---

## 🚀 الخطوة التالية

بعد إصلاح MySQL:

1. **شغّل Backend:**
   ```powershell
   cd backend
   .\START_BACKEND.bat
   ```

2. **تحقق من الاتصال:**
   - افتح: `http://localhost:8080`
   - يجب أن ترى: `{"status":"running"}`

3. **تحقق من Swagger:**
   - افتح: `http://localhost:8080/swagger-ui.html`

---

**تم إنشاء الدليل:** $(Get-Date -Format "yyyy-MM-dd")  
**الإصدار:** 1.0

