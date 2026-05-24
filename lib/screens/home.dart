import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../widgets/appbar.dart';
import '../widgets/bottombar.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  // SOS — Make Emergency Calls Only
  Future<void> _triggerSOS(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final firestore = FirebaseFirestore.instance;

    // Fetch saved contacts
    final contactsSnapshot = await firestore
        .collection('users')
        .doc(user.uid)
        .collection('contacts')
        .get();

    if (contactsSnapshot.docs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("No contacts saved in your community.")),
      );
      return;
    }

    for (var doc in contactsSnapshot.docs) {
      final phone = doc['phone'].toString().replaceAll(' ', '');

      // Make a phone call
      final callUrl = 'tel:$phone';
      if (await canLaunchUrlString(callUrl)) {
        await launchUrlString(callUrl);
      }

      // Optional delay between calls
      await Future.delayed(const Duration(seconds: 1));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("SOS triggered! Calls made to contacts.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final username = user?.displayName ?? "User";

    return Scaffold(
      appBar: CommonAppBar(),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg1.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Hello $username!",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Activate your SOS button!\nPress below to call your trusted contacts immediately.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => _triggerSOS(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFAD88C6),
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(50),
                elevation: 8,
              ),
              child: const Text(
                "SOS",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: CommonBottomBar(),
    );
  }
}
