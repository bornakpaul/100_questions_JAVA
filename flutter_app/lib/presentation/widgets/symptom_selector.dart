import 'package:flutter/material.dart';

class SymptomSelector extends StatelessWidget {
  final List<String> options;
  final List<String> selectedSymptoms;
  final Function(String) onToggle;

  const SymptomSelector({
    Key? key,
    required this.options,
    required this.selectedSymptoms,
    required this.onToggle,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine item width based on screen width
    // Assuming 2 columns with padding
    final screenWidth = MediaQuery.of(context).size.width;
    final padding = 24.0 * 2; // Horizontal padding of screen
    final spacing = 12.0;
    final itemWidth = (screenWidth - padding - spacing) / 2;

    return Wrap(
      spacing: spacing,
      runSpacing: spacing,
      children: options.map((symptom) {
        final isSelected = selectedSymptoms.contains(symptom);
        return GestureDetector(
          onTap: () => onToggle(symptom),
          child: Container(
            width: itemWidth,
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              color: isSelected ? Color(0xFF1E3A2F) : Color(0xFF2C2C2E),
              borderRadius: BorderRadius.circular(16),
              border: isSelected ? Border.all(color: Color(0xFF4CAF50)) : null,
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white10,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getIcon(symptom),
                    color: isSelected ? Color(0xFF4CAF50) : Colors.white54,
                    size: 16,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    symptom,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.white70,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  IconData _getIcon(String symptom) {
     switch (symptom.toLowerCase()) {
      case 'bloating': return Icons.water_drop;
      case 'cramps': return Icons.flash_on;
      case 'skin breakout': return Icons.face;
      case 'headache': return Icons.lightbulb_outline;
      default: return Icons.circle;
    }
  }
}
