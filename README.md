# Login Form App

تاسك فلاتر: **شاشة فورم (إنشاء حساب) مع Validation** ← **شاشة Login** ← **الصفحة الرئيسية**.

الألوان: أحمر + بنفسجي + وردي.

## الـ Validation
| الحقل | الشروط |
|---|---|
| الاسم | مطلوب، 3 حروف على الأقل، حروف فقط |
| الإيميل | مطلوب، صيغة صحيحة |
| الموبايل | مطلوب، 11 رقم ويبدأ بـ 01 |
| كلمة المرور | 8 حروف على الأقل، فيها حرف ورقم |
| تأكيد كلمة المرور | لازم تطابق كلمة المرور |
| الشروط | لازم يتعلّم عليها |

اللوجين: الإيميل وكلمة المرور مطلوبين، ولازم يطابقوا بيانات الحساب المسجّل.

## التشغيل
```bash
flutter create .
flutter pub get
flutter run
```

## هيكل الملفات
```
lib/
├── main.dart
├── constants/app_colors.dart
├── utils/validators.dart
├── services/auth_service.dart
├── widgets/
│   ├── custom_text_field.dart
│   └── custom_button.dart
└── screens/
    ├── register_screen.dart
    ├── login_screen.dart
    └── contacts_screen.dart
```
