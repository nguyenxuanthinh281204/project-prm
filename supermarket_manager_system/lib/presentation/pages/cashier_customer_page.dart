import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:supermarket_manager_system/data/services/customer_api_service.dart';
import 'package:supermarket_manager_system/domain/models/customer_list_item.dart';
import 'package:supermarket_manager_system/utils/app_session.dart';

class CashierCustomerPage extends StatefulWidget {
  const CashierCustomerPage({
    super.key,
    required this.fullName,
  });

  final String fullName;

  @override
  State<CashierCustomerPage> createState() => _CashierCustomerPageState();
}

class _CashierCustomerPageState extends State<CashierCustomerPage> {
  final _customerApiService = CustomerApiService();
  List<CustomerListItem> _customers = const [];
  bool _isLoadingCustomers = true;
  String? _loadCustomersError;
  bool _isSubmitting = false;
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _totalCashEndController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCustomers();
  }

  @override
  void dispose() {
    _totalCashEndController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadCustomers() async {
    if (!mounted) return;
    setState(() {
      _isLoadingCustomers = true;
      _loadCustomersError = null;
    });
    try {
      final customers = await _customerApiService.getCustomers();
      if (!mounted) return;
      setState(() {
        _customers = customers;
        _isLoadingCustomers = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingCustomers = false;
        _loadCustomersError = error.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  String _money(double amount) => '${amount.toStringAsFixed(0)}đ';

  Future<void> _openCloseShiftDialog() async {
    final fullName = widget.fullName.isEmpty ? 'Cashier' : widget.fullName;
    _totalCashEndController.clear();

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          backgroundColor: Colors.transparent,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE8EAED)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                      gradient: LinearGradient(
                        colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Close Shift', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700)),
                              SizedBox(height: 6),
                              Text('Enter total cash at end of shift to close your shift.', style: TextStyle(color: Colors.white, fontSize: 13)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: () => Navigator.of(dialogContext).pop(),
                          child: const Icon(Icons.close, color: Colors.white, size: 20),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text('Employee name', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF374151))),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(color: const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE5E7EB))),
                          child: Text(fullName, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF1A1D21))),
                        ),
                        const SizedBox(height: 20),
                        const Text('Total cash at end of shift', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF374151))),
                        const SizedBox(height: 8),
                        TextField(
                          controller: _totalCashEndController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(hintText: 'Enter total cash after shift', border: OutlineInputBorder()),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(color: Color(0xFFF9FAFB), border: Border(top: BorderSide(color: Color(0xFFE8EAED))), borderRadius: BorderRadius.vertical(bottom: Radius.circular(12))),
                    child: ElevatedButton(
                      onPressed: () {
                        final raw = _totalCashEndController.text.trim().replaceAll(',', '');
                        final amount = double.tryParse(raw);
                        if (amount == null || amount < 0) {
                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter a valid amount.')));
                          return;
                        }
                        Navigator.of(dialogContext).pop();
                        AppSession.instance.clear();
                        context.go('/login');
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0D9488), foregroundColor: Colors.white),
                      child: const Text('Confirm & close shift'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final fullName = widget.fullName.isEmpty ? 'Cashier' : widget.fullName;

    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Row(
        children: [
          Container(
            width: 240,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF667EEA), Color(0xFF764BA2)], begin: Alignment.topLeft, end: Alignment.bottomRight),
            ),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
                  color: const Color.fromRGBO(0, 0, 0, 0.12),
                  child: const Row(
                    children: [
                      CircleAvatar(radius: 18, backgroundColor: Colors.white, child: Text('P', style: TextStyle(color: Color(0xFF667EEA), fontWeight: FontWeight.w700))),
                      SizedBox(width: 10),
                      Text('SMS SYSTEM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                _CashierMenuItem(label: 'Barcode Scanner', active: false, onTap: () => context.go('/cashier/barcode-scanner')),
                const _CashierMenuItem(label: 'Customer', active: true),
                const Spacer(),
                _CashierMenuItem(label: 'Logout', active: false, onTap: _openCloseShiftDialog),
                const SizedBox(height: 10),
              ],
            ),
          ),
          Expanded(
            child: Column(
              children: [
                Container(
                  height: 72,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  decoration: const BoxDecoration(color: Colors.white, border: Border(bottom: BorderSide(color: Color(0xFFE8EAED)))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(color: const Color(0xFF667EEA), borderRadius: BorderRadius.circular(8)),
                        child: const _DigitalClock(),
                      ),
                      const SizedBox(width: 14),
                      Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                        Text(fullName),
                        const Text('Cashier', style: TextStyle(fontSize: 12, color: Color(0xFF6B7280))),
                      ]),
                      const SizedBox(width: 10),
                      CircleAvatar(backgroundColor: const Color(0xFF667EEA), child: Text(fullName[0].toUpperCase(), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('Customer List', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700)),
                            ElevatedButton.icon(
                              onPressed: _openAddCustomerDialog,
                              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A34A), foregroundColor: Colors.white),
                              icon: const Icon(Icons.add),
                              label: const Text('Add Customer'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Expanded(
                          child: _isLoadingCustomers
                              ? const Center(child: CircularProgressIndicator())
                              : _loadCustomersError != null
                                  ? Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text('Cannot load customers: $_loadCustomersError', textAlign: TextAlign.center),
                                          const SizedBox(height: 10),
                                          ElevatedButton(onPressed: _loadCustomers, child: const Text('Retry')),
                                        ],
                                      ),
                                    )
                                  : Container(
                                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE8EAED))),
                                      child: Scrollbar(
                                        controller: _scrollController,
                                        thumbVisibility: true,
                                        child: SingleChildScrollView(
                                          controller: _scrollController,
                                          scrollDirection: Axis.vertical,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: DataTable(
                                              headingRowColor: const WidgetStatePropertyAll(Color(0xFFF7F8FA)),
                                              columns: const [
                                                DataColumn(label: Text('S/N')),
                                                DataColumn(label: Text('CUSTOMER')),
                                                DataColumn(label: Text('PHONE')),
                                                DataColumn(label: Text('POINTS')),
                                                DataColumn(label: Text('PURCHASES')),
                                                DataColumn(label: Text('TOTAL AMOUNT')),
                                                DataColumn(label: Text('ACTIONS')),
                                              ],
                                              rows: _customers.asMap().entries.map((entry) {
                                                final c = entry.value;
                                                return DataRow(cells: [
                                                  DataCell(Text((entry.key + 1).toString())),
                                                  DataCell(Text(c.name)),
                                                  DataCell(InkWell(
                                                    onTap: () => context.go('/cashier/customers/history?phone=${Uri.encodeComponent(c.phone)}'),
                                                    child: Text(c.phone, style: const TextStyle(color: Color(0xFF3B82F6), fontWeight: FontWeight.w600)),
                                                  )),
                                                  DataCell(Text(c.points.toString())),
                                                  DataCell(Text(c.totalPurchases.toString())),
                                                  DataCell(Text(_money(c.totalAmount))),
                                                  DataCell(TextButton(onPressed: () => _openUpdateCustomerDialog(c), child: const Text('Edit'))),
                                                ]);
                                              }).toList(),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _openAddCustomerDialog() async {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final amountController = TextEditingController();
    bool isSubmitting = false;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Customer', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Customer name')),
              const SizedBox(height: 12),
              TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Phone'), keyboardType: TextInputType.phone),
              const SizedBox(height: 12),
              TextField(controller: amountController, decoration: const InputDecoration(labelText: 'Initial Amount'), keyboardType: TextInputType.number),
            ],
          ),
          actions: [
            TextButton(onPressed: isSubmitting ? null : () => Navigator.of(dialogContext).pop(), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: isSubmitting
                  ? null
                  : () async {
                      final name = nameController.text.trim();
                      final phone = phoneController.text.trim();
                      final amountStr = amountController.text.trim().replaceAll(',', '');
                      final amount = double.tryParse(amountStr) ?? 0;
                      if (name.isEmpty || phone.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Name and phone are required.')));
                        return;
                      }
                      setDialogState(() => isSubmitting = true);
                      try {
                        await _customerApiService.createCustomer(name: name, phone: phone, totalAmount: amount);
                        if (!mounted) return;
                        Navigator.of(dialogContext).pop();
                        _loadCustomers();
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Customer added successfully.')));
                      } catch (e) {
                        setDialogState(() => isSubmitting = false);
                        final errorMsg = e.toString().replaceFirst('Exception: ', '');
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
                      }
                    },
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A34A), foregroundColor: Colors.white),
              child: Text(isSubmitting ? 'Submitting...' : 'Submit'),
            ),
          ],
        ),
      ),
    );
    nameController.dispose();
    phoneController.dispose();
    amountController.dispose();
  }

  Future<void> _openUpdateCustomerDialog(CustomerListItem customer) async {
    final index = _customers.indexWhere((c) => c.id == customer.id);
    if (index < 0) return;
    final nameController = TextEditingController(text: customer.name);
    final phoneController = TextEditingController(text: customer.phone);
    final amountController = TextEditingController(text: customer.totalAmount.toStringAsFixed(0));

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) => Dialog(
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      children: [
                        const Expanded(child: Text('Update Customer', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
                        IconButton(onPressed: () => Navigator.of(dialogContext).pop(), icon: const Icon(Icons.close)),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        TextField(controller: nameController, decoration: const InputDecoration(labelText: 'Customer Name')),
                        const SizedBox(height: 14),
                        TextField(controller: phoneController, decoration: const InputDecoration(labelText: 'Phone')),
                        const SizedBox(height: 14),
                        TextField(controller: amountController, decoration: const InputDecoration(labelText: 'Amount')),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: _isSubmitting ? null : () => Navigator.of(dialogContext).pop(), child: const Text('Cancel')),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          onPressed: _isSubmitting
                              ? null
                              : () async {
                                  final name = nameController.text.trim();
                                  final phone = phoneController.text.trim();
                                  final amountStr = amountController.text.replaceAll(',', '').replaceAll('đ', '').trim();
                                  final amount = double.tryParse(amountStr) ?? 0;
                                  
                                  if (name.isEmpty || phone.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Name and phone are required.')));
                                    return;
                                  }

                                  setDialogState(() => _isSubmitting = true);
                                  try {
                                    final updated = await _customerApiService.updateCustomer(customerId: customer.id, name: name, phone: phone, totalAmount: amount);
                                    if (!mounted) return;
                                    setState(() {
                                      _customers = List.from(_customers);
                                      _customers[index] = updated;
                                    });
                                    Navigator.of(dialogContext).pop();
                                    setDialogState(() => _isSubmitting = false);
                                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Customer updated successfully.')));
                                  } catch (e) {
                                    setDialogState(() => _isSubmitting = false);
                                    final errorMsg = e.toString().replaceFirst('Exception: ', '');
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(errorMsg)));
                                  }
                                },
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF16A34A), foregroundColor: Colors.white),
                          child: Text(_isSubmitting ? 'Updating...' : 'Update'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
    nameController.dispose();
    phoneController.dispose();
    amountController.dispose();
  }
}

class _DigitalClock extends StatefulWidget {
  const _DigitalClock();
  @override
  State<_DigitalClock> createState() => _DigitalClockState();
}

class _DigitalClockState extends State<_DigitalClock> {
  late Timer _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String two(int n) => n.toString().padLeft(2, '0');
    return Text('${two(_now.hour)}:${two(_now.minute)}:${two(_now.second)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold));
  }
}

class _CashierMenuItem extends StatelessWidget {
  const _CashierMenuItem({required this.label, required this.active, this.onTap});
  final String label;
  final bool active;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: active ? Colors.white.withOpacity(0.2) : Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(width: double.infinity, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12), child: Text(label, style: TextStyle(color: Colors.white, fontWeight: active ? FontWeight.bold : FontWeight.normal))),
      ),
    );
  }
}
