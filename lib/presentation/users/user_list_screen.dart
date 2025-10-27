import 'package:auth_crud_user/core/app_strings.dart';
import 'package:auth_crud_user/presentation/users/add_edit/user_add_edit_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class UserListScreen extends StatelessWidget {
  static const route = '/users';
  static const name = 'users';
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.usersTitle)),
      body: _listUsersWidget(context),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(UserAddEditScreen.nameAdd);
        },
        tooltip: AppStrings.usersAdd,
        child: Icon(Icons.add),
      ),
    );
  }

  Widget? _listUsersWidget(BuildContext context) {
    return ListView.builder(
      itemCount: 40,
      padding: EdgeInsets.only(bottom: 150),
      itemBuilder: (context, pos) => _itemUserWidget(context, pos),
    );
  }

  Widget _itemUserWidget(BuildContext context, int pos) {
    final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');
    final createdAt = dateFormat.format(DateTime(2024, 9, 24, 0, 23));
    final updatedAt = dateFormat.format(DateTime(2024, 9, 24, 0, 23));
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade50,
                child: const Icon(Icons.person, color: Colors.blue),
              ),
              title: const Text(
                "Ismael Castillo",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              subtitle: Text("users_age_param".tr(args: ["31"])),
            ),
            const Divider(),
            Wrap(
              spacing: 20,
              runSpacing: 10,
              children: [
                _infoRow(Icons.calendar_month, AppStrings.usersCreated, createdAt),
                _infoRow(Icons.update, AppStrings.usersUpdated, updatedAt),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  label: Text(AppStrings.usersEdit),
                  onPressed: () {
                    context.pushNamed(UserAddEditScreen.nameEdit, pathParameters: {'id': "1"});
                  },
                ),
                const SizedBox(width: 10),
                TextButton.icon(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: Text(AppStrings.commonDelete),
                  onPressed: () {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 18),
        const SizedBox(width: 6),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(color: Colors.grey.shade700)),
      ],
    );
  }
}
