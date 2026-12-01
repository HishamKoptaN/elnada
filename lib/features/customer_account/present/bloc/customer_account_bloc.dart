import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/errors/api_error_model.dart';
import '../../../../core/networking/api_result.dart';
import '../../domain/entities/customer_account_entity.dart';
import '../../domain/usecases/customer_account_use_cases.dart';

part 'customer_account_bloc.freezed.dart';
part 'customer_account_event.dart';
part 'customer_account_state.dart';

@singleton
class CustomerAccountBloc
    extends Bloc<CustomerAccountEvent, CustomerAccountState> {
  CustomerAccountBloc(this._useCases)
      : super(const CustomerAccountState.initial()) {
    on<CustomerAccountEvent>((event, emit) async {
      await event.when(
        getStatement: (customerId) async {
          emit(const CustomerAccountState.loading());
          final result = await _useCases.getStatement(customerId);
          await result.when(
            success: (account) async {
              emit(
                CustomerAccountState.loaded(
                  account: account ??
                      const CustomerAccountEntity(
                        customerId: 0,
                        entries: [],
                        netBalance: 0,
                        totalSales: 0,
                        totalPayments: 0,
                      ),
                ),
              );
            },
            failure: (error) async {
              emit(CustomerAccountState.failure(apiErrorModel: error));
            },
          );
        },
      );
    });
  }

  final CustomerAccountUseCases _useCases;
}
