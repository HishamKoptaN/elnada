import 'package:injectable/injectable.dart';

import '../../../../core/networking/api_result.dart';
import '../entities/customer_account_entity.dart';
import '../repo/customer_account_repo.dart';

@singleton
class CustomerAccountUseCases {
  CustomerAccountUseCases(this._repo);

  final CustomerAccountRepo _repo;

  Future<ApiResult<CustomerAccountEntity>> getStatement(int customerId) =>
      _repo.getStatement(customerId);
}
