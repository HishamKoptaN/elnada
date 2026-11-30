// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart'
    as _i161;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/customer_account/data/datasources/customer_account_firestore.dart'
    as _i80;
import '../../features/customer_account/data/repo_impl/customer_account_repo_impl.dart'
    as _i46;
import '../../features/customer_account/domain/repo/customer_account_repo.dart'
    as _i250;
import '../../features/customer_account/domain/usecases/customer_account_use_cases.dart'
    as _i536;
import '../../features/customer_account/present/bloc/customer_account_bloc.dart'
    as _i568;
import '../../features/customers/data/datasources/customers_firestore.dart'
    as _i114;
import '../../features/customers/data/repo_impl/customers_repo_impl.dart'
    as _i16;
import '../../features/customers/domain/repo/customers_repo.dart' as _i1055;
import '../../features/customers/domain/usecases/customers_use_cases.dart'
    as _i353;
import '../../features/customers/present/blocs/bloc/customers_bloc.dart'
    as _i273;
import '../../features/customers/present/blocs/create_customer_bloc/create_customer_bloc.dart'
    as _i1047;
import '../../features/customers/present/blocs/update_customer_category_bloc/update_customer_category_bloc.dart'
    as _i678;
import '../../features/daily_collections/data/datasources/daily_collections_firestore.dart'
    as _i604;
import '../../features/daily_collections/data/repo_impl/daily_collections_repo_impl.dart'
    as _i411;
import '../../features/daily_collections/domain/repo/daily_collections_repo.dart'
    as _i114;
import '../../features/daily_collections/domain/usecases/daily_collections_use_cases.dart'
    as _i243;
import '../../features/daily_collections/present/bloc/daily_collections_bloc.dart'
    as _i353;
import '../../features/daily_collections/present/update_collection_bloc/update_daily_collections_bloc.dart'
    as _i795;
import '../../features/daily_orders/data/datasources/daily_orders_firestore.dart'
    as _i42;
import '../../features/daily_orders/data/repo_impl/daily_orders_repo_impl.dart'
    as _i668;
import '../../features/daily_orders/domain/repo/daily_orders_repo.dart'
    as _i550;
import '../../features/daily_orders/domain/usecases/daily_orders_use_cases.dart'
    as _i394;
import '../../features/daily_orders/present/bloc/daily_orders_bloc.dart'
    as _i601;
import '../../features/daily_transactions/data/datasources/daily_transactions_firestore.dart'
    as _i77;
import '../../features/daily_transactions/data/repo_impl/daily_transactions_repo_impl.dart'
    as _i508;
import '../../features/daily_transactions/domain/repo/daily_transactions_repo.dart'
    as _i79;
import '../../features/daily_transactions/domain/usecases/daily_transactions_use_cases.dart'
    as _i274;
import '../../features/daily_transactions/present/bloc/daily_transactions_bloc.dart'
    as _i14;
import '../../features/price_discount/data/datasources/price_discount_firestore.dart'
    as _i972;
import '../../features/price_discount/data/repo_impl/price_discount_repo_impl.dart'
    as _i80;
import '../../features/price_discount/domain/repo/price_discount_repo.dart'
    as _i1013;
import '../../features/price_discount/domain/usecases/price_discount_use_cases.dart'
    as _i894;
import '../../features/price_discount/present/update_collection_bloc/update_price_discount_bloc.dart'
    as _i1068;
import '../../features/products/data/datasources/products_firestore.dart'
    as _i168;
import '../../features/products/data/repo_impl/products_repo_impl.dart'
    as _i249;
import '../../features/products/domain/repo/product_repo.dart' as _i311;
import '../../features/products/domain/usecases/product_use_cases.dart'
    as _i703;
import '../../features/products/present/bloc/products_bloc.dart' as _i275;
import '../../features/return_products/data/datasources/return_products_firestore.dart'
    as _i498;
import '../../features/return_products/data/repo_impl/return_products_repo_impl.dart'
    as _i113;
import '../../features/return_products/domain/repo/return_product_repo.dart'
    as _i524;
import '../../features/return_products/domain/usecases/return_product_use_cases.dart'
    as _i492;
import '../../features/return_products/present/bloc/return_products_bloc.dart'
    as _i600;
import '../../features/transactions_details/data/datasources/transactions_details_firestore.dart'
    as _i481;
import '../../features/transactions_details/data/repo_impl/transactions_details_repo_impl.dart'
    as _i483;
