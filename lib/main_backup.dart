import 'package:flutter/material.dart';
import 'services/notification_service.dart';
import 'services/voice_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.initialize();

  runApp(const SehatBuddy());
}

// ============================================================
// MAIN APP
// ============================================================

class SehatBuddy extends StatelessWidget {
  const SehatBuddy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SehatBuddy',
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}

// ============================================================
// MEDICINE DATA
// ============================================================

class MedicineData {
  final String name;
  final TimeOfDay time;

  MedicineData({
    required this.name,
    required this.time,
  });
}

// ============================================================
// WELCOME SCREEN
// ============================================================

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.health_and_safety,
                  size: 100,
                  color: Colors.green,
                ),

                const SizedBox(height: 25),

                const Text(
                  'SehatBuddy',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Your Friendly Healthcare Companion',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Simple • Accessible • Offline',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 50),

                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const ProfileScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      'Get Started',
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================
// PROFILE SCREEN
// ============================================================

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController ageController =
      TextEditingController();

  String selectedLanguage = 'English';

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    super.dispose();
  }

  void continueToHome() {
    final int age =
        int.tryParse(ageController.text.trim()) ?? 0;

    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter your name.'),
        ),
      );
      return;
    }

    if (age <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a valid age.'),
        ),
      );
      return;
    }

    if (age <= 12) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const KidsHomeScreen(),
        ),
      );
    } else if (age <= 59) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AdultHomeScreen(),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const ElderHomeScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Your Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              'Tell us about yourself',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Your Name',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter your name',
                prefixIcon: Icon(Icons.person),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Your Age',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Enter your age',
                prefixIcon: Icon(Icons.cake),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Preferred Language',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              initialValue: selectedLanguage,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'English',
                  child: Text('English'),
                ),
                DropdownMenuItem(
                  value: 'Hindi',
                  child: Text('हिन्दी'),
                ),
                DropdownMenuItem(
                  value: 'Bengali',
                  child: Text('বাংলা'),
                ),
                DropdownMenuItem(
                  value: 'Odia',
                  child: Text('ଓଡ଼ିଆ'),
                ),
              ],
              onChanged: (value) {
                if (value == null) return;

                setState(() {
                  selectedLanguage = value;
                });
              },
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: continueToHome,
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// MEDICINE SETUP SCREEN
// ============================================================

class MedicineScreen extends StatefulWidget {
  const MedicineScreen({super.key});

  @override
  State<MedicineScreen> createState() =>
      _MedicineScreenState();
}

