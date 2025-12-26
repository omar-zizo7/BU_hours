# 🚀 كيفية تشغيل المشروع

## الطريقة السريعة:

### 1. انقر نقراً مزدوجاً على الملف:
```
START.bat
```

سيقوم الملف تلقائياً بـ:
- تثبيت جميع المكتبات المطلوبة
- تشغيل المشروع
- فتح المتصفح على `http://localhost:3000`

---

## الطريقة اليدوية:

### 1. افتح Terminal في مجلد المشروع

### 2. ثبت المكتبات:
```bash
npm install
```

### 3. شغّل المشروع:
```bash
npm run dev
```

### 4. افتح المتصفح على:
```
http://localhost:3000
```

---

## ⚠️ إذا واجهت مشكلة:

### مشكلة: npm غير معروف
**الحل:** تأكد من تثبيت Node.js من [nodejs.org](https://nodejs.org)

### مشكلة: Execution Policy في PowerShell
**الحل:** شغّل هذا الأمر أولاً:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### مشكلة: Port 3000 مستخدم
**الحل:** غير البورت في `vite.config.ts` أو أوقف العملية التي تستخدم البورت

---

## 🔑 بيانات الاختبار:

- **طالب:** `student1@uni.edu` / `password`
- **مستشار:** `advisor1@uni.edu` / `password`
- **مدير:** `admin@uni.edu` / `password`

---

**استمتع! 🎉**


