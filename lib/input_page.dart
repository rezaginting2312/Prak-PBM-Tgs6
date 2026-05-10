import 'package:flutter/material.dart';
import 'profile_page.dart';

class InputPage extends StatelessWidget {
  const InputPage({super.key});

  Widget buildField(String title, IconData icon, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        enabled: false,
        controller: TextEditingController(text: value),
        decoration: InputDecoration(
          labelText: title,
          prefixIcon: Icon(icon, color: Colors.teal),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Input Data Diri"),
        backgroundColor: Colors.teal,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            children: [

              const CircleAvatar(
                radius: 50,
                backgroundImage: AssetImage('assets/foto.jpg'),
              ),

              const SizedBox(height: 20),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Silakan lengkapi data profil Anda di bawah ini :",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              buildField(
                "Nama Lengkap",
                Icons.person,
                "Reza Brema Ginting",
              ),

              buildField(
                "Tempat/Tgl Lahir",
                Icons.calendar_month,
                "Medan, 23 Desember 2004",
              ),

              buildField(
                "Jenis Kelamin",
                Icons.male,
                "Laki-laki",
              ),

              buildField(
                "Alamat",
                Icons.home,
                "Bekasi, Jawa Barat",
              ),

              buildField(
                "Agama",
                Icons.favorite,
                "Kristen",
              ),

              buildField(
                "Pendidikan",
                Icons.school,
                "Mahasiswa",
              ),

              buildField(
                "No. HP/WA",
                Icons.phone,
                "082287832789",
              ),

              buildField(
                "Email",
                Icons.email,
                "gintingreza557@gmail.com",
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    );
                  },

                  child: const Text(
                    "Lihat Profil",
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}