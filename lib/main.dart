import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'API String & UI/UX',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SinglePageDashboard(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SinglePageDashboard extends StatefulWidget {
  const SinglePageDashboard({super.key});

  @override
  State<SinglePageDashboard> createState() => _SinglePageDashboardState();
}

class _SinglePageDashboardState extends State<SinglePageDashboard> {
  // State untuk Counter
  int _counter = 0;
  void _incrementCounter() => setState(() => _counter++);

  // State untuk API String & Tugas
  String _apiResponse = "Tekan tombol untuk menarik API.";
  bool _isLoading = false;

  // State untuk melacak status warna tiap opsi tugas (apakah sudah diklik jadi merah)
  final List<bool> _taskClicked = [false, false, false];

  Future<void> _fetchApi() async {
    setState(() => _isLoading = true);
    try {
      final response = await http.get(Uri.parse('http://127.0.0.1:3000/api/string'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() => _apiResponse = data['message']);
      }
    } catch (e) {
      setState(() => _apiResponse = "Gagal terkoneksi ke API.");
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('API String & UI/UX', style: TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontSize: 18)),
        backgroundColor: const Color.fromARGB(255, 183, 253, 255),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- 1. API STRING (DIPISAH KE PALING ATAS) ---
            Card(
              elevation: 1,
              color: Colors.amber.shade50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Koneksi API String', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('Status Respon: $_apiResponse', style: const TextStyle(color: Colors.black87, fontSize: 13)),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _isLoading ? null : _fetchApi,
                      icon: const Icon(Icons.cloud_download, size: 16),
                      label: const Text('Ambil String dari API'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.shade100,
                        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // --- 2. PROFIL CARD ---
            Card(
              elevation: 1,
              color: Colors.blue.shade50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Profil Mahasiswa', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.indigo,
                          child: Text('RH', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Robin Hermanto', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                              SizedBox(height: 2),
                              Text('246661008 - Teknologi Rekayasa Komputer', style: TextStyle(color: Colors.black54, fontSize: 13)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // --- 3. COUNTER SEDERHANA ---
            Card(
              elevation: 1,
              color: Colors.blueGrey.shade50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Counter Sederhana', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('Nilai saat ini: $_counter', style: const TextStyle(fontSize: 16, color: Colors.black87)),
                      ],
                    ),
                    SizedBox(
                      width: 45,
                      height: 45,
                      child: ElevatedButton(
                        onPressed: _incrementCounter,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.zero,
                          shape: const CircleBorder(),
                        ),
                        child: const Icon(Icons.add, size: 24),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // --- 4. DAFTAR TUGAS (DI BAWAH SENDIRIAN TANPA API) ---
            Card(
              elevation: 1,
              color: Colors.indigo.shade50,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Daftar Tugas', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    const Text('Pilih Tugas:', style: TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Colors.black54)),
                    const SizedBox(height: 8),
                    
                    // Tugas tanpa icon
                    _buildInteractiveTaskItem(0, 'Kerjakan Modul Praktikum', Colors.teal.shade100),
                    _buildInteractiveTaskItem(1, 'Review Widget Lifecycle', Colors.indigo.shade100),
                    _buildInteractiveTaskItem(2, 'Setup Provider', const Color.fromARGB(255, 242, 236, 219)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Fungsi helper tanpa parameter Icon
  Widget _buildInteractiveTaskItem(int index, String title, Color defaultBg) {
    bool isClicked = _taskClicked[index];

    return InkWell(
      onTap: () {
        setState(() {
          _taskClicked[index] = !_taskClicked[index];
        });
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: isClicked ? Colors.red.shade100 : defaultBg,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isClicked ? Colors.red.shade400 : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: isClicked ? Colors.red.shade900 : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}