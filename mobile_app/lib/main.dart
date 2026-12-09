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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const LoginScreen(),
    );
  }
}

// ==========================================
// 1. THE LOGIN SCREEN
// ==========================================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  Future<void> _login() async {
    setState(() { _isLoading = true; });

    final url = Uri.parse('https://localhost:7257/api/Students/login'); // ⚠️ CHECK PORT

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'email': _emailController.text,
          'password': _passwordController.text,
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        int studentId = data['studentId'];
        String fullName = data['fullName'];

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => DashboardScreen(studentId: studentId, studentName: fullName),
          ),
        );
      } else {
        setState(() { _isLoading = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid email or password'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      setState(() { _isLoading = false; });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.school, size: 100, color: Colors.blue),
              const SizedBox(height: 20),
              const Text(
                'Welcome Back',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: const Icon(Icons.lock),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _login,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Login', style: TextStyle(fontSize: 18)),
                    ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const RegisterScreen()),
                  );
                },
                child: const Text("Don't have an account? Register here"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 2. THE REGISTRATION SCREEN
// ==========================================
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _institutionController = TextEditingController();
  final _studyFieldController = TextEditingController();
  bool _isLoading = false;

  Future<void> _register() async {
    if (_nameController.text.isEmpty || _emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please fill in all required fields'), backgroundColor: Colors.red));
      return;
    }

    setState(() { _isLoading = true; });

    final url = Uri.parse('https://localhost:7257/api/Students/register'); // ⚠️ CHECK PORT

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'fullName': _nameController.text,
          'email': _emailController.text,
          'password': _passwordController.text,
          'institution': _institutionController.text,
          'studyField': _studyFieldController.text,
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Registration successful! Please log in.'), backgroundColor: Colors.green),
        );
        Navigator.pop(context);
      } else {
        setState(() { _isLoading = false; });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email might already exist, or data is invalid.'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() { _isLoading = false; });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create an Account')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person), border: OutlineInputBorder()),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email), border: OutlineInputBorder()),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock), border: OutlineInputBorder()),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _institutionController,
                decoration: const InputDecoration(labelText: 'Institution (e.g. CUT)', prefixIcon: Icon(Icons.school), border: OutlineInputBorder()),
              ),
              const SizedBox(height: 15),
              TextField(
                controller: _studyFieldController,
                decoration: const InputDecoration(labelText: 'Study Field (e.g. IT)', prefixIcon: Icon(Icons.book), border: OutlineInputBorder()),
              ),
              const SizedBox(height: 30),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _register,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Register', style: TextStyle(fontSize: 18)),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 3. THE DASHBOARD SCREEN (BOTTOM NAV)
// ==========================================
class DashboardScreen extends StatefulWidget {
  final int studentId;
  final String studentName;

  const DashboardScreen({super.key, required this.studentId, required this.studentName});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final GlobalKey<ApplicationHistoryScreenState> _profileKey = GlobalKey();

  late List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      BursaryListScreen(studentId: widget.studentId, studentName: widget.studentName),
      const Center(child: Text('Favourites Screen Coming Soon!')),
      ApplicationHistoryScreen(key: _profileKey, studentId: widget.studentId),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (int index) {
          setState(() {
            _selectedIndex = index;
          });
          // Refresh profile tab when clicked
          if (index == 2) {
            _profileKey.currentState?.refreshApplications();
          }
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favourites'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ==========================================
// 4. THE BURSARY MODEL & SCREEN
// ==========================================
class Bursary {
  final int bursaryID;
  final String bursaryName;
  final String provider;
  final String description;

  Bursary({required this.bursaryID, required this.bursaryName, required this.provider, required this.description});

  factory Bursary.fromJson(Map<String, dynamic> json) {
    return Bursary(
      bursaryID: json['bursaryID'],
      bursaryName: json['bursaryName'],
      provider: json['provider'],
      description: json['description'],
    );
  }
}

class BursaryListScreen extends StatefulWidget {
  final int studentId;
  final String studentName;

  const BursaryListScreen({super.key, required this.studentId, required this.studentName});

  @override
  State<BursaryListScreen> createState() => _BursaryListScreenState();
}

class _BursaryListScreenState extends State<BursaryListScreen> {
  late Future<List<Bursary>> futureBursaries;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureBursaries = fetchBursaries();
  }

  Future<List<Bursary>> fetchBursaries([String search = '']) async {
    final urlString = search.isEmpty 
        ? 'https://localhost:7257/api/Bursaries' 
        : 'https://localhost:7257/api/Bursaries?search=$search';
        
    final response = await http.get(Uri.parse(urlString)); // ⚠️ CHECK PORT
    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => Bursary.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load bursaries');
    }
  }

