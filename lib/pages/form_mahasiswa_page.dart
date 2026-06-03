import 'package:flutter/material.dart';
import '../models/mahasiswa_model.dart';
import '../services/mahasiswa_service.dart';

class FormMahasiswaPage extends StatefulWidget {
  final MahasiswaModel? mahasiswa;

  const FormMahasiswaPage({super.key, this.mahasiswa});

  @override
  State<FormMahasiswaPage> createState() => _FormMahasiswaPageState();
}

class _FormMahasiswaPageState extends State<FormMahasiswaPage> {
  final _service = MahasiswaService();
  
  // Controller diinisialisasi sebagai private
  final _nimController = TextEditingController();
  final _namaController = TextEditingController();
  final _alamatController = TextEditingController();
  final _jurusanController = TextEditingController();
  final _noHpController = TextEditingController();
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final mhs = widget.mahasiswa;
    if (mhs != null) {
      _nimController.text = mhs.nim;
      _namaController.text = mhs.nama;
      _alamatController.text = mhs.alamat;
      _jurusanController.text = mhs.jurusan;
      _noHpController.text = mhs.noHp;
      _emailController.text = mhs.email;
    }
  }

  @override
  void dispose() {
    // Penting: Selalu dispose controller untuk mencegah memory leak
    _nimController.dispose();
    _namaController.dispose();
    _alamatController.dispose();
    _jurusanController.dispose();
    _noHpController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _simpanData() async {
    final mahasiswa = MahasiswaModel(
      id: widget.mahasiswa?.id,
      nim: _nimController.text,
      nama: _namaController.text,
      alamat: _alamatController.text,
      jurusan: _jurusanController.text,
      noHp: _noHpController.text,
      email: _emailController.text,
    );

    final bool success = widget.mahasiswa == null
        ? await _service.tambahMahasiswa(mahasiswa)
        : await _service.updateMahasiswa(widget.mahasiswa!.id!, mahasiswa);

    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.mahasiswa != null;

    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildTextField(_nimController, 'NIM'),
            _buildTextField(_namaController, 'Nama'),
            _buildTextField(_alamatController, 'Alamat'),
            _buildTextField(_jurusanController, 'Jurusan'),
            _buildTextField(_noHpController, 'No HP'),
            _buildTextField(_emailController, 'Email'),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _simpanData,
                child: Text(isEdit ? 'UPDATE' : 'SIMPAN'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}