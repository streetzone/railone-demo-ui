import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:package_info_plus/package_info_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:open_filex/open_filex.dart';

// এখানে তোমার GitHub Username ও Repo Name বসাও
const String githubOwner = 'streetzone';
const String githubRepo = 'railone-demo-ui';

void main() {
  runApp(const RailDemoApp());
}

class RailDemoApp extends StatelessWidget {
  const RailDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rail Demo UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class SampleTicket {
  final String pnr;
  final String trainNumber;
  final String trainName;
  final String fromStation;
  final String toStation;
  final String departureTime;
  final String coach;
  final String seat;

  SampleTicket({
    required this.pnr,
    required this.trainNumber,
    required this.trainName,
    required this.fromStation,
    required this.toStation,
    required this.departureTime,
    required this.coach,
    required this.seat,
  });
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<SampleTicket> _tickets = [
    SampleTicket(
      pnr: 'DEMO-884920',
      trainNumber: '12841',
      trainName: 'Coromandel Express',
      fromStation: 'KGP',
      toStation: 'BLDA',
      departureTime: '16:45',
      coach: 'B2',
      seat: '34 (LB)',
    ),
  ];

  void _addTicket(SampleTicket ticket) {
    setState(() {
      _tickets.insert(0, ticket);
      _selectedIndex = 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sample/Demo টিকিট সফলভাবে যোগ করা হয়েছে!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      const HomeTab(),
      TicketsTab(tickets: _tickets),
      SettingsTab(onAddSampleTicket: _addTicket),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.train, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'RailOne UI',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 8),
            Chip(
              label: Text(
                'DEMO / SAMPLE',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
              ),
              backgroundColor: Colors.amber,
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact,
            ),
          ],
        ),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.confirmation_number_outlined),
            selectedIcon: Icon(Icons.confirmation_number),
            label: 'Tickets',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.amber.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.amber.shade700),
          ),
          child: const Row(
            children: [
              Icon(Icons.info_outline, color: Colors.black87),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'এটি একটি SAMPLE / DEMO অ্যাপ প্রোটোটাইপ। শুধুমাত্র UI ডিজাইন শেখার জন্য তৈরি।',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'কুইক সার্ভিসেস (Sample UI)',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: [
            _buildServiceCard(Icons.train, 'Live Status\n(Demo)', Colors.blue),
            _buildServiceCard(Icons.search, 'PNR Check\n(Demo)', Colors.teal),
            _buildServiceCard(Icons.event_seat, 'Coach Pos.\n(Demo)', Colors.indigo),
            _buildServiceCard(Icons.fastfood, 'E-Catering\n(Demo)', Colors.orange),
            _buildServiceCard(Icons.account_balance_wallet, 'Wallet\n(Demo)', Colors.green),
            _buildServiceCard(Icons.schedule, 'Schedule\n(Demo)', Colors.purple),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceCard(IconData icon, String title, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade800,
            ),
          ),
        ],
      ),
    );
  }
}

class TicketsTab extends StatelessWidget {
  final List<SampleTicket> tickets;

  const TicketsTab({super.key, required this.tickets});

