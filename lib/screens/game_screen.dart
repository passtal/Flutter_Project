import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/board.dart';
import '../widgets/game_board.dart';
import '../widgets/score_display.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late Board _board;
  int _bestScore = 0;
  bool _wonShown = false;

  @override
  void initState() {
    super.initState();
    _board = Board();
    _loadBestScore();
  }

  Future<void> _loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bestScore = prefs.getInt('bestScore') ?? 0;
    });
  }

  Future<void> _saveBestScore() async {
    if (_board.score > _bestScore) {
      _bestScore = _board.score;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('bestScore', _bestScore);
    }
  }

  void _newGame() {
    setState(() {
      _board = Board();
      _wonShown = false;
    });
  }

  void _handleSwipe(Direction direction) {
    if (_board.isGameOver) return;
    setState(() {
      _board.move(direction);
      _saveBestScore();
    });

    if (_board.hasWon && !_wonShown) {
      _wonShown = true;
      _showDialog(
        title: '🎉 축하합니다!',
        message: '2048을 달성했습니다!\n계속 플레이하시겠습니까?',
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _newGame();
            },
            child: const Text('새 게임'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('계속하기'),
          ),
        ],
      );
    } else if (_board.isGameOver) {
      _showDialog(
        title: '게임 오버',
        message: '점수: ${_board.score}',
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _newGame();
            },
            child: const Text('다시 시작'),
          ),
        ],
      );
    }
  }

  void _showDialog({
    required String title,
    required String message,
    required List<Widget> actions,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(title, textAlign: TextAlign.center),
        content: Text(message, textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.center,
        actions: actions,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8EF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              const SizedBox(height: 16),
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '2048',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF776E65),
                        ),
                      ),
                      Text(
                        '타일을 합쳐 2048을 만드세요!',
                        style: TextStyle(
                          fontSize: 13,
                          color: Color(0xFF776E65),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Row(
                        children: [
                          ScoreDisplay(label: '점수', score: _board.score),
                          const SizedBox(width: 8),
                          ScoreDisplay(label: '최고', score: _bestScore),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              // New game button
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton.icon(
                  onPressed: _newGame,
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text('새 게임'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8F7A66),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Game board with swipe detection
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: GestureDetector(
                      onVerticalDragEnd: (details) {
                        if (details.primaryVelocity == null) return;
                        if (details.primaryVelocity! < -100) {
                          _handleSwipe(Direction.up);
                        } else if (details.primaryVelocity! > 100) {
                          _handleSwipe(Direction.down);
                        }
                      },
                      onHorizontalDragEnd: (details) {
                        if (details.primaryVelocity == null) return;
                        if (details.primaryVelocity! < -100) {
                          _handleSwipe(Direction.left);
                        } else if (details.primaryVelocity! > 100) {
                          _handleSwipe(Direction.right);
                        }
                      },
                      child: GameBoard(board: _board),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // How to play
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEEE4DA).withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  children: [
                    Text(
                      '플레이 방법',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF776E65),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      '화면을 스와이프하여 타일을 이동하세요.\n같은 숫자의 타일이 만나면 합쳐집니다!\n목표: 2048 타일을 만드세요!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF776E65),
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
