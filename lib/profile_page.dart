import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget buildInfo(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.teal, size: 32),
          title: Text(title),
          subtitle: Text(
            subtitle,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Divider(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff1edf1),
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Profil Saya"),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: const BoxDecoration(
              color: Colors.teal,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: const Column(
              children: [
                CircleAvatar(
                radius: 55,
                backgroundImage: AssetImage('assets/foto.jpg'),
                ),
                SizedBox(height: 16),

                Text(
                  "Reza Brema Ginting",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 8),

                Text(
                  "Mahasiswa",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListView(
                  padding: const EdgeInsets.all(12),
                  children: [
                    buildInfo(
                      Icons.calendar_month,
                      "Tempat/Tgl Lahir",
                      "Medan, 23 Desember 2004",
                    ),

                    buildInfo(
                      Icons.male,
                      "Jenis Kelamin",
                      "Laki-laki",
                    ),

                    buildInfo(
                      Icons.home,
                      "Alamat",
                      "Bekasi, Jawa Barat",
                    ),

                    buildInfo(
                      Icons.favorite,
                      "Agama",
                      "Kristen",
                    ),

                    buildInfo(
                      Icons.phone,
                      "No. HP/WA",
                      "082287832789",
                    ),

                    buildInfo(
                      Icons.email,
                      "Email",
                      "gintingreza557@gmail.com",
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}