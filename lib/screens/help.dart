import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';
import '../widgets/appbar.dart';
import '../widgets/bottombar.dart';

class HelplineScreen extends StatelessWidget {
  const HelplineScreen({super.key});

  // Open dialer with the given number
  Future<void> _callNumber(String number) async {
    final url = "tel:$number";
    try {
      await launchUrlString(url, mode: LaunchMode.externalApplication);
    } catch (e) {
      // Handle error if dialer cannot open
      debugPrint("Could not launch dialer for $number: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    // List of helplines
    final helplines = [
      {"name": "Women Helpline India", "number": "1091"},
      {"name": "Police", "number": "100"},
      {"name": "Women Helpline Rajasthan", "number": "1090"},
      {"name": "Women Helpline Domestic Abuse", "number": "181"},
    ];

    return Scaffold(
      appBar: CommonAppBar(),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: helplines.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, index) {
          final helpline = helplines[index];
          return ListTile(
            leading: const Icon(Icons.phone, color: Colors.red),
            title: Text(
              helpline["name"]!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(helpline["number"]!),
            trailing: const Icon(Icons.call, color: Colors.green),
            onTap: () => _callNumber(helpline["number"]!),
          );
        },
      ),
      bottomNavigationBar: CommonBottomBar(),
    );
  }
}
