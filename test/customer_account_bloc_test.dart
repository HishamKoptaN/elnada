import 'package:abujena_dawajen/core/errors/api_error_model.dart';
import 'package:abujena_dawajen/core/networking/api_result.dart';
import 'package:abujena_dawajen/features/customer_account/domain/entities/customer_account_entity.dart';
import 'package:abujena_dawajen/features/customer_account/domain/repo/customer_account_repo.dart';
import 'package:abujena_dawajen/features/customer_account/domain/usecases/customer_account_use_cases.dart';
import 'package:abujena_dawajen/features/customer_account/present/bloc/customer_account_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRepo implements CustomerAccountRepo {
  _FakeRepo(this.result);
  final ApiResult<CustomerAccountEntity> result;
  @override
  Future<ApiResult<CustomerAccountEntity>> getStatement(int customerId) async => result;
}

Future<List<CustomerAccountState>> _collect(CustomerAccountBloc bloc, {required int customerId}) async {
  final states = <CustomerAccountState>[];
  final sub = bloc.stream.listen(states.add);
  bloc.add(CustomerAccountEvent.getStatement(customerId: customerId));
  await Future<void>.delayed(const Duration(milliseconds: 50));
  await sub.cancel();
  await bloc.close();
  return states;
}

bool _isLoading(CustomerAccountState s) =>
    s.maybeWhen(loading: () => true, orElse: () => false);
bool _isLoaded(CustomerAccountState s) =>
    s.maybeWhen(loaded: (a) => true, orElse: () => false);
bool _isFailure(CustomerAccountState s) =>
    s.maybeWhen(failure: (e) => true, orElse: () => false);

void main() {
  test('emits loading then loaded on success', () async {
    const account = CustomerAccountEntity(
      customerId: 7, entries: [], netBalance: 50, totalSales: 50, totalPayments: 0,
    );
    final bloc = CustomerAccountBloc(
      CustomerAccountUseCases(_FakeRepo(const ApiResult.success(data: account))),
    );
    final states = await _collect(bloc, customerId: 7);
    expect(states.any(_isLoading), isTrue);
    expect(states.where(_isLoaded).length, 1);
    final loadedAccount = states.firstWhere(_isLoaded).maybeWhen(
      loaded: (a) => a, orElse: () => null,
    );
    expect(loadedAccount?.customerId, 7);
    expect(loadedAccount?.netBalance, 50);
  });

  test('emits failure on error', () async {
    final bloc = CustomerAccountBloc(
      CustomerAccountUseCases(_FakeRepo(const ApiResult.failure(apiErrorModel: ApiErrorModel(message: 'err')))),
    );
    final states = await _collect(bloc, customerId: 1);
    expect(states.any(_isLoading), isTrue);
    expect(states.where(_isFailure).length, 1);
  });
}