  Future<void> submitApplication(int bursaryID) async {
    final url = Uri.parse('https://localhost:7257/api/Applications'); // ⚠️ CHECK PORT
    
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'studentID': widget.studentId,
          'bursaryID': bursaryID,
          'applicationStatus': 'Submitted',
          'applicationDate': DateTime.now().toIso8601String(),
        }),
      );

      if (!mounted) return;

      if (response.statusCode == 201 || response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Application submitted successfully!'), backgroundColor: Colors.green),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to submit application.'), backgroundColor: Colors.red),
        );
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Custom Header
            Container(
              padding: const EdgeInsets.all(20.0),
              width: double.infinity,
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello, ${widget.studentName} 👋',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Find your next bursary',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: 'Search bursaries (e.g., Sasol, NSFAS)...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {
                        futureBursaries = fetchBursaries();
                      });
                    },
                  ),
                ),
                onSubmitted: (value) {
                  setState(() {
                    futureBursaries = fetchBursaries(value);
                  });
                },
              ),
            ),
            
            // Bursary List
            Expanded(
              child: FutureBuilder<List<Bursary>>(
                future: futureBursaries,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (snapshot.hasData) {
                    return ListView.builder(
                      padding: const EdgeInsets.all(15),
                      itemCount: snapshot.data!.length,
                      itemBuilder: (context, index) {
                        final bursary = snapshot.data![index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 15),
                          elevation: 3,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.blue.shade50,
                                      child: const Icon(Icons.school, color: Colors.blue),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            bursary.bursaryName,
                                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                          ),
                                          Text(
                                            bursary.provider,
                                            style: TextStyle(color: Colors.blue[700], fontWeight: FontWeight.w500),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  bursary.description,
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                                const SizedBox(height: 15),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    onPressed: () => submitApplication(bursary.bursaryID),
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                    child: const Text('Apply Now'),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                  return const Center(child: Text('No bursaries found.'));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 5. THE APPLICATION HISTORY MODEL & SCREEN
// ==========================================
class StudentApplication {
  final int applicationID;
  final String bursaryName;
  final String provider;
  final String applicationStatus;
  final DateTime applicationDate;

  StudentApplication({
    required this.applicationID,
    required this.bursaryName,
    required this.provider,
    required this.applicationStatus,
    required this.applicationDate,
  });

  factory StudentApplication.fromJson(Map<String, dynamic> json) {
    return StudentApplication(
      applicationID: json['applicationID'],
      bursaryName: json['bursaryName'],
      provider: json['provider'],
      applicationStatus: json['applicationStatus'],
      applicationDate: DateTime.parse(json['applicationDate']),
    );
  }
}

class ApplicationHistoryScreen extends StatefulWidget {
  final int studentId;

  const ApplicationHistoryScreen({super.key, required this.studentId});

  @override
  State<ApplicationHistoryScreen> createState() => ApplicationHistoryScreenState(); 
}


class ApplicationHistoryScreenState extends State<ApplicationHistoryScreen> {
  late Future<List<StudentApplication>> futureApplications;

  @override
  void initState() {
    super.initState();
    futureApplications = fetchMyApplications();
  }

  // Refresh function for Dashboard to use
  void refreshApplications() {
    setState(() {
      futureApplications = fetchMyApplications();
    });
  }

  Future<List<StudentApplication>> fetchMyApplications() async {
    final url = Uri.parse('https://localhost:7257/api/Applications/student/${widget.studentId}'); // ⚠️ CHECK PORT
    final response = await http.get(url);

    if (response.statusCode == 200) {
      List jsonResponse = json.decode(response.body);
      return jsonResponse.map((data) => StudentApplication.fromJson(data)).toList();
    } else {
      throw Exception('Failed to load applications');
    }
  }

  Color _getStatusColor(String status) {
    if (status.toLowerCase() == 'approved') return Colors.green;
    if (status.toLowerCase() == 'rejected') return Colors.red;
    return Colors.orange; 
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Applications'),
        automaticallyImplyLeading: false,
      ),
      body: FutureBuilder<List<StudentApplication>>(
        future: futureApplications,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (snapshot.hasData && snapshot.data!.isEmpty) {
            return const Center(
              child: Text('You haven\'t applied for any bursaries yet.'),
            );
          } else if (snapshot.hasData) {
            return ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final app = snapshot.data![index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(15),
                    leading: CircleAvatar(
                      backgroundColor: _getStatusColor(app.applicationStatus).withValues(alpha: 0.2),
                      child: Icon(Icons.description, color: _getStatusColor(app.applicationStatus)),
                    ),
                    title: Text(app.bursaryName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(app.provider),
                        const SizedBox(height: 5),
                        Text(
                          'Applied on: ${app.applicationDate.toString().split(' ')[0]}',
                          style: TextStyle(color: Colors.grey[600], fontSize: 12),
                        ),
                      ],
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: _getStatusColor(app.applicationStatus),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        app.applicationStatus,
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(child: Text('No applications found.'));
        },
      ),
    );
  }
}