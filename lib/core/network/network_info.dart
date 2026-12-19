import 'package:connectivity_plus/connectivity_plus.dart';

abstract interface class INetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfo implements INetworkInfo {
  final Connectivity _connectivity;

  NetworkInfo({required this._connectivity});

  @override
  Future<bool> get isConnected async {
    // Returns a list, because a device can have wifi + mobile at once.
    final results = await _connectivity.checkConnectivity();
    return !results.contains(ConnectivityResult.none);
  }
}
