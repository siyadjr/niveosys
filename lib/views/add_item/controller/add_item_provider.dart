import 'package:flutter/material.dart';
import 'package:machine_task_new/model/items_model.dart';
import 'package:machine_task_new/service/backend_service.dart';

class AddItemProvider extends ChangeNotifier {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController itemCodeController = TextEditingController();
  final TextEditingController brandController = TextEditingController();
  final TextEditingController taxController = TextEditingController();
  final BackendService _backendService = BackendService();
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  Future<void> addItem(BuildContext context) async {
    if (nameController.text.isEmpty ||
        itemCodeController.text.isEmpty ||
        brandController.text.isEmpty ||
        taxController.text.isEmpty) {
      showsnackBar(context, 'Please fill all fields');
      return;
    }
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2)); // Simulate network delay
    _isLoading = false;
    notifyListeners();
    disposeController();
    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  Future<void> editItem(BuildContext context, int id) async {
    if (nameController.text.isEmpty ||
        itemCodeController.text.isEmpty ||
        brandController.text.isEmpty ||
        taxController.text.isEmpty) {
      showsnackBar(context, 'Please fill all fields');
      return;
    }
    _isLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2)); // Simulate network delay
    _isLoading = false;
    notifyListeners();
    disposeController();
    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  void disposeController() {
    nameController.clear();
    itemCodeController.clear();
    brandController.clear();
    taxController.clear();
  }

  void setEditItemValues(ItemsModel item) {
    nameController.text = item.name;
    itemCodeController.text = item.itemCode;
    brandController.text = item.brand;
    taxController.text = item.tax.toString();
  }

  String? validateText(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter item data';
    }
    return null;
  }

  void showsnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
}
