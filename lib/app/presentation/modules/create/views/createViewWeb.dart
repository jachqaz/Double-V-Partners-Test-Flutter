import 'package:double_v_partners/app/presentation/modules/create/views/widgets/personalInfoSection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/address/address.dart';
import '../controller/createController.dart';
import 'actions/createUserActions.dart';

class CreateViewWeb extends StatefulWidget {
  const CreateViewWeb({super.key});

  @override
  State<CreateViewWeb> createState() => _CreateViewWebState();
}

class _CreateViewWebState extends State<CreateViewWeb> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    CreateController createController = context.read<CreateController>();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 120, vertical: 20),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildHeader(),
            SizedBox(height: 20),
            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildPersonalInfo(createController)),
                  SizedBox(width: 20),
                  Expanded(child: _buildAddresses(context, createController)),
                ],
              ),
            ),
            SizedBox(height: 20),
            _buildCreateButton(createController),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      elevation: 4,
      child: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.blue[50]!, Colors.white],
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.person_add, size: 32, color: Colors.blue[700]),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Crear Nuevo Usuario',
                      style:
                          TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Completa la información del usuario',
                      style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPersonalInfo(CreateController createController) {
    return PersonalInfoSection(
      nameController: createController.nameController,
      lastnameController: createController.lastnameController,
      birthDateController: createController.birthDateController,
      onSelectDate: () => _selectDate(context, createController),
    );
  }

  Widget _buildAddresses(
      BuildContext context, CreateController createController) {
    return AddressesSection(
      addresses: createController.addresses,
      onAddAddress: () => _addAddress(context, createController),
      onEditAddress: (address, index) =>
          _editAddress(context, createController, address, index),
      onDeleteAddress: (index) =>
          _deleteAddress(context, createController, index),
    );
  }

  Widget _buildCreateButton(CreateController createController) {
    return SizedBox(
      width: 300,
      child: CreateButton(
        isFormValid: createController.isFormValid,
        onCreate: () => _createUser(createController),
      ),
    );
  }

  void _selectDate(BuildContext context, CreateController createController) {
    // CreateUserActions.selectDate(context, createController.setBirthDate);
  }

  void _addAddress(BuildContext context, CreateController createController) {
    CreateUserActions.showAddressForm(
      context: context,
      onSave: createController.addAddress,
    );
  }

  void _editAddress(BuildContext context, CreateController createController,
      Address address, int index) {
    CreateUserActions.showAddressForm(
      context: context,
      initialAddress: address,
      onSave: (updatedAddress) =>
          createController.updateAddress(index, updatedAddress),
    );
  }

  void _deleteAddress(
      BuildContext context, CreateController createController, int index) {
    CreateUserActions.confirmDeleteAddress(
      context: context,
      onConfirm: () => createController.removeAddress(index),
    );
  }

  void _createUser(CreateController createController) {
    if (_formKey.currentState!.validate() && createController.isFormValid) {
      final user = createController.createUser();
      // widget.onUserCreated?.call(user);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Usuario creado exitosamente'),
            backgroundColor: Colors.green[600]),
      );
      Navigator.of(context).pop(user);
    }
  }
}
