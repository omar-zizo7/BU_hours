# نظام حجز مواعيد الإرشاد الجامعي
## Advising Office Hours Schedule System

نظام ويب شامل لإدارة حجز مواعيد الإرشاد الأكاديمي في الجامعة. يوفر واجهة عصرية واحترافية للطلاب والمستشارين والإداريين.

---

## 🚀 المميزات

### للطلاب
- عرض قائمة المستشارين المتاحين
- حجز مواعيد مع المستشارين
- إدارة المواعيد (تعديل/إلغاء)
- استقبال إشعارات عن حالة المواعيد

### للمستشارين
- إدارة ساعات المكتب
- الموافقة/الرفض على طلبات الحجز
- إرسال ملاحظات للطلاب
- عرض جدول المواعيد

### للإداريين
- إدارة حسابات المستخدمين
- مراقبة نشاط النظام
- عرض التقارير والإحصائيات

---

## 🛠️ التقنيات المستخدمة

- **Frontend Framework:** React 18 + TypeScript
- **Build Tool:** Vite
- **Styling:** Tailwind CSS
- **Routing:** React Router v6
- **Icons:** Lucide React
- **Date Handling:** date-fns
- **State Management:** React Context API

---

## 📦 التثبيت والتشغيل

### المتطلبات
- Node.js 18+ 
- npm أو yarn

### خطوات التثبيت

1. **تثبيت المكتبات:**
```bash
npm install
```

2. **تشغيل المشروع في وضع التطوير:**
```bash
npm run dev
```

سيتم فتح المتصفح تلقائياً على `http://localhost:3000`

3. **بناء المشروع للإنتاج:**
```bash
npm run build
```

4. **معاينة البناء:**
```bash
npm run preview
```

---

## 📁 هيكل المشروع

```
src/
├── components/          # مكونات React
│   ├── ui/            # مكونات واجهة المستخدم الأساسية
│   │   ├── Button.tsx
│   │   ├── Input.tsx
│   │   ├── Modal.tsx
│   │   ├── Badge.tsx
│   │   ├── Toast.tsx
│   │   └── LoadingSkeleton.tsx
│   ├── layout/        # مكونات التخطيط
│   │   └── Navbar.tsx
│   └── BookingModal.tsx
├── contexts/          # React Contexts
│   ├── AuthContext.tsx
│   └── ToastContext.tsx
├── pages/            # صفحات التطبيق
│   ├── Landing.tsx
│   ├── Login.tsx
│   ├── Register.tsx
│   ├── AdvisorsList.tsx
│   ├── AdvisorProfile.tsx
│   ├── StudentDashboard.tsx
│   ├── AdvisorDashboard.tsx
│   └── AdminDashboard.tsx
├── services/         # خدمات API
│   └── mockApi.ts    # Mock API للاختبار
├── types/            # TypeScript Types
│   └── index.ts
├── App.tsx           # المكون الرئيسي
├── main.tsx          # نقطة الدخول
└── index.css         # الأنماط العامة
```

---

## 🎨 UI Kit

### الألوان

```css
/* الألوان الأساسية */
--navy: #0B2545        /* اللون الأساسي - موثوق وأكاديمي */
--gold: #D4AF37        /* اللون الثانوي - نقطة التركيز */
--amber: #F59E0B       /* بديل للذهب */
--teal: #0EA5A4        /* للحالات الإيجابية */
--gray-light: #F5F7FA  /* خلفية */
--gray: #6B7280        /* نص ثانوي */
```

### Typography

- **العناوين:** Poppins / Noto Kufi Arabic / Cairo
- **النص:** Inter / Noto Sans Arabic

### المكونات

#### Button
```tsx
<Button variant="primary" size="md" isLoading={false}>
  نص الزر
</Button>
```

Variants: `primary`, `secondary`, `outline`, `ghost`, `danger`, `success`
Sizes: `sm`, `md`, `lg`

#### Input
```tsx
<Input
  label="التسمية"
  type="text"
  error="رسالة خطأ"
  helperText="نص مساعد"
/>
```

