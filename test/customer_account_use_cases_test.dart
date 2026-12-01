import 'package:abujena_dawajen/core/errors/api_error_model.dart';
import 'package:abujena_dawajen/core/networking/api_result.dart';
import 'package:abujena_dawajen/features/customer_account/domain/entities/customer_account_entity.dart';
import 'package:abujena_dawajen/features/customer_account/domain/repo/customer_account_repo.dart';
import 'package:abujena_dawajen/features/customer_account/domain/usecases/customer_account_use_cases.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRepo implements CustomerAccountRepo {
  _FakeRepo(this.result);
  final ApiResult<CustomerAccountEntity> result;
  int calledWith = -1;

  @override
  Future<ApiResult<CustomerAccountEntity>> getStatement(int customerId) async {
    calledWith = customerId;
    return result;
  }
}

void main() {
  const account = CustomerAccountEntity(
    customerId: 7,
    entries: [],
    netBalance: 100,
    totalSales: 100,
    totalPayments: 0,
  );

  test('getStatement delegates to repo and returns result', () async {
    final repo = _FakeRepo(const ApiResult<CustomerAccountEntity>.success(data: account));
    final uc = CustomerAccountUseCases(repo);
    final r = await uc.getStatement(7);
    expect(repo.calledWith, 7);
    expect(r, isA<Success<CustomerAccountEntity>>());
  });

  test('getStatement passes failure through', () async {
    final repo = _FakeRepo(const ApiResult<CustomerAccountEntity>.failure(apiErrorModel: ApiErrorModel(message: 'err')));
    final uc = CustomerAccountUseCases(repo);
    final r = await uc.getStatement(3);
    expect(r, isA<Failure<CustomerAccountEntity>>());
    expect(repo.calledWith, 3);
  });
}
