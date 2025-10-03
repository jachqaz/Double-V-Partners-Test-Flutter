// lib/app/presentation/modules/create/state/createState.dart
import 'package:double_v_partners/app/domain/models/address/address.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'createState.freezed.dart';

@freezed
abstract class CreateState with _$CreateState {
  const factory CreateState({
    @Default(false) bool isLoading,
    @Default(null) String? error,
    @Default([]) List<Address> addresses,
    @Default(null) DateTime? birthDate,
    @Default(false) bool isFormValid,
  }) = _CreateState;

  factory CreateState.initial() => const CreateState();
}