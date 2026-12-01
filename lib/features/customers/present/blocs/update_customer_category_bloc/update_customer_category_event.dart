part of 'update_customer_category_bloc.dart';

@freezed
abstract class UpdateCustomerCategoryEvent
    with _$UpdateCustomerCategoryEvent {
  const factory UpdateCustomerCategoryEvent.update({
    required int id,
    required String category,
  }) = _Update;
}
