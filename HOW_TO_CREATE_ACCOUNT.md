# 📝 دليل إنشاء حساب جديد
## How to Create an Account - User Guide

---

## 🎯 الطريقة 1: من الواجهة (Frontend)

### الخطوات:

1. **شغّل Frontend:**
   ```powershell
   npm run dev
   ```

2. **افتح المتصفح:**
   - اذهب إلى: `http://localhost:3000`

3. **اذهب إلى صفحة التسجيل:**
   - اضغط على "إنشاء حساب جديد" من صفحة Login
   - أو اذهب مباشرة إلى: `http://localhost:3000/register`

4. **املأ البيانات:**
   - **الاسم الكامل:** مثال: "أحمد محمد"
   - **البريد الإلكتروني:** يجب أن ينتهي بـ `@uni.edu`
     - مثال: `ahmed@uni.edu`
     - مثال: `student@uni.edu`
     - مثال: `advisor@uni.edu`
   - **كلمة المرور:** 6 أحرف على الأقل
   - **تأكيد كلمة المرور:** نفس كلمة المرور
   - **نوع الحساب:** اختر "طالب" أو "مستشار"

5. **اضغط "إنشاء الحساب"**

6. **سيتم تسجيل الدخول تلقائياً** وستنتقل إلى Dashboard المناسب

---

## 🎯 الطريقة 2: من Swagger UI (Backend)

### الخطوات:

1. **شغّل Backend:**
   ```powershell
   cd backend
   .\START_BACKEND.bat
   ```

2. **افتح Swagger UI:**
   - اذهب إلى: `http://localhost:8080/swagger-ui.html`

3. **ابحث عن:** `POST /api/auth/register`

4. **اضغط "Try it out"**

5. **املأ البيانات:**
   ```json
   {
     "fullName": "أحمد محمد",
     "email": "ahmed@uni.edu",
     "password": "password123",
     "role": "STUDENT"
   }
   ```

   **أو للمستشار:**
   ```json
   {
     "fullName": "د. أحمد علي",
     "email": "advisor@uni.edu",
     "password": "password123",
     "role": "ADVISOR"
   }
   ```

6. **اضغط "Execute"**

---

## 🎯 الطريقة 3: من MySQL مباشرة (للتطوير فقط)

### ⚠️ تحذير: هذه الطريقة للتطوير فقط!

```sql
-- تسجيل الدخول إلى MySQL
mysql -u root -p123456

-- استخدام قاعدة البيانات
USE advising_office_hours;

-- إنشاء حساب طالب
INSERT INTO users (full_name, email, password_hash, role, created_at)
VALUES ('أحمد محمد', 'ahmed@uni.edu', '$2a$10$...', 'STUDENT', NOW());

-- ملاحظة: password_hash يجب أن يكون BCrypt hash
-- استخدم Backend أو Frontend لإنشاء الحساب بشكل صحيح
```

---

## 📋 متطلبات إنشاء الحساب

### ✅ البيانات المطلوبة:

1. **الاسم الكامل (Full Name):**
   - مطلوب
   - أي نص

2. **البريد الإلكتروني (Email):**
   - مطلوب
   - يجب أن ينتهي بـ `@uni.edu`
   - يجب أن يكون فريد (غير مستخدم من قبل)

3. **كلمة المرور (Password):**
   - مطلوب
   - 6 أحرف على الأقل

4. **نوع الحساب (Role):**
   - `STUDENT` - طالب
   - `ADVISOR` - مستشار
   - `ADMIN` - مدير (لا يمكن إنشاؤه من التسجيل العادي)

---

## 🔐 الحسابات التجريبية الجاهزة

بعد أول تشغيل لـ Backend، سيتم إنشاء حسابات تجريبية تلقائياً:

### Admin:
- **Email:** `admin@uni.edu`
- **Password:** `password`

### Student:
- **Email:** `student1@uni.edu`
- **Password:** `password`

### Advisor 1:
- **Email:** `advisor1@uni.edu`
- **Password:** `password`
- **Department:** Computer Science

### Advisor 2:
- **Email:** `advisor2@uni.edu`
- **Password:** `password`
- **Department:** Mathematics

---

## ⚠️ ملاحظات مهمة

### 1. عند التسجيل كـ Advisor:
- ✅ سيتم إنشاء User account
- ✅ سيتم إنشاء Advisor profile تلقائياً
- ⚠️ **يجب تحديث معلومات Advisor لاحقاً:**
  - Department (افتراضي: "General")
  - Office (افتراضي: "TBD")
  - Bio (افتراضي: "Advisor profile - please update")

### 2. عند التسجيل كـ Student:
- ✅ سيتم إنشاء User account فقط
- ✅ جاهز للاستخدام مباشرة

### 3. Email Requirements:
- ⚠️ **يجب أن ينتهي بـ `@uni.edu`**
- ⚠️ **يجب أن يكون فريد (unique)**

---

## 🐛 حل المشاكل

### مشكلة: "Email already exists"
**الحل:** استخدم بريد إلكتروني مختلف

### مشكلة: "Email must be a university email"
**الحل:** تأكد أن البريد ينتهي بـ `@uni.edu`

### مشكلة: "Password too short"
**الحل:** استخدم كلمة مرور 6 أحرف على الأقل

### مشكلة: Advisor لا يظهر في قائمة المستشارين
**الحل:** تم إصلاح هذه المشكلة - سيتم إنشاء Advisor profile تلقائياً

---

## 📝 أمثلة

### مثال 1: إنشاء حساب طالب
```
الاسم: أحمد محمد علي
البريد: ahmed.student@uni.edu
كلمة المرور: password123
النوع: طالب
```

### مثال 2: إنشاء حساب مستشار
```
الاسم: د. سارة محمود
البريد: sara.advisor@uni.edu
كلمة المرور: password123
النوع: مستشار
```

**بعد التسجيل كـ مستشار:**
- سيتم إنشاء Advisor profile تلقائياً
- يمكنك تحديث Department و Office و Bio لاحقاً

---

## ✅ بعد إنشاء الحساب

1. **سيتم تسجيل الدخول تلقائياً**
2. **ستنتقل إلى Dashboard المناسب:**
   - Student → `/student/dashboard`
   - Advisor → `/advisor/dashboard`
3. **يمكنك استخدام النظام مباشرة**

---

**تم إنشاء الدليل:** 2025-01-XX  
**الإصدار:** 1.0

