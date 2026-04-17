import 'package:flutter/material.dart';
import '../utils/tile_colors.dart';

class GameTile extends StatelessWidget {
  final int value;

  const GameTile({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      decoration: BoxDecoration(
        color: TileColors.getTileColor(value),
        borderRadius: BorderRadius.circular(8),
        boxShadow: value > 0
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Center(
        child: value > 0
            ? Text(
                '$value',
                style: TextStyle(
                  fontSize: TileColors.getFontSize(value),
                  fontWeight: FontWeight.bold,
                  color: TileColors.getTextColor(value),
                ),
              )
            : null,
      ),
    );
  }
}
