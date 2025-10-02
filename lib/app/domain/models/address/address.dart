import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../typedefs.dart';

part 'address.freezed.dart';
part 'address.g.dart';

@freezed
abstract class Address with _$Address {
  factory Address({
    @required String? id,
    @required String? country,
    @required String? state,
    @required String? city,
  }) = _Address;

  factory Address.fromJson(Json json) => _$AddressFromJson(json);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
