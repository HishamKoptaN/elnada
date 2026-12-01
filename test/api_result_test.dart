import 'package:abujena_dawajen/core/errors/api_error_model.dart';
import 'package:abujena_dawajen/core/networking/api_result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('success holds data', () {
    const r = ApiResult<int>.success(data: 7);
    expect(r, isA<Success<int>>());
    r.maybeWhen(success: (d) => expect(d, 7), orElse: () {});
  });

  test('failure holds api error', () {
    const err = ApiErrorModel(message: 'oops');
    const r = ApiResult<int>.failure(apiErrorModel: err);
    expect(r, isA<Failure<int>>());
  });

  test('success can hold null data', () {
    const r = ApiResult<int>.success(data: null);
    expect(r, isA<Success<int>>());
  });
}
