import 'package:flutter/material.dart';
import 'package:machine_task_new/core/theme/app_colors.dart';
import 'package:machine_task_new/model/items_model.dart';
import 'package:machine_task_new/views/home/widgets/details_card.dart';

class ItemDetailsScreen extends StatelessWidget {
  ItemsModel item;
  ItemDetailsScreen({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(title: Text('${item.name} Details')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 16),
              DetailCard(label: 'ID', value: item.id.toString()),
              DetailCard(label: 'Name', value: item.name),
              DetailCard(label: 'Item Code', value: item.itemCode),
              DetailCard(label: 'Brand', value: item.brand),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
