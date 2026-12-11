import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BREIVE',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF111111),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final schoolController = TextEditingController();
  final skillsController = TextEditingController();
  final jobController = TextEditingController();
  final videoController = TextEditingController();

  String profilePreview = 'Fill in your details and tap CREATE MY BREIVE PROFILE';
  String statusMessage = '⭐ PREMIUM ACTIVE - All 30 Features Included';
  int profileViews = 12;
  int selectedCategory = 0;

  final List<String> categories = ['JOBS', 'UNIVERSITIES', 'COLLEGES', 'SCHOOLS'];

  final Map<String, List<String>> listings = {
    'JOBS': [
      'Shop Assistant - Hatfield, Pretoria',
      'Tutor - Maths - Centurion',
      'Waiter - Brooklyn, Pretoria',
      'Delivery Driver - Sunnyside',
      'Receptionist - Menlyn',
    ],
    'UNIVERSITIES': [
      'University of Pretoria - Pretoria (Local)',
      'TUT - Tshwane University of Technology (Local)',
      'UNISA - Distance (Far)',
      'University of Johannesburg - Johannesburg (Far)',
      'University of Cape Town - Cape Town (Far)',
    ],
    'COLLEGES': [
      'Tshwane North College - Pretoria (Local)',
      'Boston College - Pretoria (Local)',
      'Damelin - Pretoria (Local)',
      'Rosebank College - Johannesburg (Far)',
      'College of Cape Town - Cape Town (Far)',
    ],
    'SCHOOLS': [
      'Hoerskool Pretoria - Pretoria (Local)',
      'Pretoria Boys High - Pretoria (Local)',
      'St Marys DSG - Pretoria (Local)',
      'St Stithians - Johannesburg (Far)',
      'Bishops - Cape Town (Far)',
    ],
  };

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    schoolController.dispose();
    skillsController.dispose();
    jobController.dispose();
    videoController.dispose();
    super.dispose();
  }

  void createProfile() {
    final name = nameController.text.trim().isEmpty
        ? 'Your Name'
        : nameController.text.trim();
    final phone = phoneController.text.trim().isEmpty
        ? 'Your Phone'
        : phoneController.text.trim();
    final school = schoolController.text.trim().isEmpty
        ? 'Your School'
        : schoolController.text.trim();
    final skills = skillsController.text.trim().isEmpty
        ? 'Flutter Apps, Hard Worker, Fast Learner'
        : skillsController.text.trim();
    final job = jobController.text.trim().isEmpty
        ? 'Part-time / Weekend Job'
        : jobController.text.trim();
    final video = videoController.text.trim().isEmpty
        ? 'Video Intro: Coming soon'
        : 'Video Intro: ${videoController.text.trim()}';

    setState(() {
      profileViews += 1;
      profilePreview =
          '--- BREIVE PROFILE ⭐ PREMIUM ---\n\n✅ Verified Badge\n✅ TOP OF SEARCH\n✅ Available Today\n\nName: $name\nPhone / WhatsApp: $phone\nSchool: $school\nLooking for: $job\n\nSkills (Unlimited):\n$skills\n\n$video\n\nAbout Me:\nI am a hard-working student from Pretoria. I learn fast, I show up on time, and I am ready to work.\n\nCustom Link: breive.app/${name.toLowerCase().replaceAll(' ', '')}';
      statusMessage =
          '⭐ PREMIUM ACTIVE\n👀 $profileViews companies / schools viewed you\n🔥 You are TOP of search\n💬 Direct chat ON\n🤖 AI matched you to 5 opportunities';
    });
  }

  void applyTo(String item) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Applied to $item! They can now see your number + CV'),
        backgroundColor: const Color(0xFF00FF88),
      ),
    );
  }

  Widget buildField(TextEditingController controller, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: hint,
          filled: true,
          fillColor: const Color(0xFF222222),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String currentCategory = categories[selectedCategory];
    final List<String> currentListings = listings[currentCategory] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('BREIVE ⭐ PREMIUM'),
        backgroundColor: const Color(0xFF111111),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFFFC107),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                statusMessage,
                style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 15),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text('Hire Teens. Find Work. Apply to Schools.',
                  style: TextStyle(color: Colors.grey)),
            ),
            const SizedBox(height: 20),
            buildField(nameController, 'Your Full Name'),
            buildField(phoneController, 'Your Phone / WhatsApp'),
            buildField(schoolController, 'Your School'),
            buildField(jobController, 'Job you want e.g. Shop Assistant'),
            buildField(skillsController,
                'Your Skills - Unlimited e.g. Flutter, Tutor, Waiter, Maths'),
            buildField(videoController,
                'Video Intro link e.g. TikTok / YouTube link'),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: createProfile,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00FF88),
                  foregroundColor: Colors.black,
                ),
                child: const Text('CREATE MY BREIVE PROFILE',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF222222),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(profilePreview,
                  style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 20),
            const Text('APPLY NOW - Jobs, Universities, Colleges, Schools',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(categories.length, (index) {
                final bool isSelected = selectedCategory == index;
                return ChoiceChip(
                  label: Text(categories[index]),
                  selected: isSelected,
                  onSelected: (_) {
                    setState(() => selectedCategory = index);
                  },
                  selectedColor: const Color(0xFF00FF88),
                  labelStyle: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.bold),
                );
              }),
            ),
            const SizedBox(height: 15),
            ...currentListings.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF222222),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text(
                        'Tap APPLY - They will see your number + CV and can contact you on WhatsApp.',
                        style: TextStyle(color: Colors.grey, fontSize: 13)),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => applyTo(item),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0099FF),
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('APPLY NOW'),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A2E),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                  '🏢 FOR COMPANIES, UNIVERSITIES, COLLEGES & SCHOOLS:\n\nSearch teens by skill + suburb.\nTap a profile to see contact info + CV.\nAccept / Hire them directly on WhatsApp.\n\nPremium institutions get AI shortlist: Top 5 teens for this place.',
                  style: TextStyle(fontSize: 15)),
            ),
          ],
        ),
      ),
    );
  }
}