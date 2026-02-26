import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../emergency/providers/emergency_provider.dart';
import '../../emergency/screens/sos_screen.dart';
import 'home_tab.dart';
import 'contacts_tab.dart';
import 'tools_tab.dart';
import 'profile_tab.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeTab(),
    const ContactsTab(),
    const ToolsTab(),
    const ProfileTab(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _showSOSMenu() {
    final emergencyProvider = context.read<EmergencyProvider>();

    if (emergencyProvider.isSOSActive) {
      // If SOS is already active, show SOS screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SOSScreen()),
      );
    } else {
      // Show SOS activation dialog
      _showSOSDialog();
    }
  }

  void _showSOSDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) => SingleChildScrollView(
          controller: scrollController,
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Activate SOS',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'This will alert your emergency contacts with your location',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                // SOS Button
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                    context.read<EmergencyProvider>().startSOSCountdown();
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SOSScreen()),
                    );
                  },
                  child: Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF3B30),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF3B30).withAlpha(102),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sos, size: 50, color: Colors.white),
                        Text(
                          'SOS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Tap to activate emergency alert',
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
                const SizedBox(height: 24),
                // Quick Actions
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _quickActionButton(
                      icon: Icons.phone,
                      label: 'Call',
                      onTap: () {
                        Navigator.pop(context);
                        // Make emergency call
                      },
                    ),
                    _quickActionButton(
                      icon: Icons.message,
                      label: 'Message',
                      onTap: () {
                        Navigator.pop(context);
                        // Send quick message
                      },
                    ),
                    _quickActionButton(
                      icon: Icons.share_location,
                      label: 'Share Location',
                      onTap: () {
                        Navigator.pop(context);
                        // Share location
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _quickActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFF3B30).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: const Color(0xFFFF3B30)),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      // assign an explicit heroTag here too so it doesn't clash with any
      // other FABs (even those that might accidentally reuse the default tag).
      floatingActionButton: Consumer<EmergencyProvider>(
        builder: (context, emergencyProvider, child) {
          return FloatingActionButton(
            heroTag: null, // disable Hero animation to avoid tag collisions
            onPressed: _showSOSMenu,
            backgroundColor: emergencyProvider.isSOSActive
                ? Colors.red
                : const Color(0xFFFF3B30),
            child: const Icon(Icons.sos, size: 30),
          );
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(0, Icons.home_outlined, Icons.home, 'Home'),
            _buildNavItem(
              1,
              Icons.contacts_outlined,
              Icons.contacts,
              'Contacts',
            ),
            const SizedBox(width: 48), // Space for FAB
            _buildNavItem(2, Icons.security_outlined, Icons.security, 'Tools'),
            _buildNavItem(3, Icons.person_outlined, Icons.person, 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData icon,
    IconData activeIcon,
    String label,
  ) {
    final isSelected = _currentIndex == index;
    return InkWell(
      onTap: () => _onTabTapped(index),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              color: isSelected ? const Color(0xFFFF3B30) : Colors.grey,
              size: 24,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? const Color(0xFFFF3B30) : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
