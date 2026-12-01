part of 'customer_account_bloc.dart';

@freezed
abstract class CustomerAccountState with _$CustomerAccountState {
  const factory CustomerAccountState.initial() = _Initial;
  const factory CustomerAccountState.loading() = _Loading;
  const factory CustomerAccountState.loaded({
    required CustomerAccountEntity account,
  }) = _Loaded;
  const factory CustomerAccountState.failure({
    required ApiErrorModel apiErrorModel,
  }) = _Failure;
}
