import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/item_provider.dart';
import '../providers/user_profile_provider.dart';
import '../screens/edit_item_screen.dart';
import '../screens/edit_user_screen.dart';

class ItemListScreen extends StatelessWidget {
  static const routeName = '/';

  const ItemListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer<UserProfileProvider>(
          builder: (context, userProfileProvider, child) {
            return Text('รายการสินค้า (ผู้ใช้: ${userProfileProvider.username})');
          },
        ),
      ),

      body: Consumer<ItemProvider>(
        builder: (context, itemProvider, child) {
          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            itemCount: itemProvider.items.length,
            itemBuilder: (context, ind) {
              final item = itemProvider.items[ind];
              return ListTile(
                title: Text('${item.name}'),
                subtitle: Text('${item.description}'),
                trailing: Text('฿${item.price}'),
                onTap: () {
                  // เปิดหน้าจอแก้ไขโดยส่ง id ของ item
                  Navigator.of(context).pushNamed(
                    EditItemScreen.routeName,
                    arguments: item.id,
                  );
                },
              );
            },
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).pushNamed(EditUserScreen.routeName);
            },
            icon: Icon(Icons.edit_sharp),
            label: Text('แก้ไขโปรไฟล์'),
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 54),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          ),
        ),
      ),
    );
  }
}