import 'dart:math';

enum Direction { up, down, left, right }

class Board {
  static const int size = 4;
  List<List<int>> grid;
  int score;
  bool _moved = false;
  final Random _random = Random();

  Board() : grid = List.generate(size, (_) => List.filled(size, 0)), score = 0 {
    _addRandomTile();
    _addRandomTile();
  }

  Board.from(Board other)
    : grid = List.generate(size, (r) => List.from(other.grid[r])),
      score = other.score;

  bool get isGameOver {
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        if (grid[r][c] == 0) return false;
        if (c < size - 1 && grid[r][c] == grid[r][c + 1]) return false;
        if (r < size - 1 && grid[r][c] == grid[r + 1][c]) return false;
      }
    }
    return true;
  }

  bool get hasWon {
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        if (grid[r][c] == 2048) return true;
      }
    }
    return false;
  }

  bool move(Direction direction) {
    _moved = false;
    switch (direction) {
      case Direction.left:
        _moveLeft();
        break;
      case Direction.right:
        _moveRight();
        break;
      case Direction.up:
        _moveUp();
        break;
      case Direction.down:
        _moveDown();
        break;
    }
    if (_moved) {
      _addRandomTile();
    }
    return _moved;
  }

  void _moveLeft() {
    for (int r = 0; r < size; r++) {
      List<int> row = _compress(grid[r]);
      row = _merge(row);
      row = _compress(row);
      if (!_listEquals(grid[r], row)) _moved = true;
      grid[r] = row;
    }
  }

  void _moveRight() {
    for (int r = 0; r < size; r++) {
      List<int> row = grid[r].reversed.toList();
      row = _compress(row);
      row = _merge(row);
      row = _compress(row);
      row = row.reversed.toList();
      if (!_listEquals(grid[r], row)) _moved = true;
      grid[r] = row;
    }
  }

  void _moveUp() {
    for (int c = 0; c < size; c++) {
      List<int> col = List.generate(size, (r) => grid[r][c]);
      List<int> newCol = _compress(col);
      newCol = _merge(newCol);
      newCol = _compress(newCol);
      if (!_listEquals(col, newCol)) _moved = true;
      for (int r = 0; r < size; r++) {
        grid[r][c] = newCol[r];
      }
    }
  }

  void _moveDown() {
    for (int c = 0; c < size; c++) {
      List<int> col = List.generate(size, (r) => grid[r][c]).reversed.toList();
      col = _compress(col);
      col = _merge(col);
      col = _compress(col);
      col = col.reversed.toList();
      if (!_listEquals(List.generate(size, (r) => grid[r][c]), col)) {
        _moved = true;
      }
      for (int r = 0; r < size; r++) {
        grid[r][c] = col[r];
      }
    }
  }

  List<int> _compress(List<int> row) {
    List<int> newRow = row.where((v) => v != 0).toList();
    while (newRow.length < size) {
      newRow.add(0);
    }
    return newRow;
  }

  List<int> _merge(List<int> row) {
    for (int i = 0; i < size - 1; i++) {
      if (row[i] != 0 && row[i] == row[i + 1]) {
        row[i] *= 2;
        score += row[i];
        row[i + 1] = 0;
      }
    }
    return row;
  }

  void _addRandomTile() {
    List<List<int>> empty = [];
    for (int r = 0; r < size; r++) {
      for (int c = 0; c < size; c++) {
        if (grid[r][c] == 0) empty.add([r, c]);
      }
    }
    if (empty.isEmpty) return;
    var pos = empty[_random.nextInt(empty.length)];
    grid[pos[0]][pos[1]] = _random.nextDouble() < 0.9 ? 2 : 4;
  }

  bool _listEquals(List<int> a, List<int> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
}
