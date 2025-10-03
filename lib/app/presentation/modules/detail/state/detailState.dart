// lib/app/presentation/modules/detail/state/detailState.dart
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'detailState.freezed.dart';

@freezed
abstract class DetailState with _$DetailState {
  const factory DetailState({
    @Default(false) bool isLoading,
    @Default(null) User? user,
    @Default(null) String? error,
    @Default(0) int currentTabIndex,
    @Default(false) bool isEditing,
    @Default('') String userId, // ✅ MOVIDO: userId ahora está en el estado
  }) = _DetailState;

  factory DetailState.initial() => const DetailState();
}