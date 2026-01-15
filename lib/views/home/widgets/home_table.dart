import 'package:flutter/material.dart';
import 'package:flutter_animator/flutter_animator.dart';
import 'package:machine_task_new/model/items_model.dart';
import 'package:machine_task_new/views/add_item/screens/add_item_screen.dart';
import 'package:machine_task_new/views/home/screens/item_details_screen.dart';

class HomeScreenTable extends StatelessWidget {
  final List<ItemsModel> values;
  final void Function(ItemsModel)? onDelete;

  HomeScreenTable({super.key, required this.values, this.onDelete});

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      preferences: AnimationPreferences(duration: Duration(milliseconds: 800)),
      child: Table(
        children: [
          for (var item in values)
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text('ID: ${item.id}'),
                ),
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text('Name: ${item.name}'),
                ),
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text('Item Code: ${item.itemCode}'),
                ),
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text('Brand: ${item.brand}'),
                ),
                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Text('Tax: ${item.tax}%'),
                ),

                Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: SizedBox(
                    width: 100,
                    child: DropdownButton<String?>(
                      isDense: true,
                      isExpanded: true,
                      value: null,
                      hint: const Text(
                        'Action',
                        overflow: TextOverflow.ellipsis,
                      ),
                      items: const [
                        DropdownMenuItem<String>(
                          value: 'view',
                          child: Text('View', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem<String>(
                          value: 'edit',
                          child: Text('Edit', overflow: TextOverflow.ellipsis),
                        ),
                        DropdownMenuItem<String>(
                          value: 'delete',
                          child: Text(
                            'Delete',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                      onChanged: (String? action) {
                        if (action == null) return;
                        final id = item.id;
                        switch (action) {
                          case 'view':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => ItemDetailsScreen(item: item),
                              ),
                            );
                            break;
                          case 'edit':
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (ctx) => AddItemScreen(editItem: item),
                              ),
                            );
                            break;
                          case 'delete':
                            showConfirmationDialogue(context, item);
                            break;
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Future<void> showConfirmationDialogue(
    BuildContext context,
    ItemsModel item,
  ) async {
    return showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Item'),
        content: const Text('Are you sure you want to delete this item?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              if (onDelete != null) onDelete!(item);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
