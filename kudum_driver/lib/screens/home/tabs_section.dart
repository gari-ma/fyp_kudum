import 'package:flutter/material.dart';
import 'package:kudum_driver/screens/home/payment_history_tab.dart';
import 'package:kudum_driver/screens/home/reviewers_tab.dart';
import 'old_rides_tab.dart';

class TabContent extends StatefulWidget {
  const TabContent({super.key});

  @override
  _TabContentState createState() => _TabContentState();
}

class _TabContentState extends State<TabContent> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Enhanced TabBar with custom styling
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 5,
                offset: const Offset(0, 3), // creates a shadow effect
              ),
            ],
          ),
          child: TabBar(
            controller: _tabController,
            labelColor: Colors.blueAccent,
            unselectedLabelColor: Colors.black54,
            labelStyle: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.normal,
              fontSize: 14,
            ),
            indicatorPadding: const EdgeInsets.symmetric(horizontal: 16),
            indicatorColor: Colors.blue,
            tabs: const [
              Tab(text: 'Rides'),
              Tab(text: 'Reviews'),
              Tab(text: 'Payments'),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Add some spacing between the TabBar and content

        // TabBarView content with animation and proper padding
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: TabBarView(
              controller: _tabController,
              children: const [
                OldRidesTab(),
                ReviewsTab(),
                PaymentHistoryTab(),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
