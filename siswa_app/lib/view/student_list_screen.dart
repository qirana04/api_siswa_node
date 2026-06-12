import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/student_viewmodel.dart';
import 'add_edit_student_screen.dart';

class StudentListScreen extends StatefulWidget {
  const StudentListScreen({Key? key}) : super(key: key);

  @override
  _StudentListScreenState createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<StudentViewModel>(context, listen: false).fetchSiswa();
    });
  }

  void _showDeleteDialog(BuildContext context, int id) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Color(0xFFFFE4EC), width: 2),
          ),
          title: const Text('Hapus Data', style: TextStyle(color: Color(0xFF2D1B24), fontWeight: FontWeight.bold)),
          content: const Text('Apakah Anda yakin ingin menghapus data siswa ini?', style: TextStyle(color: Color(0xFF6B4D5B))),
          actions: [
            TextButton(
              child: const Text('Batal', style: TextStyle(color: Color(0xFF6B4D5B), fontWeight: FontWeight.bold)),
              onPressed: () => Navigator.of(ctx).pop(),
            ),
            TextButton(
              child: const Text('Hapus', style: TextStyle(color: Color(0xFFFF4D4D), fontWeight: FontWeight.bold)),
              onPressed: () {
                Provider.of<StudentViewModel>(context, listen: false).deleteSiswa(id);
                Navigator.of(ctx).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.white.withOpacity(0.9),
        elevation: 0,
        toolbarHeight: 70,
        shape: const Border(
          bottom: BorderSide(color: Color(0xFFFFE4EC), width: 4),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFF6B9D),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.school, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            const Text(
              'Glacier Siswa',
              style: TextStyle(
                color: Color(0xFFFF6B9D),
                fontSize: 20,
                fontWeight: FontWeight.w900,
                fontFamily: 'Inter',
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFFF6B9D), width: 2),
              image: const DecorationImage(
                image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuA7K0zQi_flRK4eVnUX69DID7ZcsWwFRT3aKbTI1SneffRFhVlidLex3XPzyOWl3lJYzlNujk8T-OQI2lmn59yY7H7OhpFLv-YNmvWp3CzTl1YsOCTk6CyS4MH4SyVieHhusIHuXy5b03KqpG630kMLbn9Q3iNM_ygviNXvHmYD5okzlEmzxbnYc_jq1Q25lIER0Q_LGFetqVQNQmdahY-xG1FxmxumQCYvhPiw6L8aed25D38FgXu_UNe-WdXkPmUYdOHyXWVzRd8D'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Consumer<StudentViewModel>(
          builder: (context, viewModel, child) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Daftar Siswa',
                        style: TextStyle(
                          color: Color(0xFF2D1B24),
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          fontFamily: 'Inter',
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Kelola dan lihat pendaftaran siswa aktif',
                        style: TextStyle(
                          color: Color(0xFF6B4D5B),
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Search Bar
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFE8D5DD), width: 2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: TextField(
                          onChanged: (value) => setState(() => _searchQuery = value),
                          style: const TextStyle(
                            color: Color(0xFF2D1B24),
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Cari siswa...',
                            hintStyle: TextStyle(color: Color(0x666B4D5B)),
                            prefixIcon: Icon(Icons.search, color: Color(0xFFFF6B9D)),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: () {
                    if (viewModel.state == ViewState.loading && viewModel.siswaList.isEmpty) {
                      return const Center(child: CircularProgressIndicator(color: Color(0xFFFF6B9D)));
                    }
                    if (viewModel.state == ViewState.error && viewModel.siswaList.isEmpty) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline, color: Color(0xFFFF4D4D), size: 48),
                            const SizedBox(height: 16),
                            Text(
                              'Terjadi kesalahan:\n${viewModel.errorMessage}',
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Color(0xFFFF4D4D)),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () => viewModel.fetchSiswa(),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFFF6B9D),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('Coba Lagi'),
                            )
                          ],
                        ),
                      );
                    }
                    
                    final filteredList = viewModel.siswaList.where((s) {
                      return s.nama.toLowerCase().contains(_searchQuery.toLowerCase()) || 
                             s.nis.toLowerCase().contains(_searchQuery.toLowerCase());
                    }).toList();

                    if (filteredList.isEmpty) {
                      return const Center(
                        child: Text(
                          'Belum ada data siswa',
                          style: TextStyle(color: Color(0xFF6B4D5B), fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      );
                    }

                    return RefreshIndicator(
                      color: const Color(0xFFFF6B9D),
                      backgroundColor: Colors.white,
                      onRefresh: () => viewModel.fetchSiswa(),
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final siswa = filteredList[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 24),
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: const Color(0xFFE8D5DD), width: 2),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0xFFFFE4EC),
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 64,
                                      height: 64,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFE4EC),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: const Color(0xFFFFE4EC), width: 2),
                                      ),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(14),
                                        child: Image.network(
                                          'https://ui-avatars.com/api/?name=${siswa.nama.replaceAll(" ", "+")}&background=FFE4EC&color=FF6B9D&bold=true&size=128',
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'NAMA',
                                            style: TextStyle(
                                              color: Color(0xFFFF6B9D),
                                              fontSize: 10,
                                              fontWeight: FontWeight.w900,
                                              letterSpacing: 2.0,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            siswa.nama,
                                            style: const TextStyle(
                                              color: Color(0xFF2D1B24),
                                              fontSize: 18,
                                              fontWeight: FontWeight.w900,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'KELAS',
                                            style: TextStyle(
                                              color: Color(0xFF6B4D5B),
                                              fontSize: 10,
                                              fontWeight: FontWeight.w900,
                                              letterSpacing: 2.0,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFEEECFF),
                                              borderRadius: BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              siswa.kelas,
                                              style: const TextStyle(
                                                color: Color(0xFF7C69FF),
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'NIS',
                                            style: TextStyle(
                                              color: Color(0xFF6B4D5B),
                                              fontSize: 10,
                                              fontWeight: FontWeight.w900,
                                              letterSpacing: 2.0,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            siswa.nis,
                                            style: const TextStyle(
                                              color: Color(0xFF2D1B24),
                                              fontSize: 14,
                                              fontFamily: 'monospace',
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => AddEditStudentScreen(siswa: siswa),
                                            ),
                                          );
                                        },
                                        borderRadius: BorderRadius.circular(12),
                                        child: Container(
                                          height: 44,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFEEECFF),
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Icon(Icons.edit, color: Color(0xFF7C69FF)),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          if (siswa.id != null) {
                                            _showDeleteDialog(context, siswa.id!);
                                          }
                                        },
                                        borderRadius: BorderRadius.circular(12),
                                        child: Container(
                                          height: 44,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFFFEBEE), // red-50 approx
                                            borderRadius: BorderRadius.circular(12),
                                          ),
                                          child: const Icon(Icons.delete, color: Color(0xFFFF4D4D)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  }(),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
