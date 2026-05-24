import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../widgets/appbar.dart';
import '../widgets/bottombar.dart';

class MsgScreen extends StatelessWidget {
  const MsgScreen({super.key});

  // Send SMS to saved contacts
  Future<void> _sendSMS(BuildContext context) async {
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No contacts saved.")));
      return;
    }

    const message =
        "SOS ALERT!\nI am in danger. Please help me immediately or contact authorities!";

    bool atLeastOneSent = false;

    for (var doc in contactsSnapshot.docs) {
      String phone = doc['phone'].toString().replaceAll(' ', '');
      if (!phone.startsWith('+')) {
        phone = '+91$phone'; // Add default country code if missing
      }

      final url = "sms:$phone?body=${Uri.encodeComponent(message)}";

      try {
        await launchUrlString(url, mode: LaunchMode.externalApplication);
        atLeastOneSent = true;

        // Optional delay between opening SMS for multiple contacts
        await Future.delayed(const Duration(milliseconds: 500));
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Could not open SMS for $phone")),
        );
      }
    }

    if (atLeastOneSent) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("SOS triggered! Opening SMS app...")),
      );
    }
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
              "Activate Message Alerts!\nPress below to alert your trusted contacts via SMS.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => _sendSMS(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFAD88C6),
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(50),
                elevation: 8,
              ),
              child: const Text(
                "Chat",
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
