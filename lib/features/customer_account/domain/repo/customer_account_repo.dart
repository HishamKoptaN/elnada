import '../../../../core/networking/api_result.dart';
import '../entities/customer_account_entity.dart';

abstract class CustomerAccountRepo {
  Future<ApiResult<CustomerAccountEntity>> getStatement(int customerId);
}
