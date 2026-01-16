import 'package:flutter/material.dart';

/// Search filters widget
class SearchFilters extends StatelessWidget {
  final int selectedSort;
  final ValueChanged<int> onSortChanged;

  const SearchFilters({
    super.key,
    required this.selectedSort,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          const Text(
            'Sort by:',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Row(
              children: [
                ChoiceChip(
                  label: const Text('Rating'),
                  selected: selectedSort == 0,
                  onSelected: (selected) {
                    if (selected) onSortChanged(0);
                  },
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('Distance'),
                  selected: selectedSort == 1,
                  onSelected: (selected) {
                    if (selected) onSortChanged(1);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
