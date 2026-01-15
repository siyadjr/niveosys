import 'package:flutter/material.dart';
import 'package:machine_task_new/core/theme/app_colors.dart';
import 'package:machine_task_new/views/add_item/screens/add_item_screen.dart';
import 'package:machine_task_new/views/home/controller/home_provider.dart';
import 'package:machine_task_new/views/home/widgets/home_table.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context, listen: false);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.fetchAllItems();
    });
    return Scaffold(
      backgroundColor: primaryColor,
      appBar: AppBar(title: const Text('Home Screen')),
      body: Consumer<HomeProvider>(
        builder: (context, value, child) => value.isLoading
            ? Center(child: const CircularProgressIndicator())
            : Padding(
                padding: const EdgeInsets.all(14.0),
                // child: ListView.builder(
                //   itemCount: value.items.length,
                //   itemBuilder: (context, index) {
                //     final item = value.items[index];
                //     return ListTile(title: Text(item['name']));
                //   },
                // ),
                child: HomeScreenTable(
                  values: value.items,
                  onDelete: (p0) => provider.deleteItem(),
                ),
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (ctx) => AddItemScreen()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
