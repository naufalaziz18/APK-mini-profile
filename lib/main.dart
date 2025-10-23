import 'package:flutter/material.dart';

void main() {
  runApp(const FullProfileApp());
}

class FullProfileApp extends StatelessWidget {
  const FullProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Profile',
      theme: ThemeData(primarySwatch: Colors.indigo, fontFamily: 'Roboto'),
      home: const FullProfilePage(),
    );
  }
}

class FullProfilePage extends StatelessWidget {
  const FullProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ===== HEADER + FOTO + NAMA =====
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 240,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
                Positioned(
                  bottom: -80,
                  child: Column(
                    children: [
                      // Foto Profil
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          image: const DecorationImage(
                            image: AssetImage("assets/images/poto.jpg"),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      // Nama
                      const Text(
                        "Naufal Aziz",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      // Email
                      Text(
                        "naufalaziz181107@gmail.com",
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.8),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 110),

            // ===== BIO =====
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "👨‍💻 Mobile & Web Developer (Flutter & Laravel)\n"
                "🚀 Passionate about clean design & high performance apps",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
            ),

            const SizedBox(height: 20),

            // ===== INFO PRIBADI =====
            _buildInfoCard(),

            const SizedBox(height: 30),

            // ===== SKILLS =====
            _buildSkillsCard(),

            const SizedBox(height: 40),

            // ===== BUTTONS =====
            _buildButtons(context),

            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  // ========== WIDGET REUSABLE ==========

  Widget _buildInfoCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Card(
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Padding(
          padding: EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "📍 Alamat: GG Warung seri No.52, Bogor",
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
              Text(
                "🏫 Kelas: XII PPLG 4",
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
              Text(
                "💡 Jurusan: Pengembangan Perangkat Lunak dan Gim",
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
              Text(
                "🗂 Rayon: Ciawi 1",
                style: TextStyle(fontSize: 15, height: 1.6),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSkillsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Skills",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 10,
                children: const [
                  Chip(
                    label: Text("Flutter"),
                    backgroundColor: Color(0xFFE3F2FD),
                  ),
                  Chip(
                    label: Text("Laravel"),
                    backgroundColor: Color(0xFFFFEBEE),
                  ),
                  Chip(
                    label: Text("Firebase"),
                    backgroundColor: Color(0xFFE8F5E9),
                  ),
                  Chip(
                    label: Text("REST API"),
                    backgroundColor: Color(0xFFEDE7F6),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton.icon(
          onPressed: () {
            // Navigasi ke halaman Contact
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ContactPage()),
            );
          },
          icon: const Icon(Icons.email_outlined),
          label: const Text("Contact Me"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: const StadiumBorder(),
            elevation: 6,
          ),
        ),
        const SizedBox(width: 16),
        OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.web),
          label: const Text("My Website"),
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
            shape: const StadiumBorder(),
            side: const BorderSide(color: Colors.indigo),
          ),
        ),
      ],
    );
  }
}

// ===== HALAMAN KONTAK =====
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact Me"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Hubungi Saya 📩",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const ListTile(
              leading: Icon(Icons.email, color: Colors.indigo),
              title: Text("Email"),
              subtitle: Text("naufalaziz181107@gmail.com"),
            ),
            const ListTile(
              leading: Icon(Icons.phone, color: Colors.indigo),
              title: Text("Telepon / WhatsApp"),
              subtitle: Text("+62 812-3456-7890"),
            ),
            const ListTile(
              leading: Icon(Icons.location_on, color: Colors.indigo),
              title: Text("Alamat"),
              subtitle: Text("GG Warung seri No.52, Bogor"),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back),
                label: const Text("Kembali"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 14,
                  ),
                  shape: const StadiumBorder(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
