import 'package:cherry_toast/cherry_toast.dart';
import 'package:flutter/material.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String, String, String, String) onSubmit;
  const BerandaPage({super.key, required this.onSubmit});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final nameController = TextEditingController();
  final locController = TextEditingController();
  final jobController = TextEditingController();
  final emailController = TextEditingController();
  final hpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text("Project 1", style: TextStyle(color: Colors.white)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Icon(Icons.person_add_alt_1, size: 50, color: Colors.blueAccent),
                const SizedBox(height: 10),
                const Text("Form Input Profil", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 20),
                _buildInput(nameController, "Nama Lengkap", Icons.person),
                _buildInput(locController, "Lokasi", Icons.location_on),
                _buildInput(jobController, "Profesi", Icons.work),
                _buildInput(emailController, "Email", Icons.email),
                _buildInput(hpController, "No. HP", Icons.phone),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onPressed: () => _confirmSave(),
                  child: const Text("Simpan Data", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController ctrl, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  void _confirmSave() {
    SimpleAlertDialog.show(
      context,
      buttonsColor: Colors.green,
      title: AlertTitleText("Apakah kamu yakin?"),
      content: AlertContentText("Data akan disimpan ke profil."),
      onConfirmButtonPressed: (ctx) {
        Navigator.pop(ctx);
        widget.onSubmit(
          nameController.text,
          locController.text,
          jobController.text,
          emailController.text,
          hpController.text,
        );
        CherryToast.success(title: const Text("Berhasil Update Profil!")).show(context);
      },
    );
  }
}