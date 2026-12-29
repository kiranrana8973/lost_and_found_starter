import 'package:lost_and_found_starter/app/routes/app_routes.dart';
import 'package:lost_and_found_starter/features/auth/presentation/pages/login_page.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (!mounted) return;
      AppRoutes.pushReplacement(context, const LoginPage());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const Spacer(),
              Text(
                'Lost & Found',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 24),
              const SizedBox(width: 160, child: LinearProgressIndicator()),
              const SizedBox(height: 16),
              Text('Version 1.0', style: Theme.of(context).textTheme.bodySmall),
              const Spacer(),
              Text(
                '© Kiran Rana',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
