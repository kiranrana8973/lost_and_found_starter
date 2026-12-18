import 'package:lost_and_found_starter/app/app.dart';
import 'package:lost_and_found_starter/app/di/service_locator.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const App());
}
