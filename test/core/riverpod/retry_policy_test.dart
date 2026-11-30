import 'package:flutter_test/flutter_test.dart';
import 'package:spotshare/core/error/failure.dart';
import 'package:spotshare/core/riverpod/retry_policy.dart';

void main() {
  test('retries network failures with an increasing delay', () {
    expect(
      appRetryPolicy(0, const NetworkFailure()),
      const Duration(milliseconds: 500),
    );
    expect(
      appRetryPolicy(2, const NetworkFailure()),
      const Duration(seconds: 2),
    );
    expect(appRetryPolicy(5, const NetworkFailure()), isNull);
  });

  test('never retries errors that cannot fix themselves', () {
    expect(appRetryPolicy(0, const PermissionFailure()), isNull);
    expect(
      appRetryPolicy(
        0,
        const LocationFailure(LocationFailureReason.permissionDenied),
      ),
      isNull,
    );
    expect(appRetryPolicy(0, StateError('bug')), isNull);
  });
}