#### Modal
```tsx
<Modal
  isOpen={isOpen}
  onClose={handleClose}
  title="عنوان"
  size="md"
>
  محتوى الـ Modal
</Modal>
```

Sizes: `sm`, `md`, `lg`, `xl`

#### Badge
```tsx
<Badge variant="success">نص</Badge>
<StatusBadge status="PENDING" />
```

---

## 🔌 API Contracts

### Mock API Endpoints

المشروع يستخدم Mock API للاختبار. عند ربطه بالـ Backend الحقيقي، استبدل `mockApi` بـ API calls حقيقية.

#### GET /api/advisors
```json
[
  {
    "id": 12,
    "user": {
      "id": 5,
      "fullName": "Dr. Ahmed Ali",
      "email": "ahmed@uni.edu"
    },
    "office": "Building A, Room 210",
    "bio": "Associate Professor, CS",
    "department": "Computer Science",
    "avatarUrl": "/static/images/dr-ahmed.jpg",
    "rating": 4.7
  }
]
```

#### GET /api/advisors/{id}/officehours
```json
[
  {
    "id": 101,
    "advisorId": 12,
    "startTime": "2025-11-25T10:00:00",
    "endTime": "2025-11-25T10:30:00",
    "isRecurring": false,
    "capacity": 1,
    "availableSeats": 1
  }
]
```

#### POST /api/appointments
```json
{
  "advisorId": 12,
  "startTime": "2025-11-25T10:00:00",
  "endTime": "2025-11-25T10:30:00",
  "notes": "Discuss graduation project"
}
```

Response: `201 Created` أو `409 Conflict`

---

## 🔐 بيانات الاختبار

للتجربة السريعة، استخدم:

**تسجيل الدخول:**
- Email: `student1@uni.edu` أو `advisor1@uni.edu` أو `admin@uni.edu`
- Password: `password`

---

## 📱 Responsive Design

المشروع متجاوب بالكامل:
- **Desktop:** 1200px+
- **Tablet:** 768px - 1199px
- **Mobile:** 375px - 767px

---

## 🌐 RTL Support

المشروع يدعم العربية بالكامل مع RTL:
- جميع النصوص والعناصر متوافقة مع RTL
- الخطوط العربية مدعومة (Noto Sans Arabic, Noto Kufi Arabic, Cairo)

---

## 🎯 نقاط للنقاش التصميمي

1. **Recurring Slots UX:** كيف نريد أن نمثل القواعد المتكررة في الواجهة؟ (مثلاً: "كل إثنين وأربعاء 10:00-12:00")

2. **سياسة الإلغاء:** حتى كم ساعة قبل الموعد يسمح للطالب بالإلغاء؟ هل يحتاج موافقة المستشار؟

3. **SSO Integration:** هل نريد تسجيل دخول تلقائي عبر حساب الجامعة (SSO) أم username/password كافٍ؟

4. **Real-time Updates:** هل نحتاج لإظهار إشغال المستشار الحالي في الوقت الحقيقي (WebSockets) أم التحديث اليدوي كافٍ؟

---

## 📝 TODO / قيد التطوير

- [ ] إدارة ساعات المكتب المتكررة (Recurring Office Hours)
- [ ] نظام الإشعارات الكامل
- [ ] تصدير CSV للجداول
- [ ] دعم WebSockets للتحديثات الفورية
- [ ] تكامل مع نظام الجامعة (SSO)
- [ ] تطبيق موبايل (React Native)

---

## 🤝 المساهمة

هذا المشروع جزء من مشروع أكاديمي لجامعة Badya.

---

## 📄 الترخيص

مشروع أكاديمي - للاستخدام التعليمي فقط.

---

## 👥 الفريق

- Omar Abdelaziz
- Yahya Ahmed
- Abdelrahman Ahmed Mohand
- Ahmed Ayman

---

## 📞 الدعم

لأي استفسارات أو مشاكل، يرجى التواصل مع الفريق.

---

**تم التطوير باستخدام ❤️ و React + TypeScript**


