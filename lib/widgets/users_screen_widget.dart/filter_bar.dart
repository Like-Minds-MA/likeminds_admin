import 'package:flutter/material.dart';
import 'package:likeminds_admin/constant/colors.dart';

class FilterBar extends StatelessWidget {
  final String? selectedDate;
  final String? selectedAccountType;
  final String? selectedAccountStatus;
  final VoidCallback onResetFilter;
  final Function(String?) onDateChanged;
  final Function(String?) onAccountTypeChanged;
  final Function(String?) onAccountStatusChanged;

  const FilterBar({
    super.key,
    this.selectedDate,
    this.selectedAccountType,
    this.selectedAccountStatus,
    required this.onResetFilter,
    required this.onDateChanged,
    required this.onAccountTypeChanged,
    required this.onAccountStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 800;

        final filters = [
          _buildFilterDropdown(
            label: 'Date',
            value: selectedDate,
            items: const ['Today', 'This Week', 'This Month', 'All Time'],
            onChanged: onDateChanged,
          ),
          _buildFilterDropdown(
            label: 'Account Type',
            value: selectedAccountType,
            items: const ['All', 'Premium', 'Free'],
            onChanged: onAccountTypeChanged,
          ),
          _buildFilterDropdown(
            label: 'Account Status',
            value: selectedAccountStatus,
            items: const ['All', 'Completed', 'Processing', 'Rejected'],
            onChanged: onAccountStatusChanged,
          ),
        ];

        return Container(
          width: 818,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(width: 0.1, color: AppColors.likemindBlack),
          ),
          child: isMobile
              ? Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _filterIcon(),
                    const Text(
                      'Filter By',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    ...filters,
                    _resetButton(),
                  ],
                )
              : Row(
                  children: [
                    _filterIcon(),
                    const SizedBox(width: 16),
                    const Text(
                      'Filter By',
                      style: TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(width: 16),
                    ...filters.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(right: 16.0),
                        child: e,
                      ),
                    ),
                    _resetButton(),
                  ],
                ),
        );
      },
    );
  }

  Widget _filterIcon() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(Icons.filter_list, color: Colors.grey.shade700, size: 20),
    );
  }

  Widget _resetButton() {
    return TextButton.icon(
      onPressed: onResetFilter,
      icon: const Icon(Icons.refresh, color: Colors.red, size: 18),
      label: const Text(
        'Reset Filter',
        style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
      ),
    );
  }

  Widget _buildFilterDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            label,
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: Colors.grey.shade600,
            size: 20,
          ),
          items: items
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';

// class FilterBar extends StatelessWidget {
//   final String? selectedDate;
//   final String? selectedAccountType;
//   final String? selectedAccountStatus;
//   final VoidCallback onResetFilter;
//   final Function(String?) onDateChanged;
//   final Function(String?) onAccountTypeChanged;
//   final Function(String?) onAccountStatusChanged;

//   const FilterBar({
//     super.key,
//     this.selectedDate,
//     this.selectedAccountType,
//     this.selectedAccountStatus,
//     required this.onResetFilter,
//     required this.onDateChanged,
//     required this.onAccountTypeChanged,
//     required this.onAccountStatusChanged,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Row(
//         children: [
//           // Filter Icon
//           Container(
//             padding: const EdgeInsets.all(12),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey.shade300),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Icon(
//               Icons.filter_list,
//               color: Colors.grey.shade700,
//               size: 20,
//             ),
//           ),
//           const SizedBox(width: 16),

//           // Filter By Label
//           Text(
//             'Filter By',
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight: FontWeight.w500,
//               color: Colors.grey.shade700,
//             ),
//           ),
//           const SizedBox(width: 16),

//           // Date Filter
//           _buildFilterDropdown(
//             label: 'Date',
//             value: selectedDate,
//             items: const ['Today', 'This Week', 'This Month', 'All Time'],
//             onChanged: onDateChanged,
//           ),
//           const SizedBox(width: 16),

//           // Account Type Filter
//           _buildFilterDropdown(
//             label: 'Account Type',
//             value: selectedAccountType,
//             items: const ['All', 'Premium', 'Free'],
//             onChanged: onAccountTypeChanged,
//           ),
//           const SizedBox(width: 16),

//           // Account Status Filter
//           _buildFilterDropdown(
//             label: 'Account Status',
//             value: selectedAccountStatus,
//             items: const ['All', 'Completed', 'Processing', 'Rejected'],
//             onChanged: onAccountStatusChanged,
//           ),
//           const SizedBox(width: 16),

//           // Reset Filter Button
//           TextButton.icon(
//             onPressed: onResetFilter,
//             icon: const Icon(Icons.refresh, color: Colors.red, size: 18),
//             label: const Text(
//               'Reset Filter',
//               style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFilterDropdown({
//     required String label,
//     required String? value,
//     required List<String> items,
//     required Function(String?) onChanged,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<String>(
//           value: value,
//           hint: Text(
//             label,
//             style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
//           ),
//           icon: Icon(
//             Icons.keyboard_arrow_down,
//             color: Colors.grey.shade600,
//             size: 20,
//           ),
//           items: items.map((String item) {
//             return DropdownMenuItem<String>(
//               value: item,
//               child: Text(item, style: const TextStyle(fontSize: 14)),
//             );
//           }).toList(),
//           onChanged: onChanged,
//         ),
//       ),
//     );
//   }
// }
