// lib/app/presentation/modules/create/views/widgets/create_button_widget.dart
import 'package:flutter/material.dart';

class CreateButtonWidget extends StatelessWidget {
  final bool isFormValid;
  final bool isLoading;
  final VoidCallback onCreate;

  const CreateButtonWidget({
    super.key,
    required this.isFormValid,
    required this.isLoading,
    required this.onCreate,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: isFormValid && !isLoading ? onCreate : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: isFormValid ? Colors.blue[600] : Colors.grey[400],
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                'Crear Usuario',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
      ),
    );
  }
}
