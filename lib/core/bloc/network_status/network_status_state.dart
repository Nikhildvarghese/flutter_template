import 'package:equatable/equatable.dart';

abstract class NetworkStatusState extends Equatable {
  @override
  List<Object?> get props => [];
}

class NetworkOnlineState extends NetworkStatusState {}

class NetworkOfflineState extends NetworkStatusState {}
