import 'package:flutter/material.dart';
import 'package:machine_task_new/core/common_widgets/custom_text_formfield.dart';
import 'package:machine_task_new/core/theme/app_colors.dart';
import 'package:machine_task_new/model/items_model.dart';
import 'package:machine_task_new/views/add_item/controller/add_item_provider.dart';
import 'package:provider/provider.dart';

class AddItemScreen extends StatelessWidget {
  ItemsModel? editItem;
  AddItemScreen({super.key, this.editItem});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AddItemProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (editItem != null) {
        provider.setEditItemValues(editItem!);
      }
    });
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(title: Text(editItem != null ? 'Edit Item' : 'Add Items')),
      body: Column(
        children: [
          CustomTextFormField(
            validator: provider.validateText,
            controller: provider.nameController,
            label: 'Name',
          ),
          CustomTextFormField(
            controller: provider.itemCodeController,
            label: 'Item Code',
            validator: provider.validateText,
          ),
          CustomTextFormField(
            controller: provider.brandController,
            label: 'Brand',
            validator: provider.validateText,
          ),
          CustomTextFormField(
            controller: provider.taxController,
            label: 'Tax',
            validator: provider.validateText,
          ),
          SizedBox(height: 10),
          Consumer<AddItemProvider>(
            builder: (context, value, child) => value.isLoading
                ? CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: () async {
                      if (editItem != null) {
                        await provider.editItem(context, editItem!.id);
                      } else {
                        await provider.addItem(context);
                      }
                    },
                    child: Text('Add Item'),
                  ),
          ),
        ],
      ),
    );
  }
}
