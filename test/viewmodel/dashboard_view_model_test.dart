import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:upsi_accounting/app/model/network/error_model.dart';
import 'package:upsi_accounting/app/model/network/my_response.dart';
import 'package:upsi_accounting/app/model/transaction/transaction_model.dart';
import 'package:upsi_accounting/app/repository/dashboard_repository.dart';
import 'package:upsi_accounting/app/viewmodel/dashboard/dashboard_view_model.dart';

class FakeDashboardRepository extends DashboardRepository {
  FakeDashboardRepository(this.result);

  MyResponse<List<TransactionModel>, dynamic> result;
  int calls = 0;

  @override
  Future<MyResponse<List<TransactionModel>, dynamic>> getTransactions({int limit = 50}) async {
    calls++;
    return result;
  }
}

void main() {
  const income = TransactionModel(id: '1', amount: 1000, type: TransactionType.income);
  const expense = TransactionModel(id: '2', amount: 250.5, type: TransactionType.expense);

  test('loadTransactions success updates state and totals', () async {
    final repo = FakeDashboardRepository(MyResponse.complete([income, expense]));
    final vm = DashboardViewModel(repository: repo);
    var notified = 0;
    vm.addListener(() => notified++);

    await vm.loadTransactions();

    expect(vm.state.isLoading, false);
    expect(vm.state.transactions, hasLength(2));
    expect(vm.state.totalIncome, 1000);
    expect(vm.state.totalExpense, 250.5);
    expect(vm.state.balance, 749.5);
    expect(vm.state.lastUpdated, isNotNull);
    expect(vm.response.status, ResponseStatus.INITIAL); // success is UI-only, no one-shot event
    expect(notified, 2); // loading on, loading off
  });

  test('loadTransactions error publishes response without urgent error', () async {
    final repo = FakeDashboardRepository(MyResponse.error('boom'));
    final vm = DashboardViewModel(repository: repo);

    await vm.loadTransactions();

    expect(vm.state.isLoading, false);
    expect(vm.response.status, ResponseStatus.ERROR);
    expect(vm.urgentError.isUrgent, false);
  });

  test('expired JWT sets urgentError to 401', () async {
    final repo = FakeDashboardRepository(
      MyResponse.error(const PostgrestException(message: 'JWT expired', code: 'PGRST303')),
    );
    final vm = DashboardViewModel(repository: repo);

    await vm.loadTransactions();

    expect(vm.urgentError.code, HttpErrorCode.unauthorized);
    expect(vm.urgentError.isUrgent, true);
  });

  test('auth 403 sets urgentError to 403', () async {
    final repo = FakeDashboardRepository(
      MyResponse.error(const AuthApiException('forbidden', statusCode: '403')),
    );
    final vm = DashboardViewModel(repository: repo);

    await vm.loadTransactions();

    expect(vm.urgentError.code, HttpErrorCode.forbidden);
  });

  test('consumed resets response and urgent error', () async {
    final repo = FakeDashboardRepository(MyResponse.error(AuthSessionMissingException()));
    final vm = DashboardViewModel(repository: repo);
    await vm.loadTransactions();
    expect(vm.urgentError.isUrgent, true);

    vm.consumed();

    expect(vm.response.status, ResponseStatus.INITIAL);
    expect(vm.urgentError.isUrgent, false);
  });

  test('reset clears data from a previous visit', () async {
    final repo = FakeDashboardRepository(MyResponse.complete([income]));
    final vm = DashboardViewModel(repository: repo);
    await vm.loadTransactions();

    vm.reset();

    expect(vm.state.transactions, isEmpty);
    expect(vm.state.lastUpdated, isNull);
  });

  test('TransactionModel.fromJson tolerates odd input', () {
    final t = TransactionModel.fromJson({
      'id': 7,
      'amount': '12.30',
      'type': 'weird',
      'description': null,
      'transaction_date': 'not-a-date',
    });
    expect(t.id, '7');
    expect(t.amount, 12.3);
    expect(t.type, TransactionType.unknown);
    expect(t.description, '');
    expect(t.date, isNull);
  });
}
