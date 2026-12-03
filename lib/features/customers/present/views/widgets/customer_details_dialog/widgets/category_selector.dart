import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/di/dependency_injection.dart';
import '../../../../../domain/entities/customer_category.dart';
import '../../../../../domain/entities/customer_daily_reports_res_entity.dart';
import '../../../../blocs/bloc/customers_bloc.dart';
import '../../../../blocs/update_customer_category_bloc/update_customer_category_bloc.dart';

/// يسمح بتحويل عميل موجود بين تصنيفَي الجملة والقطاعي.
class CategorySelector extends StatelessWidget {
  const CategorySelector({super.key, required this.customer});

  final CustomerEntity customer;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateCustomerCategoryBloc,
        UpdateCustomerCategoryState>(
      listener: (context, state) {
        state.maybeMap(
          success: (updated) {
            getIt<CustomersBloc>().add(
              CustomersEvent.categoryChanged(
                customerId: updated.customer.id ?? 0,
                category: CustomerCategory.normalize(
                  updated.customer.category,
                ),
              ),
            );
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم تحديث التصنيف')),
            );
          },
          failure: (failure) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(failure.apiErrorModel.message ?? 'تعذّر التحديث'),
            ),
          ),
          orElse: () => null,
        );
      },
      builder: (context, state) {
        return DropdownButton<String>(
          value: CustomerCategory.normalize(customer.category),
          items: [
            for (final category in CustomerCategory.values)
              DropdownMenuItem<String>(
                value: category,
                child: Text(
                  CustomerCategory.label(category),
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
          ],
          onChanged: (value) {
            if (value == null) return;
            getIt<UpdateCustomerCategoryBloc>().add(
              UpdateCustomerCategoryEvent.update(
                id: customer.id ?? 0,
                category: value,
              ),
            );
          },
        );
      },
    );
  }
}
