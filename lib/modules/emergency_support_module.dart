
import 'package:flutter/material.dart';

class EmergencySupportModule extends StatelessWidget {
  const EmergencySupportModule({super.key});

  // ============================================================
  // EMERGENCY CALL
  // ============================================================

  void callAmbulance(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Ambulance number: 108',
        ),
      ),
    );
  }

  // ============================================================
  // EMERGENCY INFORMATION
  // ============================================================

  void showEmergencyInformation(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text(
            '🚨 Emergency Information',
          ),
          content: const SingleChildScrollView(
            child: Text(
              'For a real medical emergency:\n\n'
              '• Stay calm and seek immediate help.\n\n'
              '• Call ambulance service at 108.\n\n'
              '• Do not leave the patient alone.\n\n'
              '• Follow instructions given by emergency services.\n\n'
              '• Contact a nearby healthcare professional if available.',
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }

  // ============================================================
  // HELP DESK
  // ============================================================

  void openHelpdesk(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const HelpDeskScreen(),
      ),
    );
  }

  // ============================================================
  // MAIN MODULE UI
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // ======================================================
        // EMERGENCY SECTION
        // ======================================================

        const Text(
          '🚨 Emergency',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          height: 58,
          child: ElevatedButton.icon(
            onPressed: () {
              callAmbulance(context);
            },
            icon: const Icon(
              Icons.phone,
              size: 28,
            ),
            label: const Text(
              'Call Ambulance (108)',
              style: TextStyle(
                fontSize: 18,
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton.icon(
            onPressed: () {
              showEmergencyInformation(context);
            },
            icon: const Icon(
              Icons.warning,
            ),
            label: const Text(
              'Emergency Information',
            ),
          ),
        ),

        const SizedBox(height: 30),

        // ======================================================
        // HELP DESK SECTION
        // ======================================================

        const Text(
          '🩺 Help & Support',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        Card(
          child: ListTile(
            leading: const Icon(
              Icons.support_agent,
              size: 40,
              color: Colors.green,
            ),
            title: const Text(
              'Helpdesk',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text(
              'Need help with the app?',
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
            ),
            onTap: () {
              openHelpdesk(context);
            },
          ),
        ),
      ],
    );
  }
}

// ============================================================
// HELP DESK SCREEN
// ============================================================

class HelpDeskScreen extends StatelessWidget {
  const HelpDeskScreen({super.key});

  void contactSupport(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Support contact feature will be connected soon.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Helpdesk',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            const Icon(
              Icons.support_agent,
              size: 90,
              color: Colors.green,
            ),

            const SizedBox(height: 25),

            const Text(
              'Contact Helpdesk',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'If you are facing any problem with the app, '
              'please contact our helpdesk.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  contactSupport(context);
                },
                icon: const Icon(
                  Icons.support_agent,
                ),
                label: const Text(
                  'Contact Support',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}