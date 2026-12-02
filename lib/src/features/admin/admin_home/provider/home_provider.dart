import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:dasturnomi/src/core/const/appcolors.dart';
import 'package:dasturnomi/src/core/model/samsa_model.dart';

class HomeProvider extends ChangeNotifier {
  static const String _apiUrl =
      'https://6b043efc9e7cafb37dc01ceb.mockapi.io/samsa';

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

  void showAddSamsaDialog(BuildContext context) {
    final nameController = TextEditingController();
    final ingredientsController = TextEditingController();
    final doughController = TextEditingController();
    final qualityController = TextEditingController(text: 'Freshly Baked');
    final priceController = TextEditingController();
    bool isSaving = false;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              backgroundColor: Colors.white,
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Add samsa type',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: darkText,
                            fontFamily: 'Serif',
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(dialogContext),
                          icon: const Icon(Icons.close, color: mutedText),
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildDialogField(
                      'Samsa Name',
                      'e.g. Beef & Onion',
                      nameController,
                    ),
                    const SizedBox(height: 12),
                    _buildDialogField(
                      'Ingredients',
                      'e.g. Beef, onion, cumin',
                      ingredientsController,
                    ),
                    const SizedBox(height: 12),
                    _buildDialogField(
                      'Dough Type',
                      'e.g. Puff pastry',
                      doughController,
                    ),
                    const SizedBox(height: 12),
                    _buildDialogField(
                      'Quality Badge',
                      'e.g. Freshly Baked',
                      qualityController,
                    ),
                    const SizedBox(height: 12),
                    _buildDialogField(
                      'Price',
                      'e.g. 15,000 UZS',
                      priceController,
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isSaving
                            ? null
                            : () async {
                                if (nameController.text.trim().isEmpty) return;
                                setDialogState(() => isSaving = true);

                                await addSamsa(
                                  name: nameController.text.trim(),
                                  ingredients:
                                      ingredientsController.text.trim(),
                                  dough: doughController.text.trim(),
                                  quality: qualityController.text.trim(),
                                  price: priceController.text.trim(),
                                );

                                if (dialogContext.mounted) {
                                  Navigator.pop(dialogContext);
                                }
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryOrange,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: isSaving
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Save samsa',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      nameController.dispose();
      ingredientsController.dispose();
      doughController.dispose();
      qualityController.dispose();
      priceController.dispose();
    });
  }

  Widget _buildDialogField(
    String label,
    String hint,
    TextEditingController controller,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: darkText,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: mutedText, fontSize: 14),
            filled: true,
            fillColor: backgroundColor,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5DDD3)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE5DDD3)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: primaryOrange),
            ),
          ),
        ),
      ],
    );
  }
}