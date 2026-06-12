import 'package:dio/dio.dart';
import '../models/siswa.dart';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';

class ApiService {
  late Dio _dio;
  
  // Use 10.0.2.2 for Android Emulator, localhost for iOS/Web
  String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    } else if (Platform.isAndroid) {
      return 'http://10.0.2.2:3000';
    } else {
      return 'http://localhost:3000';
    }
  }

  ApiService() {
    _dio = Dio(BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 5),
      receiveTimeout: const Duration(seconds: 3),
    ));
  }

  Future<List<Siswa>> getSiswa() async {
    try {
      final response = await _dio.get('/siswa');
      List data = response.data;
      return data.map((json) => Siswa.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Gagal memuat data siswa: $e');
    }
  }

  Future<Siswa> addSiswa(Siswa siswa) async {
    try {
      final response = await _dio.post('/siswa', data: siswa.toJson());
      return Siswa(
        id: response.data['id'],
        nama: siswa.nama,
        kelas: siswa.kelas,
        nis: siswa.nis,
      );
    } catch (e) {
      throw Exception('Gagal menambah data siswa: $e');
    }
  }

  Future<void> updateSiswa(Siswa siswa) async {
    try {
      await _dio.put('/siswa/${siswa.id}', data: siswa.toJson());
    } catch (e) {
      throw Exception('Gagal mengupdate data siswa: $e');
    }
  }

  Future<void> deleteSiswa(int id) async {
    try {
      await _dio.delete('/siswa/$id');
    } catch (e) {
      throw Exception('Gagal menghapus data siswa: $e');
    }
  }
}
