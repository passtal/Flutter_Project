import 'package:flutter/material.dart';
import '../models/board.dart';
import 'game_tile.dart';

class GameBoard extends StatelessWidget {
  final Board board;

  const GameBoard({super.key, required this.board});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFBBADA0),
          borderRadius: BorderRadius.circular(12),
        ),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: Board.size,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: Board.size * Board.size,
          itemBuilder: (context, index) {
            int row = index ~/ Board.size;
            int col = index % Board.size;
            return GameTile(value: board.grid[row][col]);
          },
        ),
      ),
    );
  }
}
