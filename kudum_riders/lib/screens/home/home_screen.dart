import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riders_app/consts.dart';
import 'package:riders_app/fragments/home/bookings_tab.dart';
import 'package:riders_app/fragments/home/offers_tab.dart';
import 'package:riders_app/fragments/home/home_tab.dart';
import 'package:riders_app/fragments/home/notifications_tab.dart';
import 'package:riders_app/providers/user_data_provider.dart';
import 'package:riders_app/screens/myaccount/my_account_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  static const route = "/home";

  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _tabs = [
    const HomeTab(),
    const BookingsTab(),
    const NotificationsTab(),
    const OffersTab(),
  ];

  @override
  void initState() {
    super.initState();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final userData = ref.watch(fetchUserDataProvider);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.white,
        actions: [
          Builder(builder: (context) {
            return GestureDetector(
              onTap: () {
                context.push(MyAccountScreen.route);
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                ),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(
                    "https://api.dicebear.com/9.x/pixel-art/png?seed=${userData.value?.email ?? "normal"}",
                  ),
                ),
              ),
            );
          }),
        ],
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Welcome,",
              textAlign: TextAlign.start,
              style: kCaption.copyWith(color: Colors.black),
            ),
            userData.when(data: (data) {

              final data0 = "${data.id}_general";
              FirebaseMessaging.instance.subscribeToTopic(data0);

              return Text(
                data.fullName!,
                style: kSubtitle.copyWith(
                  color: kPrimaryColor,
                  fontWeight: FontWeight.bold,
                ),
              );
            }, error: ((a, b) {
              return const Text("Pakalu Papito");
            }), loading: (() {
              return const Text("Loading... ");
            }))
          ],
        ),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _tabs,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: kPrimaryColor,
        unselectedItemColor: Colors.black.withOpacity(0.6),
        showUnselectedLabels: true,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.home_outlined, 0),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.drive_eta_outlined, 1),
            label: 'Bookings',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.notifications_outlined, 2),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: _buildNavIcon(Icons.local_offer_outlined, 3),
            label: 'Coupons',
          ),
        ],
      ),
    );
  }

  Widget _buildNavIcon(IconData iconData, int index) {
    return Container(
      padding:
          _selectedIndex == index ? const EdgeInsets.all(4) : EdgeInsets.zero,
      decoration: _selectedIndex == index
          ? BoxDecoration(
              color: kPrimaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            )
          : null,
      child: Icon(
        iconData,
        size: 26,
        color: _selectedIndex == index
            ? kPrimaryColor
            : Colors.black.withOpacity(0.6),
      ),
    );
  }
}
