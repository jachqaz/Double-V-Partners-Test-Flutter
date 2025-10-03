// lib/app/presentation/modules/home/state/homeState.dart
import 'package:double_v_partners/app/domain/models/user/user.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'homeState.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(false) bool isLoading,
    @Default([]) List<User> users,
    @Default(null) String? error,
    @Default('') String searchQuery,
  }) = _HomeState;

  factory HomeState.initial() => const HomeState();
}