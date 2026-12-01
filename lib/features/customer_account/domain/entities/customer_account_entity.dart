import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_account_entity.freezed.dart';

/// قيد واحد في سجل حساب العميل.
@freezed
abstract class AccountEntryEntity with _$AccountEntryEntity {
  const factory AccountEntryEntity({
    required int id,
    required String type,
    required DateTime date,
    required int amount,
    required int balanceAfter,
    String? description,
  }) = _AccountEntryEntity;
}

/// كشف حساب العميل مع الصافي النهائي.
@freezed
abstract class CustomerAccountEntity with _$CustomerAccountEntity {
  const factory CustomerAccountEntity({
    required int customerId,
    required List<AccountEntryEntity> entries,
    required int netBalance,
    required int totalSales,
    required int totalPayments,
  }) = _CustomerAccountEntity;
}
