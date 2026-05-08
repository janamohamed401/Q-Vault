import 'onboarding_model.dart';

final List<OnBoardingPageModel> onboardingPages = [
  // الصفحة الأولى: اللوجو والفكرة العامة
  OnBoardingPageModel(
    image: "assets/images/logo.png",
    titleAr: "",
    titleEn: "Q-Vault",
    descAr: "نظام لحماية البيانات الحساسة بشكل آمن نفصل مفتاح التشفير عن البيانات لضمان الأمان الكامل",
    descEn: "A secure system to protect sensitive data We separate the encryption key from the data for full security",
  ),

  // الصفحة الثانية: Software
  OnBoardingPageModel(
    image: "assets/images/pc.png",
    titleAr: "البرنامج الوسيط",
    titleEn: "PC Mediator",
    descAr: "برنامج لإدارة النظام يكتشف الأجهزة يتحقق من الهوية ويسمح بفك تشفير البيانات عند المصادقة",
    descEn: "Software that manages the system detects hardware verifies identity and allows data decryption upon authentication",
  ),

  // الصفحة الثالثة: Hardware
  OnBoardingPageModel(
    image: "assets/images/hardware.png",
    titleAr: "الأجهزة الذكية",
    titleEn: "Smart Hardware",
    descAr: "جهاز منفصل لحفظ مفتاح التشفير بأمان يحمي البيانات حتى لو سُرق الهارد",
    descEn: "A separate services to securely store the encryption key Protects data even if the hard drive is stolen",
  ),

  // الصفحة الرابعة: Mobile App
  OnBoardingPageModel(
    image: "assets/images/mobile.png",
    titleAr: "تطبيق الموبايل",
    titleEn: "Mobile App",
    descAr: "يمكنك التحكم بالنظام تفعيل زر الطوارئ استخدام الوضع الوهمي ومصادقة الأجهزة عبر الموبايل",
    descEn: "Control the system trigger the emergency kill switch, use Fake Mode and authenticate devices via the mobile app",
  ),
];