import '../../features/transactions_details/domain/repo/transactions_details_repo.dart'
    as _i525;
import '../../features/transactions_details/domain/usecases/transactions_details_use_cases.dart'
    as _i179;
import '../../features/transactions_details/present/bloc/transactions_details_bloc.dart'
    as _i529;
import '../firestore/firestore_id_allocator.dart' as _i293;
import '../networking/network_info.dart' as _i303;
import 'firestore_module.dart' as _i431;
import 'injection_module.dart' as _i212;

// initializes the registration of main-scope dependencies inside of GetIt
Future<_i174.GetIt> $initGetIt(
  _i174.GetIt getIt, {
  String? environment,
  _i526.EnvironmentFilter? environmentFilter,
}) async {
  final gh = _i526.GetItHelper(getIt, environment, environmentFilter);
  final injectionModule = _$InjectionModule();
  final firestoreModule = _$FirestoreModule();
  await gh.factoryAsync<_i460.SharedPreferencesAsync>(
    () => injectionModule.prefs,
    preResolve: true,
  );
  gh.singleton<_i161.InternetConnection>(
    () => injectionModule.connectionChecker,
  );
  gh.singleton<_i558.FlutterSecureStorage>(() => injectionModule.secureStorage);
  gh.lazySingleton<_i974.FirebaseFirestore>(() => firestoreModule.firestore);
  gh.singleton<_i80.CustomerAccountFirestoreDataSource>(
    () =>
        _i80.CustomerAccountFirestoreDataSource(gh<_i974.FirebaseFirestore>()),
  );
  gh.singleton<_i481.TransactionsDetailsFirestoreDataSource>(
    () => _i481.TransactionsDetailsFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
    ),
  );
  gh.singleton<_i525.TransactionsDetailsRepo>(
    () => _i483.TransactionsDetailsRepoImpl(
      gh<_i481.TransactionsDetailsFirestoreDataSource>(),
    ),
  );
  gh.singleton<_i303.NetworkInfo>(
    () => _i303.NetworkInfoImpl(
      connectionChecker: gh<_i161.InternetConnection>(),
    ),
  );
  gh.singleton<_i250.CustomerAccountRepo>(
    () => _i46.CustomerAccountRepoImpl(
      gh<_i80.CustomerAccountFirestoreDataSource>(),
    ),
  );
  gh.singleton<_i536.CustomerAccountUseCases>(
    () => _i536.CustomerAccountUseCases(gh<_i250.CustomerAccountRepo>()),
  );
  gh.singleton<_i568.CustomerAccountBloc>(
    () => _i568.CustomerAccountBloc(gh<_i536.CustomerAccountUseCases>()),
  );
  gh.lazySingleton<_i293.FirestoreIdAllocator>(
    () => _i293.FirestoreIdAllocator(gh<_i974.FirebaseFirestore>()),
  );
  gh.singleton<_i179.TransactionsDetailsUseCases>(
    () =>
        _i179.TransactionsDetailsUseCases(gh<_i525.TransactionsDetailsRepo>()),
  );
  gh.singleton<_i114.CustomersFirestoreDataSource>(
    () => _i114.CustomersFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
      gh<_i293.FirestoreIdAllocator>(),
    ),
  );
  gh.singleton<_i604.DailyCollectionsFirestoreDataSource>(
    () => _i604.DailyCollectionsFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
      gh<_i293.FirestoreIdAllocator>(),
    ),
  );
  gh.singleton<_i42.DailyOrdersFirestoreDataSource>(
    () => _i42.DailyOrdersFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
      gh<_i293.FirestoreIdAllocator>(),
    ),
  );
  gh.singleton<_i77.DailyTransactionsFirestoreDataSource>(
    () => _i77.DailyTransactionsFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
      gh<_i293.FirestoreIdAllocator>(),
    ),
  );
  gh.singleton<_i972.PriceDiscountFirestoreDataSource>(
    () => _i972.PriceDiscountFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
      gh<_i293.FirestoreIdAllocator>(),
    ),
  );
  gh.singleton<_i168.ProductsFirestoreDataSource>(
    () => _i168.ProductsFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
      gh<_i293.FirestoreIdAllocator>(),
    ),
  );
  gh.singleton<_i498.ReturnProductsFirestoreDataSource>(
    () => _i498.ReturnProductsFirestoreDataSource(
      gh<_i974.FirebaseFirestore>(),
      gh<_i293.FirestoreIdAllocator>(),
    ),
  );
  gh.singleton<_i114.DailyCollectionsRepo>(
    () => _i411.DailyCollectionsRepoImpl(
      gh<_i604.DailyCollectionsFirestoreDataSource>(),
    ),
  );
  gh.singleton<_i79.DailyTransactionsRepo>(
    () => _i508.DailyTransactionsRepoImpl(
      gh<_i77.DailyTransactionsFirestoreDataSource>(),
    ),
  );
  gh.singleton<_i311.ProductsRepo>(
    () => _i249.ProductsRepoImpl(gh<_i168.ProductsFirestoreDataSource>()),
  );
  gh.singleton<_i243.DailyCollectionsUseCases>(
    () => _i243.DailyCollectionsUseCases(gh<_i114.DailyCollectionsRepo>()),
  );
  gh.singleton<_i274.DailyTransactionsUseCases>(
    () => _i274.DailyTransactionsUseCases(gh<_i79.DailyTransactionsRepo>()),
  );
  gh.singleton<_i1055.CustomersRepo>(
    () => _i16.CustomersRepoImpl(gh<_i114.CustomersFirestoreDataSource>()),
  );
  gh.singleton<_i550.DailyOrdersRepo>(
    () => _i668.DailyOrdersRepoImpl(gh<_i42.DailyOrdersFirestoreDataSource>()),
  );
  gh.singleton<_i703.ProductsUseCases>(
    () => _i703.ProductsUseCases(gh<_i311.ProductsRepo>()),
  );
  gh.singleton<_i524.ReturnProductsRepo>(
    () => _i113.ReturnProductsRepoImpl(
      gh<_i498.ReturnProductsFirestoreDataSource>(),
    ),
  );
  gh.singleton<_i492.ReturnProductsUseCases>(
    () => _i492.ReturnProductsUseCases(gh<_i524.ReturnProductsRepo>()),
  );
  gh.singleton<_i1013.PriceDiscountRepo>(
    () => _i80.PriceDiscountRepoImpl(
      gh<_i972.PriceDiscountFirestoreDataSource>(),
    ),
  );
  gh.singleton<_i894.PriceDiscountUseCases>(
    () => _i894.PriceDiscountUseCases(gh<_i1013.PriceDiscountRepo>()),
  );
  gh.singleton<_i353.CustomersUseCases>(
    () => _i353.CustomersUseCases(gh<_i1055.CustomersRepo>()),
  );
  gh.singleton<_i394.DailyOrdersUseCases>(
    () => _i394.DailyOrdersUseCases(gh<_i550.DailyOrdersRepo>()),
  );
  gh.singleton<_i273.CustomersBloc>(
    () => _i273.CustomersBloc(gh<_i353.CustomersUseCases>()),
  );
  gh.singleton<_i14.DailyTransactionsBloc>(
    () => _i14.DailyTransactionsBloc(
      gh<_i274.DailyTransactionsUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i353.DailyCollectionsBloc>(
    () => _i353.DailyCollectionsBloc(
      gh<_i243.DailyCollectionsUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i795.UpdateDailyCollectionsBloc>(
    () => _i795.UpdateDailyCollectionsBloc(
      gh<_i243.DailyCollectionsUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i678.UpdateCustomerCategoryBloc>(
    () => _i678.UpdateCustomerCategoryBloc(gh<_i353.CustomersUseCases>()),
  );
  gh.singleton<_i1068.PriceDiscountBloc>(
    () => _i1068.PriceDiscountBloc(
      gh<_i894.PriceDiscountUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i529.TransactionsDetailsBloc>(
    () => _i529.TransactionsDetailsBloc(
      gh<_i179.TransactionsDetailsUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i601.DailyOrdersBloc>(
    () => _i601.DailyOrdersBloc(
      gh<_i394.DailyOrdersUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i600.ReturnProductsBloc>(
    () => _i600.ReturnProductsBloc(
      gh<_i492.ReturnProductsUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i275.ProductsBloc>(
    () => _i275.ProductsBloc(
      gh<_i703.ProductsUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  gh.singleton<_i1047.CreateCustomerBloc>(
    () => _i1047.CreateCustomerBloc(
      gh<_i353.CustomersUseCases>(),
      gh<_i273.CustomersBloc>(),
    ),
  );
  return getIt;
}

class _$InjectionModule extends _i212.InjectionModule {}

class _$FirestoreModule extends _i431.FirestoreModule {}
