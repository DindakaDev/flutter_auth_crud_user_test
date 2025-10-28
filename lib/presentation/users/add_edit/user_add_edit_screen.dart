import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'user_add_edit_viewmodel.dart';
import '../../../core/app_strings.dart';

class UserAddEditScreen extends StatelessWidget {
  // Route Add User
  static const routeAdd = '/add';
  static const nameAdd = 'addUser';

  // Route Edit User
  static const routeEdit = '/edit/:id';
  static const nameEdit = 'edit';

  final String? id;

  const UserAddEditScreen({super.key, this.id});

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<UserAddEditViewModel>.nonReactive(
      viewModelBuilder: () => UserAddEditViewModel(),
      onViewModelReady: (model) => model.initialize(),
      builder: (context, model, child) {
        return Scaffold(
          appBar: AppBar(
            title: Text(model.screenTitle),
            actions: [
              if (!model.isBusy)
                IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: model.resetForm,
                  tooltip: 'Limpiar formulario',
                ),
            ],
          ),
          body: _buildBody(context, model),
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, UserAddEditViewModel model) {
    if (model.isBusy && model.isEditing && model.user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: _buildForm(context, model),
    );
  }

  Widget _buildForm(BuildContext context, UserAddEditViewModel model) {
    return Form(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Mostrar error si existe
          if (model.hasError)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.red[50],
                border: Border.all(color: Colors.red),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Colors.red),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      model.errorMessage,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),

          // Campo de nombre
          TextFormField(
            decoration: InputDecoration(
              labelText: AppStrings.usersNameLabel,
              hintText: AppStrings.usersNameHint,
              border: const OutlineInputBorder(),
              errorText: model.hasError && model.errorMessage.contains('nombre')
                  ? model.errorMessage
                  : null,
            ),
            onChanged: model.setName,
            initialValue: model.name,
          ),

          const SizedBox(height: 16),

          // Campo de edad
          TextFormField(
            decoration: InputDecoration(
              labelText: AppStrings.usersAgeLabel,
              hintText: AppStrings.usersAgeHint,
              border: const OutlineInputBorder(),
              errorText: model.hasError && model.errorMessage.contains('edad')
                  ? model.errorMessage
                  : null,
            ),
            keyboardType: TextInputType.number,
            onChanged: model.setAge,
            initialValue: model.age,
          ),

          const SizedBox(height: 20),

          // Botón de guardar
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: model.isBusy || !model.canSubmit
                  ? null
                  : () => model.submitForm(() {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(AppStrings.usersSavedSuccess)),
                      );
                      Navigator.of(context).pop();
                    }),
              child: model.isBusy
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(AppStrings.commonSave),
            ),
          ),
        ],
      ),
    );
  }
}
