import 'package:abujena_dawajen/features/customers/data/models/create_customer_req_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../../../core/networking/api_result.dart';
import '../../../../../core/errors/api_error_handler.dart';
import '../../domain/entities/create_customer_req_entity.dart';
import '../../domain/entities/customer_daily_report_details_res_entity.dart';
import '../../domain/entities/customer_daily_reports_res_entity.dart';
import '../../domain/entities/customer_statement_res_entity.dart';
import '../../domain/repo/customers_repo.dart';
import '../datasources/customers_firestore.dart';
import '../mappers/customer_daily_report_details_res_mapper.dart';
import '../mappers/customer_daily_reports_res_mapper.dart';
import 'package:intl/intl.dart';

import '../mappers/customer_statement_res_mapper.dart';

@Singleton(as: CustomersRepo)
class CustomersRepoImpl implements CustomersRepo {
  CustomersRepoImpl(this.customersDataSource);
  final CustomersFirestoreDataSource customersDataSource;

  @override
  Future<ApiResult<CustomersResEntity>> getCustomers({
    required DateTime selectedDate,
    String? query,
  }) async {
    try {
      final res = await customersDataSource.getCustomers(
        date: DateFormat('yyyy-MM-dd').format(selectedDate),
        query: query,
      );
      return ApiResult.success(data: res.toEntity());
    } catch (error, stackTrace) {
      return ApiResult.failure(
        apiErrorModel: ApiErrorHandler.handle(
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<ApiResult<CustomerDailyReportDetailsResEntity>>
  getCustomerDailyReport({required int id}) async {
    try {
      final res = await customersDataSource.getCustomerDailyReport(id: id);
      return ApiResult.success(data: res.toEntity());
    } catch (error, stackTrace) {
      return ApiResult.failure(
        apiErrorModel: ApiErrorHandler.handle(
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<ApiResult<CustomerStatementReportResEntity>>
  getCustomerDailyReportStatement({required int id, int? days}) async {
    try {
      final res = await customersDataSource.getCustomerDailyReportStatement(
        id: id,
        days: days,
      );
      return ApiResult.success(data: res.toEntity());
    } catch (error, stackTrace) {
      return ApiResult.failure(
        apiErrorModel: ApiErrorHandler.handle(
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<ApiResult<CustomerDailyReportEntity>> create({
    required CreateCustomerReqEntity createCustomerReq,
  }) async {
    try {
      final res = await customersDataSource.create(
        createCustomer: CreateCustomerModel.fromEntity(
          entity: createCustomerReq,
        ),
      );
      return ApiResult.success(data: res.toEntity());
    } catch (error, stackTrace) {
      return ApiResult.failure(
        apiErrorModel: ApiErrorHandler.handle(
          error: error,
          stackTrace: stackTrace,
        ),
      );
    }
  }

  @override
  Future<ApiResult<CustomerEntity>> updateCategory({
    required int id,
    required String category,
  }) async {
    try {
      final customer = await customersDataSource.updateCategory(
        id: id,
        category: category,
      );
      return ApiResult.success(data: customer.toEntity());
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
