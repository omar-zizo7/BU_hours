# UI Kit Documentation
## دليل مكونات واجهة المستخدم

---

## 🎨 نظام الألوان

### الألوان الأساسية

```css
/* Navy - اللون الأساسي */
--navy: #0B2545
--navy-dark: #081A2E
--navy-light: #1A3A5C

/* Gold - اللون الثانوي */
--gold: #D4AF37
--gold-light: #E8C547
--gold-dark: #B8941F

/* Amber - بديل للذهب */
--amber: #F59E0B
--amber-light: #FBBF24
--amber-dark: #D97706

/* Teal - للحالات الإيجابية */
--teal: #0EA5A4
--teal-light: #14B8A6
--teal-dark: #0D9488

/* Gray - محايد */
--gray-light: #F5F7FA
--gray: #6B7280
--gray-dark: #374151
```

### استخدام الألوان

- **Navy:** الأزرار الأساسية، العناوين، العناصر المهمة
- **Gold/Amber:** أزرار CTA، نقاط التركيز
- **Teal:** الحالات الإيجابية، الروابط، التأكيدات
- **Gray:** النصوص الثانوية، الحدود، الخلفيات

---

## 📝 Typography

### الخطوط

**العناوين:**
- `font-heading`: Poppins (Latin) / Noto Kufi Arabic / Cairo (Arabic)
- الأوزان: 400, 500, 600, 700

**النص:**
- `font-sans`: Inter (Latin) / Noto Sans Arabic (Arabic)
- الأوزان: 300, 400, 500, 600, 700

### أحجام الخطوط

```css
text-xs    /* 12px */
text-sm    /* 14px */
text-base  /* 16px */
text-lg    /* 18px */
text-xl    /* 20px */
text-2xl   /* 24px */
text-3xl   /* 30px */
text-4xl   /* 36px */
text-5xl   /* 48px */
```

---

## 🧩 المكونات

### Button

```tsx
import { Button } from '@/components/ui/Button';

<Button
  variant="primary"      // primary | secondary | outline | ghost | danger | success
  size="md"             // sm | md | lg
  isLoading={false}
  disabled={false}
  onClick={handleClick}
>
  نص الزر
</Button>
```

**الأمثلة:**
```tsx
<Button variant="primary">حفظ</Button>
<Button variant="secondary">إلغاء</Button>
<Button variant="outline">عرض المزيد</Button>
<Button variant="ghost">إخفاء</Button>
<Button variant="danger">حذف</Button>
<Button variant="success">موافقة</Button>
<Button isLoading={true}>جاري الحفظ...</Button>
```

---

### Input

```tsx
import { Input } from '@/components/ui/Input';

<Input
  label="التسمية"
  type="text"           // text | email | password | number | etc.
  value={value}
  onChange={handleChange}
  error="رسالة خطأ"
  helperText="نص مساعد"
  placeholder="نص توضيحي"
  required
/>
```

**الأمثلة:**
```tsx
<Input label="البريد الإلكتروني" type="email" />
<Input label="كلمة المرور" type="password" />
<Input label="الاسم" error="الاسم مطلوب" />
<Input label="الملاحظات" helperText="اختياري" />
```

---

### Modal

```tsx
import { Modal } from '@/components/ui/Modal';

<Modal
  isOpen={isOpen}
  onClose={handleClose}
  title="عنوان الـ Modal"
  size="md"             // sm | md | lg | xl
>
  محتوى الـ Modal
</Modal>
```

**الأمثلة:**
```tsx
<Modal isOpen={true} onClose={() => setIsOpen(false)} title="تأكيد">
  <p>هل أنت متأكد؟</p>
</Modal>

<Modal isOpen={true} onClose={() => setIsOpen(false)} size="lg">
  <div>محتوى كبير</div>
</Modal>
```

---

### Badge

```tsx
import { Badge, StatusBadge } from '@/components/ui/Badge';

<Badge variant="success">نص</Badge>
<StatusBadge status="PENDING" />
```

**Variants:**
- `success`: أخضر (موافق عليه، مكتمل)
- `warning`: برتقالي (في الانتظار)
- `danger`: أحمر (مرفوض، خطأ)
- `info`: أزرق (معلومات)
- `gray`: رمادي (محايد، ملغي)

**StatusBadge:**
- `PENDING` → warning
- `APPROVED` → success
- `REJECTED` → danger
- `CANCELLED` → gray
- `COMPLETED` → info

---

### Toast

```tsx
import { useToast } from '@/contexts/ToastContext';

const { showToast } = useToast();

showToast('تم الحفظ بنجاح', 'success');
showToast('حدث خطأ', 'error');
showToast('تنبيه', 'warning');
showToast('معلومة', 'info');
```

**Types:**
- `success`: نجاح (أخضر)
- `error`: خطأ (أحمر)
- `warning`: تحذير (برتقالي)
- `info`: معلومات (أزرق)

---

### Loading Skeleton

```tsx
import { CardSkeleton, AdvisorCardSkeleton } from '@/components/ui/LoadingSkeleton';

<CardSkeleton />
<AdvisorCardSkeleton />
```

---

## 🎯 Utility Classes

### Cards

```css
.card          /* بطاقة عادية */
.card-hover    /* بطاقة مع تأثير hover */
```

### Shadows

```css
shadow-soft    /* ظل خفيف */
shadow-medium  /* ظل متوسط */
shadow-strong  /* ظل قوي */
```

### Border Radius

```css
rounded-custom     /* 8px */
rounded-custom-lg  /* 12px */
```

### Animations

```css
animate-fade-in    /* fade in */
animate-slide-up   /* slide up */
```

---

## 📐 Layout Patterns

### Container

```tsx
<div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
  محتوى
</div>
```

### Grid

```tsx
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
  عناصر
</div>
```

### Flex

```tsx
<div className="flex items-center justify-between gap-4">
  عناصر
</div>
```

---

## 🎨 Design Tokens

### Spacing

```css
p-2   /* 8px */
p-4   /* 16px */
p-6   /* 24px */
p-8   /* 32px */
```

### Gaps

```css
gap-2  /* 8px */
gap-4  /* 16px */
gap-6  /* 24px */
gap-8  /* 32px */
```

---

## 📱 Responsive Breakpoints

```css
sm:  640px   /* Mobile landscape */
md:  768px   /* Tablet */
lg:  1024px  /* Desktop */
xl:  1280px  /* Large desktop */
2xl: 1536px  /* Extra large */
```

**Usage:**
```tsx
<div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3">
  {/* 1 column on mobile, 2 on tablet, 3 on desktop */}
</div>
```

---

## 🌐 RTL Support

المشروع يدعم RTL بالكامل:

```html
<html lang="ar" dir="rtl">
```

جميع المكونات متوافقة مع RTL تلقائياً.

---

## ✅ Best Practices

1. **استخدم المكونات الجاهزة** بدلاً من إنشاء مكونات جديدة
2. **اتبع نظام الألوان** المحدد
3. **استخدم Typography classes** للعناوين والنصوص
4. **تأكد من Responsive** على جميع الشاشات
5. **اختبر RTL** عند إضافة محتوى جديد

---

## 🔄 Customization

للتعديل على الألوان أو الخطوط، عدّل:
- `tailwind.config.js` للألوان والخطوط
- `src/index.css` للأنماط العامة

---

**تم التحديث:** نوفمبر 2025


