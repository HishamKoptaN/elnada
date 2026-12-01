part of 'update_customer_category_bloc.dart';

@freezed
abstract class UpdateCustomerCategoryState
    with _$UpdateCustomerCategoryState {
  const factory UpdateCustomerCategoryState.initial() = _Initial;
  const factory UpdateCustomerCategoryState.loading() = _Loading;
  const factory UpdateCustomerCategoryState.success({
    required CustomerEntity customer,
  }) = _Success;
  const factory UpdateCustomerCategoryState.failure({
    required ApiErrorModel apiErrorModel,
  }) = _Failure;
}