class _MedicineScreenState
    extends State<MedicineScreen> {
  final TextEditingController medicineController =
      TextEditingController();

  TimeOfDay selectedTime = const TimeOfDay(
    hour: 8,
    minute: 0,
  );

  @override
  void dispose() {
    medicineController.dispose();
    super.dispose();
  }

  Future<void> selectTime() async {
    final TimeOfDay? pickedTime =
        await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );

    if (pickedTime != null) {
      setState(() {
        selectedTime = pickedTime;
      });
    }
  }

  Future<void> saveMedicine() async {
    final String medicineName =
        medicineController.text.trim();

    if (medicineName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter the medicine name.',
          ),
        ),
      );
      return;
    }

    try {
      await NotificationService
          .scheduleMedicineNotification(
        medicineName: medicineName,
        hour: selectedTime.hour,
        minute: selectedTime.minute,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Reminder set for '
            '${selectedTime.format(context)}',
          ),
        ),
      );

      Navigator.pop(
        context,
        MedicineData(
          name: medicineName,
          time: selectedTime,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Medicine saved, but notification setup failed.',
          ),
        ),
      );

      Navigator.pop(
        context,
        MedicineData(
          name: medicineName,
          time: selectedTime,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medicine Setup'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            const Text(
              '💊 Add Your Medicine',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Medicine Name',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            TextField(
              controller: medicineController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Example: Paracetamol',
                prefixIcon:
                    Icon(Icons.medication),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Medicine Time',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            InkWell(
              onTap: selectTime,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Colors.grey,
                  ),
                  borderRadius:
                      BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      color: Colors.green,
                    ),

                    const SizedBox(width: 15),

                    Text(
                      selectedTime.format(context),
                      style: const TextStyle(
                        fontSize: 18,
                      ),
                    ),

                    const Spacer(),

                    const Text(
                      'Change',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: saveMedicine,
                icon: const Icon(Icons.save),
                label: const Text(
                  'Save Medicine',
                  style: TextStyle(
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// ADULT HOME SCREEN
// ============================================================

class AdultHomeScreen extends StatefulWidget {
  const AdultHomeScreen({super.key});

  @override
  State<AdultHomeScreen> createState() =>
      _AdultHomeScreenState();
}

class _AdultHomeScreenState
    extends State<AdultHomeScreen> {
  bool medicineTaken = false;

  String medicineName = 'No medicine added';

  TimeOfDay medicineTime =
      const TimeOfDay(
    hour: 8,
    minute: 0,
  );

  Future<void> openMedicineSetup() async {
    final MedicineData? result =
        await Navigator.push<MedicineData>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const MedicineScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        medicineName = result.name;
        medicineTime = result.time;
        medicineTaken = false;
      });
    }
  }

  Future<void> speakReminder() async {
    await speakMedicineReminder(medicineName);
  }

  void showHealthTips() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Daily Health Tips',
          ),
          content: const Text(
            '• Drink enough water.\n\n'
            '• Eat fresh and healthy food.\n\n'
            '• Exercise regularly.\n\n'
            '• Get enough sleep.\n\n'
            '• Take medicines on time.',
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

  void showEmergency() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            '🚨 Emergency Help',
          ),
          content: const Text(
            'For a real emergency, please contact '
            'your local emergency service immediately.',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Adult Health'),
        actions: [
          IconButton(
            icon: const Icon(Icons.medication),
            onPressed: openMedicineSetup,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              const Text(
                '👋 Hello!',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Take care of your health today.',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                '💊 Today\'s Medicine',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Card(
                elevation: 4,
                child: Padding(
                  padding:
                      const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.medication,
                        size: 60,
                        color: Colors.green,
                      ),

                      const SizedBox(height: 10),

                      Text(
                        medicineName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        'Time: '
                        '${medicineTime.format(context)}',
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 18),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child:
                            ElevatedButton.icon(
                          onPressed:
                              medicineName ==
                                      'No medicine added'
                                  ? null
                                  : speakReminder,
                          icon: const Icon(
                            Icons.volume_up,
                          ),
                          label: const Text(
                            'Listen to Reminder',
                            style: TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child:
                            ElevatedButton.icon(
                          onPressed: () {
                            if (medicineName ==
                                'No medicine added') {
                              return;
                            }

                            setState(() {
                              medicineTaken = true;
                            });
                          },
                          icon: Icon(
                            medicineTaken
                                ? Icons.check_circle
                                : Icons.check,
                          ),
                          label: Text(
                            medicineTaken
                                ? 'Medicine Taken ✓'
                                : 'I Took My Medicine',
                            style:
                                const TextStyle(
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child:
                            OutlinedButton.icon(
                          onPressed:
                              openMedicineSetup,
                          icon: const Icon(
                            Icons.edit,
                          ),
                          label: const Text(
                            'Change Medicine',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                '📅 Appointment',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.calendar_month,
                    size: 40,
                  ),
                  title: Text(
                    'Doctor Visit',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Tomorrow • 10:00 AM',
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                '🩺 Health Information',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.health_and_safety,
                    size: 40,
                  ),
                  title: const Text(
                    'Daily Health Tips',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'Simple tips for a healthier life',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                  ),
                  onTap: showHealthTips,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                '🚨 Emergency',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: showEmergency,
                  icon: const Icon(
                    Icons.emergency,
                  ),
                  label: const Text(
                    'Emergency Help',
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// KIDS HOME SCREEN
// ============================================================

class KidsHomeScreen extends StatefulWidget {
  const KidsHomeScreen({super.key});

  @override
  State<KidsHomeScreen> createState() =>
      _KidsHomeScreenState();
}

class _KidsHomeScreenState
    extends State<KidsHomeScreen> {
  bool medicineTaken = false;

  String medicineName = 'No medicine added';

  TimeOfDay medicineTime =
      const TimeOfDay(
    hour: 8,
    minute: 0,
  );

  Future<void> openMedicineSetup() async {
    final MedicineData? result =
        await Navigator.push<MedicineData>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const MedicineScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        medicineName = result.name;
        medicineTime = result.time;
        medicineTaken = false;
      });
    }
  }

  Future<void> speakReminder() async {
    await speakMedicineReminder(medicineName);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kids Health'),
        actions: [
          IconButton(
            icon: const Icon(Icons.medication),
            onPressed: openMedicineSetup,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                '👋 Hello!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Let\'s take care of your health!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '💊 Today\'s Medicine',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Card(
                elevation: 4,
                child: Padding(
                  padding:
                      const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.medication,
                        size: 70,
                        color: Colors.green,
                      ),

                      const SizedBox(height: 15),

                      Text(
                        medicineName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Time: '
                        '${medicineTime.format(context)}',
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child:
                            ElevatedButton.icon(
                          onPressed:
                              medicineName ==
                                      'No medicine added'
                                  ? null
                                  : speakReminder,
                          icon: const Icon(
                            Icons.volume_up,
                          ),
                          label: const Text(
                            'Listen',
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
                        child:
                            ElevatedButton.icon(
                          onPressed: () {
                            if (medicineName ==
                                'No medicine added') {
                              return;
                            }

                            setState(() {
                              medicineTaken = true;
                            });
                          },
                          icon: Icon(
                            medicineTaken
                                ? Icons.check_circle
                                : Icons.check,
                          ),
                          label: Text(
                            medicineTaken
                                ? 'Medicine Taken ✓'
                                : 'I Took My Medicine',
                            style:
                                const TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child:
                            OutlinedButton.icon(
                          onPressed:
                              openMedicineSetup,
                          icon: const Icon(
                            Icons.edit,
                          ),
                          label: const Text(
                            'Change Medicine',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.calendar_month,
                    size: 40,
                  ),
                  title: Text(
                    'My Appointment',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Doctor visit tomorrow',
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ============================================================
// ELDER HOME SCREEN
// ============================================================

class ElderHomeScreen extends StatefulWidget {
  const ElderHomeScreen({super.key});

  @override
  State<ElderHomeScreen> createState() =>
      _ElderHomeScreenState();
}

class _ElderHomeScreenState
    extends State<ElderHomeScreen> {
  bool medicineTaken = false;

  String medicineName = 'No medicine added';

  TimeOfDay medicineTime =
      const TimeOfDay(
    hour: 8,
    minute: 0,
  );

  Future<void> openMedicineSetup() async {
    final MedicineData? result =
        await Navigator.push<MedicineData>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            const MedicineScreen(),
      ),
    );

    if (result != null) {
      setState(() {
        medicineName = result.name;
        medicineTime = result.time;
        medicineTaken = false;
      });
    }
  }

  Future<void> speakReminder() async {
    await speakMedicineReminder(medicineName);
  }

  void showHealthTips() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            'Daily Health Tips',
          ),
          content: const Text(
            '• Drink enough water.\n\n'
            '• Take medicines on time.\n\n'
            '• Eat healthy food.\n\n'
            '• Walk or exercise regularly.\n\n'
            '• Get enough rest.',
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

  void showEmergency() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            '🚨 Emergency Help',
          ),
          content: const Text(
            'For a real emergency, please contact '
            'your local emergency service immediately.',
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Elder Health'),
        actions: [
          IconButton(
            icon: const Icon(Icons.medication),
            onPressed: openMedicineSetup,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                '👴 Hello!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Your health companion is here to help.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '💊 Today\'s Medicine',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Card(
                elevation: 4,
                child: Padding(
                  padding:
                      const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.medication,
                        size: 70,
                        color: Colors.green,
                      ),

                      const SizedBox(height: 15),

                      Text(
                        medicineName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        'Time: '
                        '${medicineTime.format(context)}',
                        style: const TextStyle(
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child:
                            ElevatedButton.icon(
                          onPressed:
                              medicineName ==
                                      'No medicine added'
                                  ? null
                                  : speakReminder,
                          icon: const Icon(
                            Icons.volume_up,
                          ),
                          label: const Text(
                            'Listen to Reminder',
                            style: TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child:
                            ElevatedButton.icon(
                          onPressed: () {
                            if (medicineName ==
                                'No medicine added') {
                              return;
                            }

                            setState(() {
                              medicineTaken = true;
                            });
                          },
                          icon: Icon(
                            medicineTaken
                                ? Icons.check_circle
                                : Icons.check,
                          ),
                          label: Text(
                            medicineTaken
                                ? 'Medicine Taken ✓'
                                : 'I Took My Medicine',
                            style:
                                const TextStyle(
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child:
                            OutlinedButton.icon(
                          onPressed:
                              openMedicineSetup,
                          icon: const Icon(
                            Icons.edit,
                          ),
                          label: const Text(
                            'Change Medicine',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '📅 My Appointment',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              const Card(
                child: ListTile(
                  leading: Icon(
                    Icons.calendar_month,
                    size: 45,
                  ),
                  title: Text(
                    'Doctor Visit',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    'Tomorrow • 10:00 AM',
                  ),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '🩺 Health Tips',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.health_and_safety,
                    size: 45,
                  ),
                  title: const Text(
                    'Daily Health Tips',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                  subtitle: const Text(
                    'Simple tips for your daily health',
                  ),
                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                  ),
                  onTap: showHealthTips,
                ),
              ),

              const SizedBox(height: 25),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '🚨 Emergency',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton.icon(
                  onPressed: showEmergency,
                  icon: const Icon(
                    Icons.emergency,
                  ),
                  label: const Text(
                    'Emergency Help',
                    style: TextStyle(
                      fontSize: 20,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}