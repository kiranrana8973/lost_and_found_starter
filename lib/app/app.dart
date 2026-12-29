import 'package:lost_and_found_starter/app/themes/app_theme.dart';
import 'package:lost_and_found_starter/features/splash/presentation/pages/splash_page.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: getLightTheme(),
      darkTheme: getDarkTheme(),
      themeMode: ThemeMode.light,
      home: const SplashPage(),
    );
  }
}
