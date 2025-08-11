import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../core/bloc/network_status/network_status_bloc.dart';
import '../core/bloc/network_status/network_status_state.dart';

class NetworkStatusListener extends StatelessWidget {
  final Widget child;

  const NetworkStatusListener({Key? key, required this.child})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocListener<NetworkStatusBloc, NetworkStatusState>(
      listenWhen: (previous, current) =>
          previous.runtimeType != current.runtimeType,
      listener: (context, state) {
        if (state is NetworkOfflineState) {
          _showFloatingSnackBar(
              context, 'You are offline. Check your network.', Colors.white);
        } else if (state is NetworkOnlineState) {
          ScaffoldMessenger.of(context).hideCurrentSnackBar();
        }
      },
      child: child,
    );
  }

  void _showFloatingSnackBar(
      BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: const TextStyle(color: Colors.black, fontSize: 16),
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(days: 1), // Stays until manually removed
      ),
    );
  }
}
