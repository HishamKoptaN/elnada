part of 'customer_account_bloc.dart';

@freezed
abstract class CustomerAccountEvent with _$CustomerAccountEvent {
  const factory CustomerAccountEvent.getStatement({
    required int customerId,
  }) = _GetStatement;
}
