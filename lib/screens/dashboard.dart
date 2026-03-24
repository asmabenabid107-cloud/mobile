import 'package:flutter/material.dart';
import '../core/api.dart';
import '../core/storage.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool loading = true;
  String msg = "";
  Map<String, dynamic>? me;

  @override
  void initState() {
    super.initState();
    loadMe();
  }

  Future<void> loadMe() async {
    setState(() {
      loading = true;
      msg = "";
    });

    try {
      final data = await Api.getJson("/auth/me", withAuth: true);
      setState(() => me = data);
    } on ApiException catch (e) {
      if (e.statusCode == 401) {
        await Storage.clearToken();
        if (!mounted) return;
        Navigator.pushNamedAndRemoveUntil(context, "/login", (_) => false);
        return;
      }
      setState(() => msg = e.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> logout() async {
    await Storage.clearToken();
    if (!mounted) return;
    Navigator.pushNamedAndRemoveUntil(context, "/", (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final name = me?["name"]?.toString() ?? "—";
    final email = me?["email"]?.toString() ?? "—";
    final role = (me?["role"]?.toString() ?? "courier").toUpperCase();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard Livreur", style: TextStyle(fontWeight: FontWeight.w900)),
        actions: [
          IconButton(onPressed: loadMe, icon: const Icon(Icons.refresh)),
          IconButton(onPressed: logout, icon: const Icon(Icons.logout)),
          const SizedBox(width: 8),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (msg.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
                      ),
                      child: Text(msg, style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  if (msg.isNotEmpty) const SizedBox(height: 12),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: const Color(0x262D5BFF),
                              border: Border.all(color: const Color(0x402D5BFF)),
                            ),
                            child: const Center(
                              child: Text('MZ', style: TextStyle(fontWeight: FontWeight.w900)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                                const SizedBox(height: 2),
                                Opacity(opacity: 0.85, child: Text(email)),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(999),
                                    border: Border.all(color: const Color(0x24FFFFFF)),
                                    color: const Color(0x10FFFFFF),
                                  ),
                                  child: Text(role, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 12)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: const [
                      Expanded(child: _StatCard(title: "Livraisons", value: "—")),
                      SizedBox(width: 10),
                      Expanded(child: _StatCard(title: "En cours", value: "—")),
                      SizedBox(width: 10),
                      Expanded(child: _StatCard(title: "Livrées", value: "—")),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            Opacity(opacity: 0.75, child: Text(title, style: const TextStyle(fontWeight: FontWeight.w800))),
          ],
        ),
      ),
    );
  }
}