  @override
  Widget build(BuildContext context) {
    if (tickets.isEmpty) {
      return const Center(child: Text('কোনো স্যাম্পল টিকিট নেই'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tickets.length,
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        return Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${ticket.trainNumber} - ${ticket.trainName}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1565C0),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'SAMPLE / DEMO',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('FROM', style: TextStyle(fontSize: 11, color: Colors.grey)),
                            Text(
                              ticket.fromStation,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const Icon(Icons.arrow_forward, color: Colors.blue),
                            Text(
                              ticket.departureTime,
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('TO', style: TextStyle(fontSize: 11, color: Colors.grey)),
                            Text(
                              ticket.toStation,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('PNR: ${ticket.pnr}', style: const TextStyle(fontWeight: FontWeight.w600)),
                        Text('Coach: ${ticket.coach} | Seat: ${ticket.seat}'),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned.fill(
                child: IgnorePointer(
                  child: Center(
                    child: Transform.rotate(
                      angle: -0.3,
                      child: Text(
                        'SAMPLE DEMO ONLY',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.red.withOpacity(0.15),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class SettingsTab extends StatefulWidget {
  final Function(SampleTicket) onAddSampleTicket;

  const SettingsTab({super.key, required this.onAddSampleTicket});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  final _trainNoController = TextEditingController(text: '12834');
  final _trainNameController = TextEditingController(text: 'Howrah SF Express');
  final _fromController = TextEditingController(text: 'BLDA');
  final _toController = TextEditingController(text: 'HWH');
  final _timeController = TextEditingController(text: '09:30');

  bool _isCheckingUpdate = false;
  String _currentVersion = '1.0.0';

  @override
  void initState() {
    super.initState();
    _loadCurrentVersion();
  }

  Future<void> _loadCurrentVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _currentVersion = info.version;
      });
    }
  }

  Future<void> _checkForUpdates() async {
    setState(() => _isCheckingUpdate = true);

    try {
      final url = Uri.parse(
        'https://api.github.com/repos/$githubOwner/$githubRepo/releases/latest',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String latestTag = (data['tag_name'] ?? '').toString().replaceAll('v', '');
        final List assets = data['assets'] ?? [];

        if (latestTag.isNotEmpty && latestTag != _currentVersion && assets.isNotEmpty) {
          final String downloadUrl = assets.first['browser_download_url'];
          _showUpdateDialog(latestTag, downloadUrl);
        } else {
          _showSnackBar('তোমার অ্যাপটি একদম লেটেস্ট ভার্সনে (v$_currentVersion) আছে!');
        }
      } else {
        _showSnackBar('আপডেট চেক করা যায়নি (GitHub Release পাওয়া যায়নি)');
      }
    } catch (e) {
      _showSnackBar('ইন্টারনেট বা API সমস্যা: $e');
    } finally {
      if (mounted) setState(() => _isCheckingUpdate = false);
    }
  }

  void _showUpdateDialog(String newVersion, String downloadUrl) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('নতুন আপডেট পাওয়া গেছে (v$newVersion)'),
        content: const Text('তুমি কি এখনই GitHub থেকে নতুন APK ডাউনলোড ও ইন্সটল করতে চাও?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('পরে'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _downloadAndInstallApk(downloadUrl);
            },
            child: const Text('Update Now'),
          ),
        ],
      ),
    );
  }

  Future<void> _downloadAndInstallApk(String url) async {
    _showSnackBar('নতুন APK ডাউনলোড হচ্ছে, একটু অপেক্ষা করো...');
    try {
      final response = await http.get(Uri.parse(url));
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/update.apk');
      await file.writeAsBytes(response.bodyBytes);

      await OpenFilex.open(file.path);
    } catch (e) {
      _showSnackBar('ডাউনলোড বা ইন্সটল করতে সমস্যা হয়েছে: $e');
    }
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  void _openDemoTicketDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('নতুন Sample টিকিট তৈরি (Demo)'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: _trainNoController,
                  decoration: const InputDecoration(labelText: 'Train Number'),
                ),
                TextField(
                  controller: _trainNameController,
                  decoration: const InputDecoration(labelText: 'Train Name'),
                ),
                TextField(
                  controller: _fromController,
                  decoration: const InputDecoration(labelText: 'From Station'),
                ),
                TextField(
                  controller: _toController,
                  decoration: const InputDecoration(labelText: 'To Station'),
                ),
                TextField(
                  controller: _timeController,
                  decoration: const InputDecoration(labelText: 'Departure Time'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                final newTicket = SampleTicket(
                  pnr: 'DEMO-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
                  trainNumber: _trainNoController.text,
                  trainName: _trainNameController.text,
                  fromStation: _fromController.text.toUpperCase(),
                  toStation: _toController.text.toUpperCase(),
                  departureTime: _timeController.text,
                  coach: 'S4',
                  seat: '18 (Demo)',
                );
                widget.onAddSampleTicket(newTicket);
                Navigator.pop(context);
              },
              child: const Text('Add Sample Ticket'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          leading: const Icon(Icons.person_outline),
          title: const Text('Demo User Profile'),
          subtitle: Text('UI Practice Mode • Version v$_currentVersion'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.add_card, color: Color(0xFF1565C0)),
          title: const Text('Add Sample Ticket (Demo Simulation)'),
          subtitle: const Text('ট্রেনের নাম, নম্বর ও সময় দিয়ে ডেমো টিকিট টেস্ট করো'),
          trailing: const Icon(Icons.chevron_right),
          onTap: _openDemoTicketDialog,
        ),
        const Divider(),
        ListTile(
          leading: _isCheckingUpdate
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.system_update, color: Colors.green),
          title: const Text('Check for App Updates'),
          subtitle: const Text('GitHub থেকে নতুন ভার্সন ডাউনলোড ও ইন্সটল করো'),
          trailing: const Icon(Icons.download),
          onTap: _isCheckingUpdate ? null : _checkForUpdates,
        ),
      ],
    );
  }
}
