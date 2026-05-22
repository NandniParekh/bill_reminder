class Bill {

  String id;

  String type; // Personal / Business

  String category;

  String subCategory;

  double amount;

  String frequency;

  DateTime dueDate;

  String notes;

  Bill({

    required this.id,

    required this.type,

    required this.category,

    required this.subCategory,

    required this.amount,

    required this.frequency,

    required this.dueDate,

    required this.notes, required bool isAutoPay, required bool isReminder, required bool isRecurring, DateTime? startDate, String? attachment,
  });
}