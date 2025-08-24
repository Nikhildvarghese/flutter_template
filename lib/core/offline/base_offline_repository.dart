import 'sync_policy.dart';

abstract class BaseOfflineRepository<T> {
  final SyncPolicy policy;

  BaseOfflineRepository(this.policy);

  Future<List<T>> getAll(); // local or remote
  Future<void> save(T data); // local + queue if offline
  Future<void> sync(); // push local → server
}
