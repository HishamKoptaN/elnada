import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/errors/api_error_model.dart';
import '../../../../../core/networking/api_result.dart';
import '../../../domain/entities/customer_daily_reports_res_entity.dart';
import '../../../domain/usecases/customers_use_cases.dart';

part 'update_customer_category_bloc.freezed.dart';
part 'update_customer_category_event.dart';
part 'update_customer_category_state.dart';

@singleton
class UpdateCustomerCategoryBloc
    extends Bloc<UpdateCustomerCategoryEvent, UpdateCustomerCategoryState> {
  UpdateCustomerCategoryBloc(this._useCases)
      : super(const UpdateCustomerCategoryState.initial()) {
    on<UpdateCustomerCategoryEvent>((event, emit) async {
      await event.when(
        update: (id, category) async {
          emit(const UpdateCustomerCategoryState.loading());
          final result = await _useCases.updateCategory(
            id: id,
            category: category,
          );
          await result.when(
            success: (customer) async {
              emit(
                UpdateCustomerCategoryState.success(
                  customer: customer ?? const CustomerEntity(),
                ),
              );
            },
            failure: (error) async {
              emit(UpdateCustomerCategoryState.failure(apiErrorModel: error));
            },
          );
        },
      );
    });
  }

  final CustomersUseCases _useCases;
}
