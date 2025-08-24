import 'dart:async';
import 'package:flutter_template/core/bloc/network_status/network_status_state.dart';

import '../bloc/network_status/network_status_bloc.dart';
import 'pending_operation.dart';

abstract class OfflineSyncManager {
  Future<void> addOperation(PendingOperation op);
  Future<void> retryPendingOperations();
  Stream<List<PendingOperation>> watchPendingOperations();
}

class OfflineSyncManagerImpl implements OfflineSyncManager {
  final NetworkStatusBloc networkBloc;
  final List<PendingOperation> _queue = [];
  late final StreamSubscription _subscription;

  OfflineSyncManagerImpl({required this.networkBloc}) {
    // Listen to online/offline changes
    _subscription = networkBloc.stream.listen((state) {
      if (state is NetworkOnlineState) {
        retryPendingOperations();
      }
    });
  }

  @override
  Future<void> addOperation(PendingOperation op) async {
    _queue.add(op);
  }

  @override
  Future<void> retryPendingOperations() async {
    // In real project, replace with API retry logic
    for (final op in List.of(_queue)) {
      try {
        // TODO: integrate with NetworkClient
        print("Retrying operation: ${op.type} ${op.endpoint}");
        _queue.remove(op);
      } catch (e) {
        // Leave in queue if still failing
      }
    }
  }

  @override
  Stream<List<PendingOperation>> watchPendingOperations() async* {
    yield _queue;
  }

  void dispose() {
    _subscription.cancel();
  }
}
