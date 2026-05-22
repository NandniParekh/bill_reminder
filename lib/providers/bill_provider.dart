import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/bill_model.dart';

final billProvider = StateNotifierProvider<BillNotifier, List<Bill>>((ref) {
  return BillNotifier();
});

class BillNotifier extends StateNotifier<List<Bill>> {
  BillNotifier() : super([]);

  void addBill(Bill bill) {
    state = [...state, bill];
  }

  void deleteBill(String id) {
    state = state.where((b) => b.id != id).toList();
  }

  void updateBill(Bill updatedBill) {
    state = [
      for (final bill in state)
        if (bill.id == updatedBill.id) updatedBill else bill,
    ];
  }
}
