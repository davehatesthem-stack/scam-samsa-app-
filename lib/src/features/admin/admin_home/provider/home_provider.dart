import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:dasturnomi/src/core/model/samsa_model.dart';

class HomeProvider extends ChangeNotifier {
  static const String _apiUrl = 'https://6b043efc9e7cafb37dc01ceb.mockapi.io/samsa';

  List<SamsaModel> _allSamsas = [];
  List<SamsaModel> _filteredSamsas = [];
  bool _isLoading = true;
  int _currentTab = 0;

  List<SamsaModel> get filteredSamsas => _filteredSamsas;
  bool get isLoading => _isLoading;
  int get currentTab => _currentTab;
  int get totalCount => _allSamsas.length;

  HomeProvider() {
    fetchSamsas();
  }

  void setTab(int index) {
    _currentTab = index;
    notifyListeners();
  }

  Future<void> fetchSamsas() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.get(Uri.parse(_apiUrl));
      if (response.statusCode == 200) {
        final List<dynamic> decoded = json.decode(response.body);
        _allSamsas = decoded.map((e) => SamsaModel.fromJson(e)).toList();
        _filteredSamsas = _allSamsas;
      }
    } catch (_) {
      // Handle error silently or log it
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchSamsas(String query) {
    final q = query.toLowerCase();
    if (q.isEmpty) {
      _filteredSamsas = _allSamsas;
    } else {
      _filteredSamsas = _allSamsas.where((item) {
        return item.name.toLowerCase().contains(q) ||
            item.ingredients.toLowerCase().contains(q);
      }).toList();
    }
    notifyListeners();
  }

  Future<void> addSamsa({
    required String name,
    required String ingredients,
    required String dough,
    required String quality,
    required String price,
  }) async {
    try {
      await http.post(
        Uri.parse(_apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': name,
          'ingredients': ingredients,
          'dough': dough,
          'quality': quality,
          'price': price,
        }),
      );
      await fetchSamsas();
    } catch (_) {}
  }

  Future<void> deleteSamsa(String id) async {
    try {
      await http.delete(Uri.parse('$_apiUrl/$id'));
      await fetchSamsas();
    } catch (_) {}
  }
}