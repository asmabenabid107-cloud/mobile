import 'dart:async';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool introDone = false;

  Timer? _timer;
  int _tick = 0;

  int colis = 0;
  int partenaires = 0;
  int satisfaction = 0;
  int villes = 0;

  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(milliseconds: 2600), () {
      if (!mounted) return;
      setState(() => introDone = true);
    });

    _timer = Timer.periodic(const Duration(milliseconds: 40), (_) {
      _tick += 10;

      final nextColis = _tick * 5;
      final nextPartenaires = (_tick / 2).clamp(0, 35).toInt();
      final nextSatisfaction = _tick.clamp(0, 98);
      final nextVilles = (_tick / 30).clamp(0, 3).toInt();

      if (!mounted) return;
      setState(() {
        colis = nextColis;
        partenaires = nextPartenaires;
        satisfaction = nextSatisfaction;
        villes = nextVilles;
      });

      if (_tick >= 100) _timer?.cancel();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (_, c) {
            final maxW = c.maxWidth;
            final contentW = maxW > 1040 ? 1040.0 : maxW; // comme web (min(1040px, 92vw))

            return Align(
              alignment: Alignment.topCenter,
              child: SizedBox(
                width: contentW,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _NavBar(
                        onRegister: () => Navigator.pushNamed(context, '/register'),
                        onLogin: () => Navigator.pushNamed(context, '/login'),
                      ),
                      const SizedBox(height: 18),

                      _Hero(introDone: introDone),
                      const SizedBox(height: 18),

                      _StatsGrid(
                        colis: colis,
                        partenaires: partenaires,
                        satisfaction: satisfaction,
                        villes: villes,
                      ),
                      const SizedBox(height: 18),

                      const _Section(
                        title: 'Nos Services',
                        children: [
                          _ListItem('🚚 Livraison e-commerce (B2C)'),
                          _ListItem('📦 Collecte & expédition'),
                          _ListItem('📍 Suivi des colis'),
                          _ListItem('🛡️ Transport sécurisé produits fragiles'),
                        ],
                      ),
                      const SizedBox(height: 18),

                      const _Section(
                        title: 'Technologie & Innovation',
                        children: [
                          Text(
                            "Inscription puis validation admin. Email envoyé après validation. Connexion puis dashboard.",
                            style: TextStyle(height: 1.7, fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 10),
                          _ListItem('📱 Application mobile livreur'),
                          _ListItem('⚡ Mise à jour rapide des statuts'),
                        ],
                      ),
                      const SizedBox(height: 18),

                      const _Section(
                        title: 'Zones couvertes',
                        children: [
                          _ListItem('📍 Kairouan'),
                          _ListItem('📍 Sousse'),
                          _ListItem('🇹🇳 Livraison nationale via partenaires'),
                        ],
                      ),
                      const SizedBox(height: 18),

                      _CTABox(onRegister: () => Navigator.pushNamed(context, '/register')),
                      const SizedBox(height: 18),

                      const _Section(
                        title: 'Contact',
                        children: [
                          _ListItem('📞 Téléphone: +216 XX XXX XXX'),
                          _ListItem('✉️ Email: contact@mzlogistic.tn'),
                          _ListItem('📍 Adresse: Kairouan, Tunisie'),
                        ],
                      ),
                      const SizedBox(height: 14),

                      Opacity(
                        opacity: 0.7,
                        child: Text(
                          "© ${DateTime.now().year} MZ Logistic — Tous droits réservés.",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/* ---------------- NAVBAR (style web) ---------------- */

class _NavBar extends StatelessWidget {
  final VoidCallback onRegister;
  final VoidCallback onLogin;

  const _NavBar({required this.onRegister, required this.onLogin});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xB3070B14),
        border: Border.all(color: const Color(0x24FFFFFF)),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const _NavDot(),
          const SizedBox(width: 10),
          const Text('MZ Logistic', style: TextStyle(fontWeight: FontWeight.w900)),
          const Spacer(),
          OutlinedButton(
            onPressed: onLogin,
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              side: const BorderSide(color: Color(0x24FFFFFF)),
            ),
            child: const Text('Se connecter'),
          ),
          const SizedBox(width: 10),
          FilledButton(
            onPressed: onRegister,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            ),
            child: const Text("S'inscrire"),
          ),
        ],
      ),
    );
  }
}

class _NavDot extends StatelessWidget {
  const _NavDot();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: const Color(0xFF7AA2FF),
        boxShadow: const [BoxShadow(color: Color(0x337AA2FF), blurRadius: 0, spreadRadius: 6)],
      ),
    );
  }
}

/* ---------------- HERO ---------------- */

