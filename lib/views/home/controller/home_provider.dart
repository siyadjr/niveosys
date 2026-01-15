import 'package:flutter/material.dart';
import 'package:machine_task_new/model/items_model.dart';
import 'package:machine_task_new/service/backend_service.dart';

class HomeProvider extends ChangeNotifier {
  bool _isLoading = false;
  List<ItemsModel> items = [];
  final backendService = BackendService();
  bool get isLoading => _isLoading;
  Future<void> fetchAllItems() async {
    _isLoading = true;
    notifyListeners();
    items = [
      ItemsModel(
        id: 1,
        name: 'Item 1',
        itemCode: 'IC001',
        brand: 'Brand A',
        tax: 10,
      ),

      ItemsModel(
        id: 1,
        name: 'Item 1',
        itemCode: 'IC001',
        brand: 'Brand A',
        tax: 10,
      ),
      ItemsModel(
        id: 1,
        name: 'Item 1',
        itemCode: 'IC001',
        brand: 'Brand A',
        tax: 10,
      ),
    ];
    await Future.delayed(const Duration(seconds: 2)); // Simulate network delay
    _isLoading = false;
    // await backendService.fetchAllItems();
    notifyListeners();
  }

  Future<void> deleteItem() async {
    _isLoading = true;
    notifyListeners();
    backendService.deleteItem();
    await Future.delayed(const Duration(seconds: 2)); // Simulate network delay
    _isLoading = false;
    notifyListeners();
    await fetchAllItems();
  }
}
