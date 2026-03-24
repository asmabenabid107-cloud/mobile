import 'package:flutter/material.dart';
import '../core/storage.dart';

class BootScreen extends StatefulWidget {
  final String initialRoute;
  const BootScreen({super.key, required this.initialRoute});

  @override
  State<BootScreen> createState() => _BootScreenState();
}

class _BootScreenState extends State<BootScreen> {
  @override
  void initState() {
    super.initState();
    _boot();
  }

  Future<void> _boot() async {
    String? token;
    try {
      token = await Storage.getToken();
    } catch (_) {
      token = null;
    }

    if (!mounted) return;

    final loggedIn = token != null && token.trim().isNotEmpty;
    final target = loggedIn ? '/dashboard' : widget.initialRoute;

    Navigator.pushNamedAndRemoveUntil(context, target, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}