import 'package:flutter/material.dart'; // Import paket utama Flutter untuk UI

// Fungsi utama yang dijalankan pertama kali saat aplikasi dibuka
void main() {
  runApp(const MyApp()); // Menjalankan widget MyApp sebagai root aplikasi
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
       darkTheme: ThemeData(
       useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.blue,
      brightness: Brightness.dark, // Defines dark mode
      ),
      ),

      title: 'BudgetApp', // Nama aplikasi (muncul di task switcher)
      themeMode:ThemeMode.dark,
      home: const LoginScreen(), // Halaman pertama yang ditampilkan
      debugShowCheckedModeBanner: false, // Menghilangkan tulisan "DEBUG" di pojok
    );
  }
}

// ==================== HALAMAN 1: LOGIN ====================
// Menggunakan StatefulWidget karena butuh perubahan state (loading, error message)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk mengambil teks yang diketik user di TextField
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  // Variabel state yang akan diubah menggunakan setState()
  bool _isLoading = false;      // Menandakan apakah sedang proses login
  String _errorMessage = '';    // Pesan error yang ditampilkan ke user

  // Data login contoh (hardcoded) - nanti bisa diganti dengan database
  final String _correctUsername = "premiumisme";
  final String _correctPassword = "123456";

  @override
  void dispose() {
    // Wajib dipanggil untuk membersihkan memory agar tidak bocor
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  // Fungsi login yang dipanggil saat tombol ditekan
  void _login() async {
    // Mengubah state → UI akan rebuild (loading muncul, error dihapus)
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    // Simulasi delay proses login (seperti menunggu server)
    await Future.delayed(const Duration(seconds: 1));

    // Ambil nilai dari TextField dan hapus spasi di awal/akhir
    String username = _usernameController.text.trim();
    String password = _passwordController.text.trim();

    // Validasi login
    if (username == _correctUsername && password == _correctPassword) {
      // Jika benar → pindah ke Dashboard dan kirim username
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => DashboardScreen(username: username),
        ),
      );
    } else {
      // Jika salah → tampilkan pesan error
      setState(() {
        _errorMessage = 'Username atau Password salah!';
      });
    }

    // Matikan loading setelah proses selesai
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold adalah kerangka dasar halaman (AppBar, Body, FloatingButton, dll)
      body: Padding(
        padding: const EdgeInsets.all(24.0), // Jarak dari pinggir layar
        child: Center(
          child: SingleChildScrollView(
            // Membuat halaman bisa di-scroll jika keyboard muncul
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, // Konten di tengah vertikal
              children: [
                // ==================== LOGO ====================
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.account_balance ,
                    size: 80,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 24), // Jarak antar widget

                const Text(
                  'BudgetApp',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
                const SizedBox(height: 48),

                // ==================== INPUT USERNAME ====================
                TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(), // Kotak dengan border
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 16),

                // ==================== INPUT PASSWORD ====================
                TextField(
                  controller: _passwordController,
                  obscureText: true, // Menyembunyikan karakter password
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),

                // Tampilkan pesan error jika login gagal
                if (_errorMessage.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      _errorMessage,
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                const SizedBox(height: 32),

                // ==================== TOMBOL LOGIN ====================
                SizedBox(
                  width: double.infinity, // Lebar penuh
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _isLoading ? null : _login, // Disable tombol saat loading
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white) // Loading spinner
                        : const Text(
                            'LOGIN',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                  ),
                ),

                const SizedBox(height: 16),

                // ==================== TOMBOL LUPA PASSWORD ====================
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                    );
                  },
                  child: const Text(
                    'Lupa Password?',
                    style: TextStyle(fontSize: 16, color: Colors.green),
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

// ==================== HALAMAN 2: LUPA PASSWORD ====================
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lupa Password')), // AppBar di atas
      body: Padding(  
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.email_outlined, size: 100, color: Colors.green),
                const SizedBox(height: 24),
                const Text(
                  'Masukkan email kamu',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),

                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.email),
                  ),
                ),
                const SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('✅ OTP sudah dikirim ke email!')),
                      );
                    },
                    child: const Text('KIRIM OTP', style: TextStyle(fontSize: 18)),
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

// ==================== HALAMAN 3: DASHBOARD ====================
class DashboardScreen extends StatelessWidget {
  final String username; // Menerima username dari halaman login

  const DashboardScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, $username! 👋',
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Kotak Saldo Besar
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Text('Saldo Saat Ini', style: TextStyle(color: Colors.white70, fontSize: 16)),
                  SizedBox(height: 8),
                  Text(
                    'Rp 5.250.000',
                    style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
            const Text(
              'Tempat untuk fitur Income, Expense, Transaksi, dll',
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}