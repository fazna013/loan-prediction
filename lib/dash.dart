import 'package:flutter/material.dart';
import 'package:flutter_demo/main.dart';
import 'alert.dart';

void main() {
  runApp(const MyApp());
}

class CrediLensColors {
  static const primary = Color(0xFF00412F);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFF0F5A43);
  static const secondaryContainer = Color(0xFFCDE9DA);
  static const onSecondaryContainer = Color(0xFF1D352B);
  static const success = Color(0xFF0F5A43);
  static const successContainer = Color(0xFFACF1D2);
  static const onSuccessContainer = Color(0xFF002116);
  static const errorContainer = Color(0xFFFFDAD6);
  static const onErrorContainer = Color(0xFF93000A);
  static const surface = Color(0xFFF8FAF6);
  static const surfaceLow = Color(0xFFF2F4F0);
  static const surfaceLowest = Color(0xFFFFFFFF);
  static const onSurface = Color(0xFF191C1A);
  static const onSurfaceVariant = Color(0xFF3F4944);
  static const outlineVariant = Color(0xFFBFC9C2);
}


// Dashboard Screen
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: CrediLensColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: CrediLensColors.outlineVariant,
          ),
        ),
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: CrediLensColors.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(
                Icons.analytics,
                size: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'CrediLens AI',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: CrediLensColors.primary,
              ),
            ),
          ],
        ),
        actions: [
          Stack(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: CrediLensColors.surfaceLowest,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: CrediLensColors.outlineVariant,
                  ),
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.notifications_outlined,
                    size: 20,
                  ),
                  color: CrediLensColors.onSurface,
                  onPressed: () {},
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: CrediLensColors.success,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
          Container(
            width: 40,
            height: 40,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: CrediLensColors.secondaryContainer,
              shape: BoxShape.circle,
              border: Border.all(
                color: CrediLensColors.outlineVariant,
              ),
            ),
            alignment: Alignment.center,
            child: const Text(
              'AM',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: CrediLensColors.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Personalized Welcome
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Good morning, Arjun Mehta',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: CrediLensColors.onSurfaceVariant,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Loan readiness',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: CrediLensColors.onSurface,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: CrediLensColors.surfaceLow,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: CrediLensColors.outlineVariant,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: CrediLensColors.success,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Model Ready',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: CrediLensColors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Latest AI Prediction Card
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: CrediLensColors.primaryContainer,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'LATEST AI PREDICTION',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.6,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                      Text(
                        'PRED-0419',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      const Text(
                        '88%',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: CrediLensColors.successContainer,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 14,
                              color: CrediLensColors.onSuccessContainer,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Likely Eligible',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: CrediLensColors.onSuccessContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'Personal Loan · \$18,500 over 36 mo. Strong debt-to-income ratio (24%) and 742 credit score.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: Colors.white.withValues(alpha: 0.9),
                    ),
                  ),

                  const SizedBox(height: 16),

                  Divider(
                    height: 1,
                    color: Colors.white.withValues(alpha: 0.2),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Dec 08, 2026',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.9),
                        ),
                      ),
                      FilledButton.icon(
                        onPressed: () {},
                        style: FilledButton.styleFrom(
                          backgroundColor: CrediLensColors.surface,
                          foregroundColor: CrediLensColors.primary,
                          shape: const StadiumBorder(),
                        ),
                        iconAlignment: IconAlignment.end,
                        icon: const Icon(
                          Icons.arrow_forward,
                          size: 16,
                        ),
                        label: const Text(
                          'View Full Report',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Quick Tools
            const Text(
              'Quick tools',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: CrediLensColors.onSurface,
              ),
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                Expanded(
                  child: _QuickToolCard(
                    icon: Icons.fact_check_outlined,
                    title: 'Check Eligibility',
                    subtitle: 'Run a new AI pre-check.',
                    onTap: () {},
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _QuickToolCard(
                    icon: Icons.calculate_outlined,
                    title: 'EMI Calculator',
                    subtitle: 'Est. \$589/mo at 9.2% APR.',
                    onTap: () {},
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Recent Activity
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Recent activity',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: CrediLensColors.onSurface,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AlertPage(),
                      )
                    );
                  },
                  child: const Text(
                    'See all',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: CrediLensColors.primary,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            Container(
              decoration: BoxDecoration(
                color: CrediLensColors.surfaceLowest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: CrediLensColors.outlineVariant,
                ),
              ),
              child: const Column(
                children: [
                  _ActivityRow(
                    title: 'Personal Loan',
                    statusLabel: 'Likely Eligible',
                    statusBg: CrediLensColors.successContainer,
                    statusFg: CrediLensColors.onSuccessContainer,
                    subtitle: '\$18,500 · 36 mo · Dec 08, 2026',
                  ),
                  Divider(
                    height: 1,
                    color: CrediLensColors.outlineVariant,
                  ),
                  _ActivityRow(
                    title: 'EMI Estimate',
                    statusLabel: 'Saved',
                    statusBg: CrediLensColors.secondaryContainer,
                    statusFg: CrediLensColors.onSecondaryContainer,
                    subtitle: '\$589/mo · 9.2% APR · Dec 06, 2026',
                  ),
                  Divider(
                    height: 1,
                    color: CrediLensColors.outlineVariant,
                  ),
                  _ActivityRow(
                    title: 'Home Renovation',
                    statusLabel: 'Not Eligible',
                    statusBg: CrediLensColors.errorContainer,
                    statusFg: CrediLensColors.onErrorContainer,
                    subtitle: '\$42,000 · 60 mo · Nov 24, 2026',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(
              color: CrediLensColors.outlineVariant,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          backgroundColor: CrediLensColors.surfaceLowest,
          indicatorColor: CrediLensColors.secondaryContainer,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Dashboard',
            ),
            NavigationDestination(
              icon: Icon(Icons.assignment_outlined),
              label: 'Predict',
            ),
            NavigationDestination(
              icon: Icon(Icons.calculate_outlined),
              label: 'EMI',
            ),
            NavigationDestination(
              icon: Icon(Icons.history),
              label: 'History',
            ),
          ],
        ),
      ),
    );
  }
}

// Quick Tool Card
class _QuickToolCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickToolCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: CrediLensColors.surfaceLowest,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: CrediLensColors.outlineVariant,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(
                  icon,
                  color: CrediLensColors.primary,
                  size: 24,
                ),
                const Icon(
                  Icons.arrow_forward,
                  color: CrediLensColors.onSurfaceVariant,
                  size: 18,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: CrediLensColors.onSurface,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 14,
                color: CrediLensColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Activity Row
class _ActivityRow extends StatelessWidget {
  final String title;
  final String statusLabel;
  final Color statusBg;
  final Color statusFg;
  final String subtitle;

  const _ActivityRow({
    required this.title,
    required this.statusLabel,
    required this.statusBg,
    required this.statusFg,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: CrediLensColors.onSurface,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: statusBg,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          statusLabel,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: statusFg,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: CrediLensColors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: CrediLensColors.onSurfaceVariant,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
