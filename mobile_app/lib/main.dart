import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const ScholarConnectApp());
}

class ScholarConnectApp extends StatelessWidget {
  const ScholarConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ScholarConnect',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const BursaryListScreen(),
    );
  }
}

// --- THE MODEL ---
class Bursary {
  final int bursaryID;
  final String bursaryName;
  final String provider;
  final String description;

  Bursary({
    required this.bursaryID,
    required this.bursaryName,
    required this.provider,
    required this.description,
  });

  factory Bursary.fromJson(Map<String, dynamic> json) {
    return Bursary(
      bursaryID: json['bursaryID'],
      bursaryName: json['bursaryName'],
      provider: json['provider'],
      description: json['description'],
    );
  }
}

// --- THE SCREEN ---
class BursaryListScreen extends StatefulWidget {
  const BursaryListScreen({super.key});

  @override
  State<BursaryListScreen> createState() => _BursaryListScreenState();
}

class _BursaryListScreenState extends State<BursaryListScreen> {
  late Future<List<Bursary>> futureBursaries;

  @override
  void initState() {
    super.initState();
    futureBursaries = fetchBursaries();
  }

  // GET: Fetch bursaries from C# API
  Future<List<Bursary>> fetchBursaries() async {
    // ⚠️ CHECK THE IP ADDRESS AND PORT HERE ⚠️
    final response = await http.get(
      Uri.parse('https://localhost:7257/api/Bursaries'),
    );

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Bursary.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load bursaries');
    }
  }

  // POST: Send application to C# API
  Future<void> submitApplication(int bursaryID) async {
    // ⚠️ CHECK THE IP ADDRESS AND PORT HERE ⚠️
    final url = Uri.parse('https://localhost:7257/api/Applications');

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'studentID': 1, // Hardcoded Student 1 (Thabo)
          'bursaryID': bursaryID,
          'applicationStatus': 'Submitted',
          'applicationDate': DateTime.now().toIso8601String(),
        }),
      );

      // Check if the widget is still on screen before using context
      if (!mounted) return;

      if (response.statusCode == 201 || response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Application submitted successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to submit application.'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Available Bursaries')),
      body: FutureBuilder<List<Bursary>>(
        future: futureBursaries,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final bursary = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      bursary.bursaryName,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${bursary.provider}\n${bursary.description}',
                    ),
                    isThreeLine: true,
                    trailing: ElevatedButton(
                      onPressed: () {
                        // Call the POST function
                        submitApplication(bursary.bursaryID);
                      },
                      child: const Text('Apply'),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No bursaries found.'));
        },
      ),
    );
  }
}