class _Hero extends StatelessWidget {
  final bool introDone;
  const _Hero({required this.introDone});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final small = w < 520;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0x24FFFFFF)),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0B1430), Color(0xFF070B14)],
        ),
      ),
      child: Stack(
        children: [
          AnimatedOpacity(
            opacity: introDone ? 0 : 1,
            duration: const Duration(milliseconds: 500),
            child: SizedBox(
              height: 260,
              child: Stack(
                children: [
                  const Positioned(left: 0, right: 0, bottom: 0, child: _Road()),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: -120, end: MediaQuery.of(context).size.width + 120),
                    duration: const Duration(milliseconds: 2400),
                    curve: Curves.easeInOut,
                    builder: (_, x, __) {
                      return Positioned(
                        bottom: 44,
                        left: x,
                        child: const Text('🚚', style: TextStyle(fontSize: 56)),
                      );
                    },
                  ),
                  const Positioned.fill(
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('MZ Logistic', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900)),
                          SizedBox(height: 8),
                          Opacity(opacity: 0.85, child: Text('Transport • Suivi • Fiabilité')),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          AnimatedOpacity(
            opacity: introDone ? 1 : 0,
            duration: const Duration(milliseconds: 500),
            child: Column(
              children: [
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    _LogoBadge(),
                    SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('MZ Logistic', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                        SizedBox(height: 2),
                        Opacity(opacity: 0.85, child: Text('Application Livreur')),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Inscris-toi, attends la confirmation admin, puis connecte-toi.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, height: 1.5),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  alignment: WrapAlignment.center,
                  children: [
                    FilledButton(
                      onPressed: () => Navigator.pushNamed(context, '/register'),
                      child: const Text("S'inscrire"),
                    ),
                    OutlinedButton(
                      onPressed: () => Navigator.pushNamed(context, '/login'),
                      child: const Text('Se connecter'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: small ? 1 : 3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: small ? 3.2 : 1.25,
                  children: const [
                    _FeatureCard(title: '📦 Suivi clair', text: 'Statut terrain en temps réel.'),
                    _FeatureCard(title: '⚡ Rapidité', text: 'Mise à jour immédiate.'),
                    _FeatureCard(title: '🔐 Sécurité', text: 'Validation admin + email.'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Road extends StatelessWidget {
  const _Road();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 86,
      decoration: BoxDecoration(
        color: const Color(0x59000000),
        border: const Border(top: BorderSide(color: Color(0x24FFFFFF))),
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }
}

class _LogoBadge extends StatelessWidget {
  const _LogoBadge();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: const Color(0x402D5BFF),
        border: Border.all(color: const Color(0x662D5BFF)),
      ),
      child: const Center(child: Text('MZ', style: TextStyle(fontWeight: FontWeight.w900))),
    );
  }
}

/* ---------------- STATS ---------------- */

class _StatsGrid extends StatelessWidget {
  final int colis;
  final int partenaires;
  final int satisfaction;
  final int villes;

  const _StatsGrid({
    required this.colis,
    required this.partenaires,
    required this.satisfaction,
    required this.villes,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (_, c) {
      final cols = c.maxWidth >= 860 ? 4 : 2;

      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0x24FFFFFF)),
          color: const Color(0x0FFFFFFF),
        ),
        child: GridView.count(
          crossAxisCount: cols,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: cols == 4 ? 1.9 : 2.0,
          children: [
            _StatBox(value: '+$colis', label: 'Colis livrés'),
            _StatBox(value: '+$partenaires', label: 'Partenaires'),
            _StatBox(value: '$satisfaction%', label: 'Satisfaction client'),
            _StatBox(value: '$villes', label: 'Villes couvertes'),
          ],
        ),
      );
    });
  }
}

class _StatBox extends StatelessWidget {
  final String value;
  final String label;
  const _StatBox({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x24FFFFFF)),
        color: const Color(0x14000000),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
              color: Color(0xFF7AA2FF),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Opacity(
            opacity: 0.75,
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/* ---------------- SECTIONS ---------------- */

class _CTABox extends StatelessWidget {
  final VoidCallback onRegister;
  const _CTABox({required this.onRegister});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x24FFFFFF)),
        color: const Color(0x0FFFFFFF),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Prêt à commencer ?', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        const SizedBox(height: 10),
        const Text(
          "Après inscription, le compte doit être approuvé par l’admin. Un email sera envoyé après validation.",
          style: TextStyle(height: 1.6, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 14),
        FilledButton(onPressed: onRegister, child: const Text('Créer un compte livreur')),
      ]),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _Section({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x24FFFFFF)),
        color: const Color(0x0FFFFFFF),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

class _ListItem extends StatelessWidget {
  final String text;
  const _ListItem(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0x24FFFFFF)),
        color: const Color(0x14000000),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w700, height: 1.4)),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final String title;
  final String text;
  const _FeatureCard({required this.title, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x24FFFFFF)),
        color: const Color(0x0FFFFFFF),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          Opacity(opacity: 0.86, child: Text(text, style: const TextStyle(height: 1.5))),
        ],
      ),
    );
  }
}