import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  final String nama, lokasi, profesi, email, hp;
  const ProfilePage({
    super.key,
    required this.nama,
    required this.lokasi,
    required this.profesi,
    required this.email,
    required this.hp,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isShowDetail = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(), // Bagian foto profil & sampul
            const SizedBox(height: 60),
            Text(widget.nama, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
            Text(widget.lokasi, style: const TextStyle(fontSize: 18, color: Colors.black45)),
            Text(widget.profesi, style: const TextStyle(fontSize: 15, color: Colors.blueAccent)),
            const SizedBox(height: 20),
            
            // Statistik
            _buildStatCard(),
            const SizedBox(height: 25),

            // Tombol Lihat Selengkapnya (Area Tanda Merah)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 45),
                  side: const BorderSide(color: Colors.blueAccent),
                ),
                onPressed: () => setState(() => isShowDetail = !isShowDetail),
                icon: Icon(isShowDetail ? Icons.expand_less : Icons.expand_more),
                label: Text(isShowDetail ? "Sembunyikan Detail" : "Lihat Selengkapnya"),
              ),
            ),

            // List Informasi Pribadi (Foto Kedua)
            if (isShowDetail) _buildDetailList(),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailList() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Informasi Pribadi", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const Divider(),
          _tile(Icons.person, "Nama Lengkap", widget.nama),
          _tile(Icons.map, "Lokasi", widget.lokasi),
          _tile(Icons.work, "Profesi Utama", widget.profesi),
          _tile(Icons.email, "Email", widget.email),
          _tile(Icons.phone_android, "Nomor WhatsApp", widget.hp),
        ],
      ),
    );
  }

  Widget _tile(IconData i, String title, String value) => ListTile(
    leading: Icon(i, color: Colors.blueAccent),
    title: Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
    subtitle: Text(value, style: const TextStyle(fontSize: 16, color: Colors.black87, fontWeight: FontWeight.w500)),
    contentPadding: EdgeInsets.zero,
  );

  Widget _buildHeader() {
    return Stack(
      alignment: Alignment.center,
      clipBehavior: Clip.none,
      children: [
        // FOTO SAMPUL - GANTI LINK DI SINI
        Container(
          width: double.infinity,
          height: 200,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('https://images.unsplash.com/photo-1504805572947-34fad45aed93?q=80&w=1470'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        // FOTO PROFIL - GANTI LINK DI SINI
        const Positioned(
          bottom: -50,
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: 55,
              backgroundImage: NetworkImage('https://images.unsplash.com/photo-1463852247062-1bbca38f7805?w=600'),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _stat("Project", "16"),
        const VerticalDivider(),
        _stat("Followers", "2308"),
      ],
    );
  }

  Widget _stat(String label, String val) => Column(
    children: [
      Text(label, style: const TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold, fontSize: 18)),
      Text(val, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w300)),
    ],
  );
}