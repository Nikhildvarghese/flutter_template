import 'package:equatable/equatable.dart';

abstract class NetworkStatusEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class NetworkStatusChanged extends NetworkStatusEvent {
  final bool isOnline;

  NetworkStatusChanged(this.isOnline);

  @override
  List<Object?> get props => [isOnline];
}
