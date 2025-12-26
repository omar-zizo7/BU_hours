# دليل البدء السريع
## Quick Start Guide

---

## ⚡ التثبيت السريع

### 1. تثبيت المكتبات
```bash
npm install
```

### 2. تشغيل المشروع
```bash
npm run dev
```

سيتم فتح المتصفح تلقائياً على `http://localhost:3000`

---

## 🔑 بيانات الاختبار

للتجربة السريعة، استخدم:

### تسجيل الدخول:
- **طالب:** 
  - Email: `student1@uni.edu`
  - Password: `password`

- **مستشار:**
  - Email: `advisor1@uni.edu`
  - Password: `password`

- **مدير:**
  - Email: `admin@uni.edu`
  - Password: `password`

---

## 📱 الصفحات المتاحة

### بدون تسجيل دخول:
- `/` - الصفحة الرئيسية
- `/advisors` - قائمة المستشارين
- `/advisors/:id` - صفحة مستشار معينة
- `/login` - تسجيل الدخول
- `/register` - إنشاء حساب

### بعد تسجيل الدخول:
- `/student/dashboard` - لوحة تحكم الطالب
- `/advisor/dashboard` - لوحة تحكم المستشار
- `/admin/dashboard` - لوحة تحكم المدير

---

## 🛠️ الأوامر المتاحة

```bash
# التطوير
npm run dev

# البناء للإنتاج
npm run build

# معاينة البناء
npm run preview

# فحص الأخطاء
npm run lint
```

---

## 📦 المكتبات المستخدمة

- **React 18** - مكتبة UI
- **TypeScript** - للـ type safety
- **Vite** - Build tool سريع
- **Tailwind CSS** - للتصميم
- **React Router** - للتنقل
- **Lucide React** - للأيقونات
- **date-fns** - للتعامل مع التواريخ

---

## ⚠️ ملاحظات مهمة

1. **Mock API:** المشروع يستخدم Mock API للاختبار. عند ربطه بالـ Backend، استبدل `src/services/mockApi.ts` بـ API calls حقيقية.

2. **RTL Support:** المشروع يدعم العربية بالكامل مع RTL.

3. **Responsive:** جميع الصفحات متجاوبة (Desktop, Tablet, Mobile).

---

## 🐛 حل المشاكل الشائعة

### خطأ: Cannot find module
```bash
# احذف node_modules وأعد التثبيت
rm -rf node_modules
npm install
```

### خطأ: Port already in use
```bash
# غير البورت في vite.config.ts
# أو أوقف العملية التي تستخدم البورت
```

---

## 📚 المزيد من المعلومات

- راجع `README.md` للوثائق الكاملة
- راجع `UI_KIT.md` لدليل مكونات UI
- راجع `DESIGN_DISCUSSION.md` لنقاط النقاش التصميمية

---

**استمتع بالتطوير! 🚀**


