import 'dart:io';

class ApiEndpoints {
  ApiEndpoints._();

  // true  = real iPhone or Android phone
  // false = iOS simulator or Android emulator
  static const bool isPhysicalDevice = false;

  // Your computer's Wi-Fi IP. It can change, so check it with:
  // ipconfig getifaddr en0
  static const String _computerIp = '192.168.2.210';

  static String get _host {
    if (isPhysicalDevice) return _computerIp;
    if (Platform.isAndroid) return '10.0.2.2'; // Android emulator
    return 'localhost'; // iOS simulator
  }

  static String get baseUrl => 'http://$_host:3000/api/v1';

  static const String batches = '/batches';
  static const String register = '/auth/register';
  static const String login = '/auth/login';
}
