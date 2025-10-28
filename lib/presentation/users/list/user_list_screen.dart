import 'package:auth_crud_user/core/app_strings.dart';
import 'package:auth_crud_user/domain/entities/user_data.dart';
import 'package:auth_crud_user/presentation/users/add_edit/user_add_edit_screen.dart';
import 'package:auth_crud_user/presentation/users/list/bloc/user_list_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class UserListScreen extends StatelessWidget {
  static const route = '/users';
  static const name = 'users';

  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.usersTitle)),
      body: BlocConsumer<UserListBloc, UserListState>(
        listener: (context, state) {
          if (state is UserListError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return _buildBody(context, state);
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pushNamed(UserAddEditScreen.nameAdd);
        },
        tooltip: AppStrings.usersAdd,
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildBody(BuildContext context, UserListState state) {
    if (state is UserListInitial) {
      context.read<UserListBloc>().add(LoadUsers());
      return const Center(child: CircularProgressIndicator());
    } else if (state is UserListLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is UserListEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.people_outline, size: 64, color: Colors.grey),
            Text(AppStrings.usersEmpty),
          ],
        ),
      );
    } else if (state is UserListLoaded) {
      return _listUsersWidget(context, state.users);
    } else if (state is UserListError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(state.message),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => context.read<UserListBloc>().add(LoadUsers()),
              child: Text(AppStrings.commonRetry),
            ),
          ],
        ),
      );
    } else {
      return Center(child: Text(AppStrings.commonNotKnown));
    }
  }

  Widget _listUsersWidget(BuildContext context, List<UserData> users) {
    return ListView.builder(
      itemCount: users.length,
      padding: const EdgeInsets.only(bottom: 150),
      itemBuilder: (context, index) => _itemUserWidget(context, users[index]),
    );
  }

  Widget _itemUserWidget(BuildContext context, UserData user) {
    final dateFormat = DateFormat('dd MMM yyyy, hh:mm a');
    final createdAt = dateFormat.format(user.createdAt);
    final updatedAt = dateFormat.format(user.updatedAt);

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
              title: Text(
                user.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text('users_age_param'.tr(args: [user.age.toString()])),
            ),
            const Divider(),
            Wrap(
              spacing: 20,
              runSpacing: 10,
              children: [
                _infoRow(
                  Icons.calendar_month,
                  AppStrings.usersCreated,
                  createdAt,
                ),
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
                    context.pushNamed(
                      UserAddEditScreen.nameEdit,
                      pathParameters: {'id': user.id},
                    );
                  },
                ),
                const SizedBox(width: 10),
                TextButton.icon(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: Text(AppStrings.commonDelete),
                  onPressed: () {
                    _showDeleteDialog(context, user);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, UserData user) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(AppStrings.commonDeleteConfirmationTitle),
          content: Text('common_delete_message'.tr(args: [user.name])),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(AppStrings.commonCancel),
            ),
            TextButton(
              onPressed: () {
                context.read<UserListBloc>().add(DeleteUser(user.id));
                Navigator.of(context).pop();
              },
              child: Text(
                AppStrings.commonDelete,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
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
