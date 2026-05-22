import 'package:bill_reminder/models/bill_model.dart';
import 'package:flutter/material.dart';

import '../../models/category_model.dart';
import '../../services/category_service.dart';

class AddEditBillScreen extends StatefulWidget {
  const AddEditBillScreen({super.key});

  @override
  State<AddEditBillScreen> createState() => _AddEditBillScreenState();
}

class _AddEditBillScreenState extends State<AddEditBillScreen> {
  /// COLORS
  static const Color primaryColor = Color(0xFFAD9369);
  static const Color bgColor = Color(0xFFF5F0D3);

  /// CONTROLLERS
  final TextEditingController amountController = TextEditingController();

  final TextEditingController noteController = TextEditingController();

  /// CATEGORY DATA
  List<CategoryModel> categories = [];

  CategoryModel? selectedCategory;
  SubCategory? selectedSubCategory;

  /// FREQUENCY
  String selectedFrequency = "Monthly";

  /// TYPE
  String selectedType = "Personal";

  /// DATES
  DateTime? selectedDate;
  DateTime? startDate;

  /// OPTIONS
  bool isAutoPay = false;
  bool isReminder = false;
  bool isRecurring = false;

  /// ATTACHMENT
  String? attachmentPath;

  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  Future<void> loadCategories() async {
    categories = await CategoryService.loadCategories();
    setState(() {});
  }

  /// PICK DUE DATE
  void pickDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  /// PICK START DATE
  void pickStartDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        startDate = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,

