import '../../domain/entities/customer_account_entity.dart';
import '../models/customer_account_model.dart';

extension CustomerAccountMapper on CustomerAccountModel {
  CustomerAccountEntity toEntity() {
    return CustomerAccountEntity(
      customerId: customerId,
      entries: entries.map((entry) => entry.toEntity()).toList(),
      netBalance: netBalance,
      totalSales: totalSales,
      totalPayments: totalPayments,
    );
  }
}

extension AccountEntryMapper on AccountEntryModel {
  AccountEntryEntity toEntity() {
    return AccountEntryEntity(
      id: id,
      type: type,
      date: date,
      amount: amount,
      balanceAfter: balanceAfter,
      description: description,
    );
  }
}
