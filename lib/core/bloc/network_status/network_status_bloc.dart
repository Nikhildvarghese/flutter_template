import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'network_status_event.dart';
import 'network_status_state.dart';
import '../../network/network_status_service.dart';

class NetworkStatusBloc extends Bloc<NetworkStatusEvent, NetworkStatusState> {
  final NetworkStatusService _service;
  late final StreamSubscription _subscription;

  NetworkStatusBloc(this._service) : super(NetworkOnlineState()) {
    on<NetworkStatusChanged>((event, emit) {
      if (event.isOnline) {
        emit(NetworkOnlineState());
      } else {
        emit(NetworkOfflineState());
      }
    });

    _subscription = _service.status.listen((status) {
      add(NetworkStatusChanged(status == NetworkStatus.online));
    });
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}
