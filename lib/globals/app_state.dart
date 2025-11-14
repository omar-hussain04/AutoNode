import 'package:flutter/material.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';

@NowaGenerated()
class AppState extends ChangeNotifier {
  AppState() {
    _loadThemePreference();
    _loadLanguagePreference();
  }

  factory AppState.of(BuildContext context, {bool listen = true}) {
    return Provider.of<AppState>(context, listen: listen);
  }

  bool _isDarkMode = false;

  bool get isDarkMode {
    return _isDarkMode;
  }

  /// Current language code
  String _languageCode = 'en';

  String get languageCode {
    return _languageCode;
  }

  /// Check if current language is RTL
  bool get isRTL {
    return _languageCode == 'ar';
  }

  /// Translation map for all app text
  static const Map<String, Map<String, String>> _translations = {
    'login_button': {'en': 'Login', 'ar': 'تسجيل الدخول'},
    'register_button': {'en': 'Register', 'ar': 'إنشاء حساب'},
    'logout': {'en': 'Logout', 'ar': 'تسجيل الخروج'},
    'forgot_password': {'en': 'Forgot Password?', 'ar': 'نسيت كلمة المرور؟'},
    'email': {'en': 'Email', 'ar': 'البريد الإلكتروني'},
    'password': {'en': 'Password', 'ar': 'كلمة المرور'},
    'confirm_password': {'en': 'Confirm Password', 'ar': 'تأكيد كلمة المرور'},
    'welcome_back': {'en': 'Welcome Back!', 'ar': 'أهلاً بعودتك!'},
    'create_account': {'en': 'Create Account', 'ar': 'إنشاء حساب'},
    'tab_home': {'en': 'Home', 'ar': 'الرئيسية'},
    'tab_experts': {'en': 'Experts', 'ar': 'الخبراء'},
    'tab_job_board': {'en': 'Job Board', 'ar': 'لوحة الوظائف'},
    'tab_shop': {'en': 'Shop', 'ar': 'المتجر'},
    'tab_chats': {'en': 'Chats', 'ar': 'المحادثات'},
    'settings_title': {'en': 'Settings', 'ar': 'الإعدادات'},
    'settings_account': {'en': 'Account Management', 'ar': 'إدارة الحساب'},
    'settings_preferences': {'en': 'App Preferences', 'ar': 'تفضيلات التطبيق'},
    'settings_legal': {'en': 'Legal & Support', 'ar': 'الدعم والشروط'},
    'settings_edit_profile': {'en': 'Edit Profile', 'ar': 'تعديل الملف الشخصي'},
    'settings_security': {'en': 'Account Security', 'ar': 'أمان الحساب'},
    'settings_dark_mode': {'en': 'Dark Mode', 'ar': 'الوضع الداكن'},
    'settings_notifications': {'en': 'Notifications', 'ar': 'الإشعارات'},
    'settings_language': {'en': 'Language', 'ar': 'اللغة'},
    'settings_help': {'en': 'Help & Support', 'ar': 'المساعدة والدعم'},
    'settings_terms': {'en': 'Terms of Service', 'ar': 'شروط الخدمة'},
    'settings_privacy': {'en': 'Privacy Policy', 'ar': 'سياسة الخصوصية'},
    'settings_version': {'en': 'Version', 'ar': 'الإصدار'},
    'language_english': {'en': 'English', 'ar': 'English'},
    'language_arabic': {'en': 'العربية', 'ar': 'العربية'},
    'profile_title': {'en': 'Profile', 'ar': 'الملف الشخصي'},
    'profile_edit': {'en': 'Edit Profile', 'ar': 'تعديل الملف'},
    'profile_save': {'en': 'Save', 'ar': 'حفظ'},
    'profile_cancel': {'en': 'Cancel', 'ar': 'إلغاء'},
    'experts_title': {'en': 'Experts', 'ar': 'الخبراء'},
    'experts_search': {'en': 'Search experts...', 'ar': 'البحث عن خبراء...'},
    'experts_filter': {'en': 'Filter', 'ar': 'تصفية'},
    'experts_view_profile': {'en': 'View Profile', 'ar': 'عرض الملف'},
    'experts_hire': {'en': 'Hire', 'ar': 'توظيف'},
    'experts_rating': {'en': 'Rating', 'ar': 'التقييم'},
    'experts_reviews': {'en': 'Reviews', 'ar': 'التقييمات'},
    'job_board_title': {'en': 'Job Board', 'ar': 'لوحة الوظائف'},
    'job_post_create': {'en': 'Create Job Post', 'ar': 'إنشاء وظيفة'},
    'job_title': {'en': 'Job Title', 'ar': 'عنوان الوظيفة'},
    'job_description': {'en': 'Description', 'ar': 'الوصف'},
    'job_budget': {'en': 'Budget', 'ar': 'الميزانية'},
    'job_deadline': {'en': 'Deadline', 'ar': 'الموعد النهائي'},
    'job_apply': {'en': 'Apply', 'ar': 'تقديم'},
    'job_details': {'en': 'Job Details', 'ar': 'تفاصيل الوظيفة'},
    'shop_title': {'en': 'Project Shop', 'ar': 'متجر المشاريع'},
    'shop_search': {'en': 'Search projects...', 'ar': 'البحث عن مشاريع...'},
    'shop_create': {'en': 'Create Product', 'ar': 'إنشاء منتج'},
    'shop_price': {'en': 'Price', 'ar': 'السعر'},
    'shop_buy_now': {'en': 'Buy Now', 'ar': 'اشتر الآن'},
    'shop_add_to_cart': {'en': 'Add to Cart', 'ar': 'أضف للسلة'},
    'chat_title': {'en': 'Chats', 'ar': 'المحادثات'},
    'chat_type_message': {'en': 'Type a message...', 'ar': 'اكتب رسالة...'},
    'chat_send': {'en': 'Send', 'ar': 'إرسال'},
    'chat_online': {'en': 'Online', 'ar': 'متصل'},
    'chat_offline': {'en': 'Offline', 'ar': 'غير متصل'},
    'search': {'en': 'Search', 'ar': 'بحث'},
    'filter': {'en': 'Filter', 'ar': 'تصفية'},
    'save': {'en': 'Save', 'ar': 'حفظ'},
    'cancel': {'en': 'Cancel', 'ar': 'إلغاء'},
    'delete': {'en': 'Delete', 'ar': 'حذف'},
    'edit': {'en': 'Edit', 'ar': 'تعديل'},
    'confirm': {'en': 'Confirm', 'ar': 'تأكيد'},
    'back': {'en': 'Back', 'ar': 'رجوع'},
    'next': {'en': 'Next', 'ar': 'التالي'},
    'submit': {'en': 'Submit', 'ar': 'إرسال'},
    'view_all': {'en': 'View All', 'ar': 'عرض الكل'},
    'see_more': {'en': 'See More', 'ar': 'المزيد'},
    'name': {'en': 'Name', 'ar': 'الاسم'},
    'title': {'en': 'Title', 'ar': 'العنوان'},
    'description': {'en': 'Description', 'ar': 'الوصف'},
    'category': {'en': 'Category', 'ar': 'الفئة'},
    'location': {'en': 'Location', 'ar': 'الموقع'},
    'date': {'en': 'Date', 'ar': 'التاريخ'},
    'time': {'en': 'Time', 'ar': 'الوقت'},
    'status': {'en': 'Status', 'ar': 'الحالة'},
    'dialog_logout_title': {'en': 'Logout', 'ar': 'تسجيل الخروج'},
    'dialog_logout_message': {
      'en': 'Are you sure you want to logout?',
      'ar': 'هل أنت متأكد من تسجيل الخروج؟',
    },
    'dialog_delete_title': {'en': 'Delete', 'ar': 'حذف'},
    'dialog_delete_message': {
      'en': 'Are you sure you want to delete this?',
      'ar': 'هل أنت متأكد من حذف هذا؟',
    },
    'success': {'en': 'Success', 'ar': 'نجح'},
    'error': {'en': 'Error', 'ar': 'خطأ'},
    'loading': {'en': 'Loading...', 'ar': 'جاري التحميل...'},
    'no_data': {'en': 'No data available', 'ar': 'لا توجد بيانات'},
    'no_results': {'en': 'No results found', 'ar': 'لم يتم العثور على نتائج'},
  };

  /// Load theme preference from SharedPreferences
  Future<void> _loadThemePreference() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    notifyListeners();
  }

  /// Toggle between dark and light theme
  Future<void> toggleTheme(bool value) async {
    _isDarkMode = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    notifyListeners();
  }

  /// Get translation for a key
  String translate(String key) {
    return _translations[key]?[_languageCode] ?? key;
  }

  /// Load language preference from SharedPreferences
  Future<void> _loadLanguagePreference() async {
    final prefs = await SharedPreferences.getInstance();
    _languageCode = prefs.getString('languageCode') ?? 'en';
    notifyListeners();
  }

  /// Change app language
  Future<void> changeLanguage(String languageCode) async {
    if (languageCode != 'en' && languageCode != 'ar') {
      return;
    }
    _languageCode = languageCode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('languageCode', languageCode);
    notifyListeners();
  }
}
