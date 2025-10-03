import 'package:double_v_partners/app/presentation/modules/create/views/widgets/personalInfoSection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../domain/models/address/address.dart';
import '../controller/createController.dart';
import 'actions/createUserActions.dart';

class CreateViewMobile extends StatefulWidget {
  const CreateViewMobile({super.key});

  @override
  State<CreateViewMobile> createState() => _CreateViewMobileState();
}

class _CreateViewMobileState extends State<CreateViewMobile> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    CreateController createController = context.read<CreateController>();
    return Padding(
      padding: EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              PersonalInfoSection(
                nameController: createController.nameController,
                lastnameController: createController.lastnameController,
                birthDateController: createController.birthDateController,
                onSelectDate: () => _selectDate(context, createController),
              ),
              SizedBox(height: 20),
              AddressesSection(
                addresses: createController.addresses,
                onAddAddress: () => _addAddress(context, createController),
                onEditAddress: (address, index) =>
                    _editAddress(context, createController, address, index),
                onDeleteAddress: (index) =>
                    _deleteAddress(context, createController, index),
              ),
              SizedBox(height: 20),
              CreateButton(
                isFormValid: createController.isFormValid,
                onCreate: () => _createUser(createController),
              ),
            ],
          ),
        ),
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
