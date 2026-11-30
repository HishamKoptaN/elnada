import 'package:injectable/injectable.dart';

import '../../../../core/errors/api_error_handler.dart';
import '../../../../core/networking/api_result.dart';
import '../../domain/entities/customer_account_entity.dart';
import '../../domain/repo/customer_account_repo.dart';
import '../datasources/customer_account_firestore.dart';
import '../mappers/customer_account_mapper.dart';

@Singleton(as: CustomerAccountRepo)
class CustomerAccountRepoImpl implements CustomerAccountRepo {
  CustomerAccountRepoImpl(this._source);

  final CustomerAccountFirestoreDataSource _source;

  @override
  Future<ApiResult<CustomerAccountEntity>> getStatement(int customerId) async {
    try {
      final result = await _source.getStatement(customerId);
      return ApiResult.success(data: result.toEntity());
    } catch (error, stackTrace) {
      return ApiResult.failure(
        apiErrorModel: ApiErrorHandler.handle(
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }
}
