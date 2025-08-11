import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

enum NetworkStatus { online, offline }

class NetworkStatusService {
  final Connectivity _connectivity;
  final InternetConnectionChecker _checker;
  late final StreamController<NetworkStatus> _controller;

  NetworkStatusService({
    required Connectivity connectivity,
    required InternetConnectionChecker checker,
  })  : _connectivity = connectivity,
        _checker = checker {
    _controller = StreamController<NetworkStatus>.broadcast();
    _init();
  }

  Stream<NetworkStatus> get status async* {
    yield* _controller.stream;
  }

  void _init() {
    _connectivity.onConnectivityChanged.listen((result) async {
      final hasInternet = await _checker.hasConnection;
      _controller.add(
        hasInternet ? NetworkStatus.online : NetworkStatus.offline,
      );
    });

    // Initial check
    _checker.onStatusChange.listen((status) {
      _controller.add(
        status == InternetConnectionStatus.connected
            ? NetworkStatus.online
            : NetworkStatus.offline,
      );
    });
  }

  void dispose() {
    _controller.close();
  }
}
