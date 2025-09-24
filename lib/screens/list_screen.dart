import 'package:flutter/material.dart';
import '../models/item_model.dart';
import '../widgets/add_item_dialog.dart';
import '../widgets/edit_item_dialog.dart';
import 'login_screen.dart';

class ListScreen extends StatefulWidget {
  @override
  _ListScreenState createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  List<Item> items = [];
  int nextId = 1;

  void _addItem(String name, String description) {
    setState(() {
      items.add(Item(
        id: nextId++,
        name: name,
        description: description,
        createdAt: DateTime.now(),
      ));
    });
  }

  void _editItem(int id, String newName, String newDescription) {
    setState(() {
      int index = items.indexWhere((item) => item.id == id);
      if (index != -1) {
        items[index] = Item(
          id: id,
          name: newName,
          description: newDescription,
          createdAt: items[index].createdAt,
        );
      }
    });
  }

  void _deleteItem(int id) {
    setState(() {
      items.removeWhere((item) => item.id == id);
    });
  }

  void _showAddDialog() {
    showDialog(
      context: context,
      builder: (context) => AddItemDialog(onAdd: _addItem),
    );
  }

  void _showEditDialog(Item item) {
    showDialog(
      context: context,
      builder: (context) => EditItemDialog(
        item: item,
        onEdit: _editItem,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('إدارة القائمة'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.list_alt, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text('لا توجد عناصر في القائمة',
                      style: TextStyle(fontSize: 18)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                Item item = items[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),
                    title: Text(item.name,
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(item.description),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => _showEditDialog(item),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteItem(item.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddDialog,
        child: Icon(Icons.add),
        tooltip: 'إضافة عنصر جديد',
      ),
    );
  }
}
