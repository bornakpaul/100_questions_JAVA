import 'package:flutter/material.dart';

class FeelingSelector extends StatelessWidget {
  final List<String> options;
  final String? selectedFeeling;
  final Function(String) onSelected;

  const FeelingSelector({
    Key? key,
    required this.options,
    required this.selectedFeeling,
    required this.onSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: options.map((feeling) {
          final isSelected = feeling == selectedFeeling;
          return Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () => onSelected(feeling),
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: isSelected ? Color(0xFF4CAF50) : Color(0xFF2C2C2E),
                      shape: BoxShape.circle,
                      border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
                    ),
                    child: Center(
                      child: Text(
                        _getEmoji(feeling),
                        style: TextStyle(fontSize: 24),
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    feeling,
                    style: TextStyle(
                      color: isSelected ? Color(0xFF4CAF50) : Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _getEmoji(String feeling) {
    switch (feeling.toLowerCase()) {
      case 'happy': return '😊';
      case 'tired': return '😴';
      case 'calm': return '😌';
      case 'stressed': return '🤯';
      case 'irritated': return '😠';
      default: return '😐';
    }
  }
}
