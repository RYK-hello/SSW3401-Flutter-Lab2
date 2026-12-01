
import 'package:flutter/material.dart';

class AppTicketTabs extends StatelessWidget {
  final String firstTab;
  final String secondTab;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const AppTicketTabs({
    super.key,
    required this.firstTab,
    required this.secondTab,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE2E5EF),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          buildTab(firstTab, 0),
          buildTab(secondTab, 1),
        ],
      ),
    );
  }

  Widget buildTab(String title, int index) {
    return Expanded(
      child: GestureDetector(
        onTap: () => onChanged(index),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selectedIndex == index
                ? Colors.white
                : Colors.transparent,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