        title: Text(
          "Add Bill",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 22,
            letterSpacing: 0.4,
          ),
        ),
      ),

      body: categories.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              padding: const EdgeInsets.all(18),

              child: Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(28),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    /// SECTION TITLE
                    _sectionTitle("Bill Information"),

                    const SizedBox(height: 22),

                    /// TYPE
                    _dropdownField(
                      label: "Type",
                      value: selectedType,
                      items: ["Personal", "Business"],
                      onChanged: (val) {
                        setState(() {
                          selectedType = val!;
                        });
                      },
                    ),

                    const SizedBox(height: 20),

                    /// CATEGORY
                    _categoryDropdown(),

                    const SizedBox(height: 20),

                    /// SUBCATEGORY
                    if (selectedCategory != null) _subCategoryDropdown(),

                    const SizedBox(height: 20),

                    /// AMOUNT
                    _inputField(
                      label: "Amount",
                      hint: "₹ Enter amount",
                      controller: amountController,
                      isNumber: true,
                    ),

                    const SizedBox(height: 20),

                    /// FREQUENCY
                    if (selectedSubCategory != null &&
                        selectedSubCategory!.frequencyType != "ONE_TIME")
                      _dropdownField(
                        label: "Frequency",
                        value: selectedFrequency,
                        items: ["Weekly", "Monthly", "Quarterly", "Yearly"],
                        onChanged: (val) {
                          setState(() {
                            selectedFrequency = val!;
                          });
                        },
                      ),

                    const SizedBox(height: 28),

                    /// SECTION TITLE
                    _sectionTitle("Schedule"),

                    const SizedBox(height: 18),

                    /// START DATE
                    _datePicker("Start Date", startDate, pickStartDate),

                    const SizedBox(height: 18),

                    /// DUE DATE
                    _datePicker("Due Date", selectedDate, pickDate),

                    const SizedBox(height: 28),

                    /// SECTION TITLE
                    _sectionTitle("Options"),

                    const SizedBox(height: 18),

                    /// OPTIONS
                    _optionsSection(),

                    const SizedBox(height: 28),

                    /// SECTION TITLE
                    _sectionTitle("Attachment"),

                    const SizedBox(height: 18),

                    /// ATTACHMENT
                    _attachmentSection(),

                    const SizedBox(height: 28),

                    /// NOTES
                    _inputField(
                      label: "Notes",
                      hint: "Optional notes...",
                      controller: noteController,
                    ),

                    const SizedBox(height: 36),

                    /// SAVE BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 58,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryColor,

                          elevation: 0,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),

                        onPressed: _saveBill,

                        child: Text(
                          "Save Bill",

                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  /// SAVE BILL
  void _saveBill() {
    if (selectedCategory == null ||
        selectedSubCategory == null ||
        selectedDate == null ||
        amountController.text.isEmpty) {
      return;
    }

    final bill = Bill(
      id: DateTime.now().millisecondsSinceEpoch.toString(),

      type: selectedType,
      category: selectedCategory!.name,
      subCategory: selectedSubCategory!.name,

      amount: double.parse(amountController.text),

      frequency: selectedFrequency,

      dueDate: selectedDate!,

      notes: noteController.text,

      isAutoPay: isAutoPay,
      isReminder: isReminder,
      isRecurring: isRecurring,
      startDate: startDate,
      attachment: attachmentPath,
    );

    print(bill.category);

    Navigator.pop(context);
  }

  /// SECTION TITLE
  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: Colors.black87,
      ),
    );
  }

  /// CATEGORY DROPDOWN
  Widget _categoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          "Category",

          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 8),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18),

          decoration: BoxDecoration(
            color: const Color(0xFFFDFDFD),

            borderRadius: BorderRadius.circular(18),

            border: Border.all(color: Colors.grey.shade200),
          ),

          child: DropdownButton<CategoryModel>(
            value: selectedCategory,
            isExpanded: true,
            underline: const SizedBox(),

            borderRadius: BorderRadius.circular(18),

            hint: Text("Select Category"),

            items: categories.map((category) {
              return DropdownMenuItem(
                value: category,
                child: Text(category.name),
              );
            }).toList(),

            onChanged: (value) {
              setState(() {
                selectedCategory = value;
                selectedSubCategory = null;
              });
            },
          ),
        ),
      ],
    );
  }

  /// SUBCATEGORY
  Widget _subCategoryDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          "Bill Type",

          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 8),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18),

          decoration: BoxDecoration(
            color: const Color(0xFFFDFDFD),

            borderRadius: BorderRadius.circular(18),

            border: Border.all(color: Colors.grey.shade200),
          ),

          child: DropdownButton<SubCategory>(
            value: selectedSubCategory,
            isExpanded: true,
            underline: const SizedBox(),

            borderRadius: BorderRadius.circular(18),

            hint: Text("Select Bill Type"),

            items: selectedCategory!.subcategories.map((sub) {
              return DropdownMenuItem(value: sub, child: Text(sub.name));
            }).toList(),

            onChanged: (value) {
              setState(() {
                selectedSubCategory = value;
              });
            },
          ),
        ),
      ],
    );
  }

  /// INPUT FIELD
  Widget _inputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    bool isNumber = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,

          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 8),

        TextField(
          controller: controller,

          keyboardType: isNumber ? TextInputType.number : TextInputType.text,

          decoration: InputDecoration(
            hintText: hint,

            filled: true,
            fillColor: const Color(0xFFFDFDFD),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 18,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),

              borderSide: BorderSide(color: Colors.grey.shade200),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),

              borderSide: const BorderSide(color: primaryColor, width: 1.4),
            ),
          ),
        ),
      ],
    );
  }

  /// DROPDOWN FIELD
  Widget _dropdownField({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,

          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 8),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18),

          decoration: BoxDecoration(
            color: const Color(0xFFFDFDFD),

            borderRadius: BorderRadius.circular(18),

            border: Border.all(color: Colors.grey.shade200),
          ),

          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            underline: const SizedBox(),

            borderRadius: BorderRadius.circular(18),

            items: items
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(
                      e,
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                )
                .toList(),

            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  /// DATE PICKER
  Widget _datePicker(String label, DateTime? date, Function onTap) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,

          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 8),

        GestureDetector(
          onTap: () => onTap(),

          child: Container(
            width: double.infinity,

            padding: const EdgeInsets.all(18),

            decoration: BoxDecoration(
              color: const Color(0xFFFDFDFD),

              borderRadius: BorderRadius.circular(18),

              border: Border.all(color: Colors.grey.shade200),
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [
                Text(
                  date == null
                      ? "Select $label"
                      : "${date.day}/${date.month}/${date.year}",

                  style: TextStyle(
                    color: date == null ? Colors.grey : Colors.black87,

                    fontWeight: FontWeight.w500,
                  ),
                ),

                const Icon(Icons.calendar_month_rounded, color: primaryColor),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// OPTIONS
  Widget _optionsSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),

      decoration: BoxDecoration(
        color: const Color(0xFFFCFCFC),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: Colors.grey.shade200),
      ),

      child: Column(
        children: [
          CheckboxListTile(
            value: isAutoPay,

            onChanged: (val) {
              setState(() {
                isAutoPay = val!;
              });
            },

            activeColor: primaryColor,

            title: Text("Auto-pay enabled"),

            controlAffinity: ListTileControlAffinity.leading,
          ),

          CheckboxListTile(
            value: isReminder,

            onChanged: (val) {
              setState(() {
                isReminder = val!;
              });
            },

            activeColor: primaryColor,

            title: Text("Remind me"),

            controlAffinity: ListTileControlAffinity.leading,
          ),

          CheckboxListTile(
            value: isRecurring,

            onChanged: (val) {
              setState(() {
                isRecurring = val!;
              });
            },

            activeColor: primaryColor,

            title: Text("Recurring bill"),

            controlAffinity: ListTileControlAffinity.leading,
          ),
        ],
      ),
    );
  }

  /// ATTACHMENT
  Widget _attachmentSection() {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFFFDFDFD),

        borderRadius: BorderRadius.circular(20),

        border: Border.all(color: Colors.grey.shade200),
      ),

      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.12),

              borderRadius: BorderRadius.circular(12),
            ),

            child: const Icon(Icons.attach_file_rounded, color: primaryColor),
          ),

          const SizedBox(width: 14),

          const Expanded(
            child: Text(
              "Attach bill / receipt",

              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),

          const Icon(
            Icons.arrow_forward_ios_rounded,
            size: 16,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
