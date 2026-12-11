
import 'package:flutter/material.dart';

class EmiPage extends StatefulWidget {
  const EmiPage({super.key});

  @override
  State<EmiPage> createState() => _EmiPageState();
}

class _EmiPageState extends State<EmiPage> {
  static const primary = Color(0xFF00412F);
  static const background = Color(0xFFF8FAF6);
  static const secondary = Color(0xFFCDE9DA);

  final amountController = TextEditingController(text: '500000');
  final rateController = TextEditingController(text: '8.5');
  final tenureController = TextEditingController(text: '5');

  double emi = 0;
  double totalInterest = 0;
  double totalPayment = 0;
  bool calculated = false;

  void calculateEMI() {
    double principal =
        double.tryParse(amountController.text) ?? 0;
    double annualRate =
        double.tryParse(rateController.text) ?? 0;
    double years =
        double.tryParse(tenureController.text) ?? 0;

    if (principal <= 0 || annualRate < 0 || years <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter valid loan details'),
        ),
      );
      return;
    }

    double monthlyRate = annualRate / 12 / 100;
    int months = (years * 12).round();

    double result;

    if (monthlyRate == 0) {
      result = principal / months;
    } else {
      double factor = 1 + monthlyRate;
      double power = 1;

      for (int i = 0; i < months; i++) {
        power *= factor;
      }

      result = principal *
          monthlyRate *
          power /
          (power - 1);
    }

    setState(() {
      emi = result;
      totalPayment = result * months;
      totalInterest = totalPayment - principal;
      calculated = true;
    });
  }

  String formatCurrency(double value) {
    return '₹${value.toStringAsFixed(2)}';
  }

  Widget inputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
            color: primary,
          ),
        ),
        const SizedBox(height: 9),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, color: primary),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: secondary),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: secondary),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: primary,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget resultTile(String title, String value,
      {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: highlight ? primary : Colors.black54,
                fontWeight:
                    highlight ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: primary,
              fontWeight: FontWeight.bold,
              fontSize: highlight ? 19 : 15,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    rateController.dispose();
    tenureController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'EMI Calculator',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Calculate Your EMI',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: primary,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Estimate your monthly loan repayment easily.',
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 28),

            inputField(
              label: 'Loan Amount (₹)',
              hint: 'Enter loan amount',
              controller: amountController,
              icon: Icons.currency_rupee,
            ),

            const SizedBox(height: 22),

            inputField(
              label: 'Annual Interest Rate (%)',
              hint: 'Enter interest rate',
              controller: rateController,
              icon: Icons.percent,
            ),

            const SizedBox(height: 22),

            inputField(
              label: 'Loan Tenure (Years)',
              hint: 'Enter loan duration',
              controller: tenureController,
              icon: Icons.calendar_month_outlined,
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: calculateEMI,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Calculate EMI',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            if (calculated) ...[
              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: secondary,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Your Monthly EMI',
                      style: TextStyle(
                        color: primary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      formatCurrency(emi),
                      style: const TextStyle(
                        color: primary,
                        fontSize: 29,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 22),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: secondary),
                ),
                child: Column(
                  children: [
                    resultTile(
                      'Loan Amount',
                      formatCurrency(
                        double.parse(amountController.text),
                      ),
                    ),

                    const Divider(),

                    resultTile(
                      'Total Interest',
                      formatCurrency(totalInterest),
                    ),

                    const Divider(),

                    resultTile(
                      'Total Repayment',
                      formatCurrency(totalPayment),
                      highlight: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'Note: This is an estimated EMI calculation. '
                'Actual loan terms may differ depending on the lender.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
