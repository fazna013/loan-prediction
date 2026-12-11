
import 'package:flutter/material.dart';

class AlertPage extends StatelessWidget {
  const AlertPage({super.key});

  static const primary = Color(0xFF00412F);
  static const background = Color(0xFFF8FAF6);

  final List<Map<String, dynamic>> alerts = const [
    {
      'title': 'Welcome to Finora AI',
      'message': 'Your account is ready to use.',
      'time': 'Just now',
      'icon': Icons.person_outline,
    },
    {
      'title': 'Loan application reminder',
      'message': 'Complete your loan details to get a prediction.',
      'time': 'Today',
      'icon': Icons.description_outlined,
    },
    {
      'title': 'Prediction available',
      'message': 'Your latest loan eligibility result is ready.',
      'time': 'Yesterday',
      'icon': Icons.analytics_outlined,
    },
    {
      'title': 'Profile update',
      'message': 'Keep your profile information updated.',
      'time': '2 days ago',
      'icon': Icons.account_circle_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        title: const Text(
          'Alerts & Notifications',
          style: TextStyle(
            color: primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: primary),
      ),

      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            'Recent notifications',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: primary,
            ),
          ),

          const SizedBox(height: 18),

          ...alerts.map((alert) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFFBFC9C2),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: const Color(0xFFCDE9DA),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      alert['icon'] as IconData,
                      color: primary,
                    ),
                  ),

                  const SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          alert['title'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: primary,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          alert['message'] as String,
                          style: const TextStyle(
                            color: Color(0xFF64716A),
                            height: 1.4,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          alert['time'] as String,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const Icon(
                    Icons.circle,
                    size: 9,
                    color: primary,
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
