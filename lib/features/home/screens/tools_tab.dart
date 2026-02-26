import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ToolsTab extends StatelessWidget {
  const ToolsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Safety Tools')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Emergency Numbers Section
            _buildSectionTitle('Emergency Numbers'),
            const SizedBox(height: 12),
            _buildEmergencyNumbers(),
            const SizedBox(height: 24),

            // Safety Features Section
            _buildSectionTitle('Safety Features'),
            const SizedBox(height: 12),
            _buildSafetyFeatures(context),
            const SizedBox(height: 24),

            // Fake Call Section
            _buildSectionTitle('Fake Call'),
            const SizedBox(height: 12),
            _buildFakeCallSection(context),
            const SizedBox(height: 24),

            // Evidence Collection Section
            _buildSectionTitle('Evidence Collection'),
            const SizedBox(height: 12),
            _buildEvidenceSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildEmergencyNumbers() {
    final emergencyNumbers = [
      {
        'name': 'Police',
        'number': '100',
        'icon': Icons.local_police,
        'color': Colors.blue,
      },
      {
        'name': 'Ambulance',
        'number': '102',
        'icon': Icons.medical_services,
        'color': Colors.red,
      },
      {
        'name': 'Fire',
        'number': '101',
        'icon': Icons.local_fire_department,
        'color': Colors.orange,
      },
      {
        'name': 'Women Helpline',
        'number': '1091',
        'icon': Icons.woman,
        'color': Colors.purple,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.5,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: emergencyNumbers.length,
      itemBuilder: (context, index) {
        final item = emergencyNumbers[index];
        return _emergencyNumberCard(
          name: item['name'] as String,
          number: item['number'] as String,
          icon: item['icon'] as IconData,
          color: item['color'] as Color,
        );
      },
    );
  }

  Widget _emergencyNumberCard({
    required String name,
    required String number,
    required IconData icon,
    required Color color,
  }) {
    return InkWell(
      onTap: () async {
        final Uri phoneUri = Uri(scheme: 'tel', path: number);
        if (await canLaunchUrl(phoneUri)) {
          await launchUrl(phoneUri);
        }
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              name,
              style: TextStyle(fontWeight: FontWeight.w600, color: color),
            ),
            Text(
              number,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSafetyFeatures(BuildContext context) {
    final features = [
      {
        'name': 'Share Location',
        'icon': Icons.share_location,
        'color': Colors.blue,
        'page': null,
      },
      {
        'name': 'Safe Journey',
        'icon': Icons.directions,
        'color': Colors.green,
        'page': null,
      },
      {
        'name': 'Check In',
        'icon': Icons.check_circle,
        'color': Colors.orange,
        'page': null,
      },
      {
        'name': 'Safe Places',
        'icon': Icons.location_on,
        'color': Colors.purple,
        'page': null,
      },
      {
        'name': 'Incident Report',
        'icon': Icons.report,
        'color': Colors.red,
        'page': null,
      },
      {
        'name': 'Self Defense',
        'icon': Icons.self_improvement,
        'color': Colors.teal,
        'page': null,
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 0.9,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: features.length,
      itemBuilder: (context, index) {
        final item = features[index];
        return _safetyFeatureCard(
          name: item['name'] as String,
          icon: item['icon'] as IconData,
          color: item['color'] as Color,
          onTap: () {
            // Navigate to feature
          },
        );
      },
    );
  }

  Widget _safetyFeatureCard({
    required String name,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFakeCallSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.phone_callback,
                color: Colors.blue,
                size: 32,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Fake Call',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Need to escape a situation?',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {
                _showFakeCallDialog(context);
              },
              child: const Text('Activate'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEvidenceSection(BuildContext context) {
    final evidenceTools = [
      {'name': 'Audio\nRecording', 'icon': Icons.mic, 'color': Colors.red},
      {
        'name': 'Video\nRecording',
        'icon': Icons.videocam,
        'color': Colors.orange,
      },
      {
        'name': 'Take\nPhotos',
        'icon': Icons.camera_alt,
        'color': Colors.purple,
      },
    ];

    return Row(
      children: evidenceTools.map((tool) {
        return Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _evidenceToolCard(
              name: tool['name'] as String,
              icon: tool['icon'] as IconData,
              color: tool['color'] as Color,
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _evidenceToolCard({
    required String name,
    required IconData icon,
    required Color color,
  }) {
    return InkWell(
      onTap: () {
        // Activate evidence collection
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              name,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showFakeCallDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Fake Call',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text('Immediate Call'),
              subtitle: const Text('Receive a call now'),
              onTap: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Fake call incoming...'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.schedule, color: Colors.blue),
              title: const Text('Scheduled Call'),
              subtitle: const Text('Set a time for the call'),
              onTap: () {
                Navigator.pop(context);
                // Show time picker
              },
            ),
            ListTile(
              leading: const Icon(Icons.person, color: Colors.purple),
              title: const Text('Custom Scenario'),
              subtitle: const Text('Create your own scenario'),
              onTap: () {
                Navigator.pop(context);
                // Show custom scenario dialog
              },
            ),
          ],
        ),
      ),
    );
  }
}
