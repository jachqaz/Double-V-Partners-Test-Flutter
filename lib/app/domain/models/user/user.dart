import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../typedefs.dart';
import '../address/address.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
abstract class User with _$User {
  factory User({
    @required String? id,
    @required String? name,
    @required String? lastname,
    @required DateTime? birthDate,
    @required List<Address>? addresses,
  }) = _User;

  factory User.fromJson(Json json) => _$UserFromJson(json);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

extension UserExtensions on User {
  int get addressCount => addresses?.length ?? 0;
}
