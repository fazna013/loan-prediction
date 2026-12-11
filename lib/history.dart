
import 'package:material_ui/material_ui.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  static const primary = Color(0xFF00412F);
  static const background = Color(0xFFF8FAF6);
  static const secondary = Color(0xFFCDE9DA);

  final searchController = TextEditingController();

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> history = [
    {
      'id': 'CL1001',
      'type': 'Personal Loan',
      'amount': 300000,
      'date': '10 Dec 2026',
      'status': 'Eligible',
      'interest': '8.5%',
      'tenure': '5 Years',
      'income': 45000,
      'employment': 'Salaried',
    },
    {
      'id': 'CL1002',
      'type': 'Home Loan',
      'amount': 1500000,
      'date': '05 Dec 2026',
      'status': 'Not Eligible',
      'interest': '9.2%',
      'tenure': '15 Years',
      'income': 25000,
      'employment': 'Self Employed',
    },
    {
      'id': 'CL1003',
      'type': 'Education Loan',
      'amount': 500000,
      'date': '28 Nov 2026',
      'status': 'Eligible',
      'interest': '7.5%',
      'tenure': '7 Years',
      'income': 60000,
      'employment': 'Salaried',
    },
    {
      'id': 'CL1004',
      'type': 'Personal Loan',
      'amount': 200000,
      'date': '20 Nov 2026',
      'status': 'Pending',
      'interest': '10%',
      'tenure': '3 Years',
      'income': 30000,
      'employment': 'Self Employed',
    },
  ];

  List<Map<String, dynamic>> get filteredHistory {
    return history.where((item) {
      final matchesFilter = selectedFilter == 'All' ||
          item['status'] == selectedFilter;

      final matchesSearch = item['type']
              .toString()
              .toLowerCase()
              .contains(searchController.text.toLowerCase()) ||
          item['id']
              .toString()
              .toLowerCase()
              .contains(searchController.text.toLowerCase());

      return matchesFilter && matchesSearch;
    }).toList();
  }

  Color statusColor(String status) {
    switch (status) {
      case 'Eligible':
        return Colors.green;
      case 'Not Eligible':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  void showDetails(Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Prediction Details',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              detailRow('Application ID', item['id']),
              detailRow('Loan Type', item['type']),
              detailRow(
                'Loan Amount',
                '₹${item['amount']}',
              ),
              detailRow('Application Date', item['date']),
              detailRow('Monthly Income', '₹${item['income']}'),
              detailRow('Employment', item['employment']),
              detailRow('Interest Rate', item['interest']),
              detailRow('Loan Tenure', item['tenure']),

              const SizedBox(height: 15),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: statusColor(item['status']).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  'Prediction: ${item['status']}',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: statusColor(item['status']),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                'This is an AI-generated preliminary estimate, '
                'not an actual bank decision.',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        );
      },
    );
  }

  Widget detailRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.grey),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget historyCard(Map<String, dynamic> item) {
    final color = statusColor(item['status']);

    return GestureDetector(
      onTap: () => showDetails(item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: secondary),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                    color: secondary,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.receipt_long_outlined,
                    color: primary,
                  ),
                ),

                const SizedBox(width: 13),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['type'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: primary,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        item['id'],
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item['status'],
                    style: TextStyle(
                      color: color,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Loan Amount',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '₹${item['amount']}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: primary,
                      ),
                    ),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    const Text(
                      'Date',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      item['date'],
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            const Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'View Details',
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                SizedBox(width: 5),
                Icon(
                  Icons.arrow_forward_ios,
                  color: primary,
                  size: 12,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      appBar: AppBar(
        title: const Text(
          'Prediction History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search loan history...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: primary,
                ),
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
              ),
            ),
          ),

          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              children: ['All', 'Eligible', 'Not Eligible', 'Pending']
                  .map((filter) {
                final selected = selectedFilter == filter;

                return Padding(
                  padding: const EdgeInsets.only(right: 9),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    selectedColor: secondary,
                    backgroundColor: Colors.white,
                    labelStyle: TextStyle(
                      color: selected ? primary : Colors.grey,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: filteredHistory.isEmpty
                ? const Center(
                    child: Text(
                      'No prediction history found.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    itemCount: filteredHistory.length,
                    itemBuilder: (context, index) {
                      return historyCard(filteredHistory[index]);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
