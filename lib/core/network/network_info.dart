import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  final Connectivity connectivity;

  NetworkInfoImpl(this.connectivity);

  @override
  Future<bool> get isConnected async {
    final connectivityResult = await connectivity.checkConnectivity();

    // Log what we got
    print("🔌 Connectivity result: $connectivityResult");

    // Handle both list and single ConnectivityResult for compatibility
    if (connectivityResult is List<ConnectivityResult>) {
      // Newer versions return a list
      return connectivityResult.contains(ConnectivityResult.mobile) ||
          connectivityResult.contains(ConnectivityResult.wifi);
    } else if (connectivityResult is ConnectivityResult) {
      // Older versions return a single result
      return connectivityResult == ConnectivityResult.mobile ||
          connectivityResult == ConnectivityResult.wifi;
    }

    // Fallback: no connection
    return false;
  }
}
