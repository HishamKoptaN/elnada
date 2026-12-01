import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_account_model.freezed.dart';

/// قيد حسابي كما يُقرأ من Firestore.
@freezed
abstract class AccountEntryModel with _$AccountEntryModel {
  const factory AccountEntryModel({
    required int id,
    required String type,
    required DateTime date,
    required int amount,
    required int balanceAfter,
    String? description,
  }) = _AccountEntryModel;
}

/// كشف الحساب مع مجاميع المشتريات والمدفوعات.
@freezed
abstract class CustomerAccountModel with _$CustomerAccountModel {
  const factory CustomerAccountModel({
    required int customerId,
    required List<AccountEntryModel> entries,
    required int netBalance,
    required int totalSales,
    required int totalPayments,
  }) = _CustomerAccountModel;
}
