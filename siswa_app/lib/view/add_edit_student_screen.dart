import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/siswa.dart';
import '../viewmodel/student_viewmodel.dart';

class AddEditStudentScreen extends StatefulWidget {
  final Siswa? siswa;

  const AddEditStudentScreen({Key? key, this.siswa}) : super(key: key);

  @override
  _AddEditStudentScreenState createState() => _AddEditStudentScreenState();
}

class _AddEditStudentScreenState extends State<AddEditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _namaController;
  late TextEditingController _kelasController;
  late TextEditingController _nisController;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.siswa?.nama ?? '');
    _kelasController = TextEditingController(text: widget.siswa?.kelas ?? '');
    _nisController = TextEditingController(text: widget.siswa?.nis ?? '');
  }

  @override
  void dispose() {
    _namaController.dispose();
    _kelasController.dispose();
    _nisController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      final viewModel = Provider.of<StudentViewModel>(context, listen: false);
      final newSiswa = Siswa(
        id: widget.siswa?.id,
        nama: _namaController.text,
        kelas: _kelasController.text,
        nis: _nisController.text,
      );

      bool success = false;
      if (widget.siswa == null) {
        success = await viewModel.addSiswa(newSiswa);
      } else {
        success = await viewModel.updateSiswa(newSiswa);
      }

      setState(() {
        _isLoading = false;
      });

      if (success) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.siswa == null ? 'Data berhasil ditambahkan!' : 'Data berhasil diupdate!',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xFFFF6B9D),
          ),
        );
        if (Navigator.canPop(context)) {
          Navigator.of(context).pop();
        } else {
          _namaController.clear();
          _kelasController.clear();
          _nisController.clear();
        }
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Terjadi kesalahan: ${viewModel.errorMessage}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
            backgroundColor: const Color(0xFFFF4D4D),
          ),
        );
      }
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF7C69FF), // Secondary color
                fontSize: 14,
                fontWeight: FontWeight.bold,
                fontFamily: 'Inter',
              ),
            ),
          ),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            style: const TextStyle(
              color: Color(0xFF2D1B24),
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0x4D6B4D5B)),
              filled: true,
              fillColor: const Color(0xFFFFF9FB),
              prefixIcon: Icon(icon, color: const Color(0x666B4D5B)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFF5E9ED), width: 2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFFF6B9D), width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFFF4D4D), width: 2),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFFF4D4D), width: 2),
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Wajib diisi';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.siswa != null;
    final canPop = Navigator.canPop(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: canPop
          ? AppBar(
              backgroundColor: Colors.white.withOpacity(0.9),
              elevation: 0,
              iconTheme: const IconThemeData(color: Color(0xFF2D1B24)),
              title: const Text(
                'Glacier Siswa',
                style: TextStyle(
                  color: Color(0xFF2D1B24),
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
              shape: const Border(
                bottom: BorderSide(color: Color(0xFFFFE4EC), width: 4),
              ),
            )
          : null,
      body: SafeArea(
        child: _isLoading
            ? const Center(child: CircularProgressIndicator(color: Color(0xFFFF6B9D)))
            : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE4EC),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'PORTAL AKADEMIK',
                          style: TextStyle(
                            color: Color(0xFFFF6B9D),
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isEditing ? 'Edit Siswa' : 'Tambah Siswa',
                        style: const TextStyle(
                          color: Color(0xFF2D1B24),
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          fontFamily: 'Inter',
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isEditing
                            ? 'Perbarui detail akademik siswa.'
                            : 'Masukkan detail akademik untuk mendaftarkan siswa baru ke sistem.',
                        style: const TextStyle(
                          color: Color(0xFF6B4D5B),
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 32),
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: const Color(0xFFF5E9ED), width: 2),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0xFFF5E9ED),
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            _buildTextField(
                              controller: _namaController,
                              label: 'Nama Lengkap',
                              hint: 'Masukkan nama lengkap siswa',
                              icon: Icons.person,
                            ),
                            _buildTextField(
                              controller: _kelasController,
                              label: 'Kelas (misal: XII IPA 1)',
                              hint: 'Contoh: XII IPA 1',
                              icon: Icons.class_,
                            ),
                            _buildTextField(
                              controller: _nisController,
                              label: 'Nomor Induk Siswa (NIS)',
                              hint: 'Nomor Induk Siswa',
                              icon: Icons.badge,
                              keyboardType: TextInputType.number,
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFF6B9D).withOpacity(0.2),
                                    blurRadius: 30,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: _submit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFF6B9D),
                                  foregroundColor: Colors.white,
                                  minimumSize: const Size(double.infinity, 60),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  elevation: 0,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.save, size: 24),
                                    const SizedBox(width: 8),
                                    Text(
                                      isEditing ? 'Simpan Perubahan' : 'Simpan',
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w900,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: const Color(0xFFF5E9ED), width: 2),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0xFFF5E9ED),
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFEEECFF),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.history, color: Color(0xFF7C69FF), size: 20),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          'PEMBARUAN',
                                          style: TextStyle(
                                            color: Color(0x996B4D5B),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: 1.0,
                                          ),
                                        ),
                                        Text(
                                          'Baru saja',
                                          style: TextStyle(
                                            color: Color(0xFF2D1B24),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(color: const Color(0xFFF5E9ED), width: 2),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0xFFF5E9ED),
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(12),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFFFFF0D6),
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.security, color: Color(0xFFFFB866), size: 20),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: const [
                                        Text(
                                          'PRIVASI',
                                          style: TextStyle(
                                            color: Color(0x996B4D5B),
                                            fontSize: 10,
                                            fontWeight: FontWeight.w900,
                                            letterSpacing: 1.0,
                                          ),
                                        ),
                                        Text(
                                          'Enkripsi',
                                          style: TextStyle(
                                            color: Color(0xFF2D1B24),
                                            fontSize: 14,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
