import 'package:dio/dio.dart';
import '../models/mahasiswa_model.dart';

class MahasiswaService {
  // Menggunakan BaseOptions untuk efisiensi URL
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'http://192.168.1.7:8000/api/',
      headers: {'Accept': 'application/json'},
    ),
  );

  final String _endpoint = 'mahasiswa';

  /// Mengambil semua data mahasiswa
  Future<List<MahasiswaModel>> getMahasiswa() async {
    try {
      final response = await _dio.get(_endpoint);
      final List data = response.data['data'];
      return data.map((e) => MahasiswaModel.fromJson(e)).toList();
    } catch (e) {
      print('ERROR GET: $e');
      return [];
    }
  }

  /// Menambah data mahasiswa baru
  Future<bool> tambahMahasiswa(MahasiswaModel mahasiswa) async {
    try {
      final response = await _dio.post(_endpoint, data: mahasiswa.toJson());
      return response.data['success'] ?? false;
    } catch (e) {
      print('ERROR TAMBAH: $e');
      return false;
    }
  }

  /// Memperbarui data mahasiswa berdasarkan ID
  Future<bool> updateMahasiswa(int id, MahasiswaModel mahasiswa) async {
    try {
      final response = await _dio.put('$_endpoint/$id', data: mahasiswa.toJson());
      return response.data['success'] ?? false;
    } catch (e) {
      print('ERROR UPDATE: $e');
      return false;
    }
  }

  /// Menghapus data mahasiswa berdasarkan ID
  Future<bool> hapusMahasiswa(int id) async {
    try {
      final response = await _dio.delete('$_endpoint/$id');
      return response.data['success'] ?? false;
    } catch (e) {
      print('ERROR DELETE: $e');
      return false;
    }
  }
}