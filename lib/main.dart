import 'package:shared_preferences/shared_preferences.dart';
import 'package:nowa_runtime/nowa_runtime.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:autonode_1/globals/app_state.dart';
import 'package:autonode_1/globals/themes.dart';
import 'package:autonode_1/pages/chats.dart';
import 'package:autonode_1/pages/create_job_post.dart';
import 'package:autonode_1/pages/create_shop_product.dart';
import 'package:autonode_1/pages/experts.dart';
import 'package:autonode_1/pages/forgot_password.dart';
import 'package:autonode_1/pages/help_support.dart';
import 'package:autonode_1/pages/home_page.dart';
import 'package:autonode_1/pages/job_board.dart';
import 'package:autonode_1/pages/job_details.dart';
import 'package:autonode_1/pages/language_settings.dart';
import 'package:autonode_1/pages/login.dart';
import 'package:autonode_1/pages/nav_bar_page.dart';
import 'package:autonode_1/pages/notification_settings.dart';
import 'package:autonode_1/pages/post.dart';
import 'package:autonode_1/pages/privacy_policy.dart';
import 'package:autonode_1/pages/profile.dart';
import 'package:autonode_1/pages/project_shop.dart';
import 'package:autonode_1/pages/regester.dart';
import 'package:autonode_1/pages/security_settings.dart';
import 'package:autonode_1/pages/settings.dart';
import 'package:autonode_1/pages/terms_of_service.dart';

@NowaGenerated()
late final SharedPreferences sharedPrefs;

@NowaGenerated()
main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPrefs = await SharedPreferences.getInstance();

  runApp(const MyApp());
}

@NowaGenerated({'visibleInNowa': false})
class MyApp extends StatelessWidget {
  @NowaGenerated({'loader': 'auto-constructor'})
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AppState>(
      create: (context) => AppState(),
      builder: (context, child) {
        final appState = AppState.of(context);
        return MaterialApp(
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          locale: Locale(appState.languageCode),
          builder: (context, child) => Directionality(
            textDirection: appState.isRTL
                ? TextDirection.rtl
                : TextDirection.ltr,
            child: child ?? const SizedBox.shrink(),
          ),
          initialRoute: 'NavBarPage',
          routes: {
            'Chats': (context) => const Chats(),
            'CreateJobPost': (context) => const CreateJobPost(),
            'CreateShopProduct': (context) => const CreateShopProduct(),
            'Experts': (context) => const Experts(),
            'ForgotPassword': (context) => const ForgotPassword(),
            'HelpSupport': (context) => const HelpSupport(),
            'HomePage': (context) => const HomePage(),
            'JobBoard': (context) => const JobBoard(),
            'JobDetails': (context) => const JobDetails(),
            'LanguageSettings': (context) => const LanguageSettings(),
            'Login': (context) => const Login(),
            'NavBarPage': (context) => const NavBarPage(),
            'NotificationSettings': (context) => const NotificationSettings(),
            'Post': (context) => const Post(),
            'PrivacyPolicy': (context) => const PrivacyPolicy(),
            'Profile': (context) => const Profile(),
            'ProjectShop': (context) => const ProjectShop(),
            'Regester': (context) => const Regester(),
            'SecuritySettings': (context) => const SecuritySettings(),
            'Settings': (context) => const Settings(),
            'TermsOfService': (context) => const TermsOfService(),
          },
        );
      },
    );
  }
}
