import 'package:flutter/material.dart';

// --- Data Models ---

class SpecItem {
  final String label;
  final String value;
  final IconData? icon;

  const SpecItem({required this.label, required this.value, this.icon});
}

class AccordionSection {
  final String title;
  final IconData icon;
  final List<String> items;

  const AccordionSection({
    required this.title,
    required this.icon,
    required this.items,
  });
}
