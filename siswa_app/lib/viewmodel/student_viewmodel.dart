import 'package:flutter/foundation.dart';
import '../models/siswa.dart';
import '../services/api_service.dart';

enum ViewState { idle, loading, success, error }

class StudentViewModel extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<Siswa> _siswaList = [];
  List<Siswa> get siswaList => _siswaList;

  ViewState _state = ViewState.idle;
  ViewState get state => _state;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  Future<void> fetchSiswa() async {
    _setState(ViewState.loading);
    try {
      _siswaList = await _apiService.getSiswa();
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  Future<bool> addSiswa(Siswa siswa) async {
    _setState(ViewState.loading);
    try {
      await _apiService.addSiswa(siswa);
      await fetchSiswa(); // Refresh list
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
      return false;
    }
  }

  Future<bool> updateSiswa(Siswa siswa) async {
    _setState(ViewState.loading);
    try {
      await _apiService.updateSiswa(siswa);
      await fetchSiswa(); // Refresh list
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
      return false;
    }
  }

  Future<bool> deleteSiswa(int id) async {
    _setState(ViewState.loading);
    try {
      await _apiService.deleteSiswa(id);
      await fetchSiswa(); // Refresh list
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
      return false;
    }
  }

  void _setState(ViewState state) {
    _state = state;
    notifyListeners();
  }
}
