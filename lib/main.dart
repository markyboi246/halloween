// main.dart
import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

void main() {
  runApp(const HalloweenStorybookApp());
}

class HalloweenStorybookApp extends StatelessWidget {
  const HalloweenStorybookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spooky Halloween Storybook',
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFF1a1a2e),
      ),
      debugShowCheckedModeBanner: false,
      home: const WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _scaleAnimation = Tween<double>(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.elasticOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SpookyTitle(),
                    const SizedBox(height: 40),
                    const PulsingGhost(),
                    const SizedBox(height: 60),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const StoryScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade700,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 50,
                          vertical: 20,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 10,
                      ),
                      child: const Text(
                        'Enter if You Dare... 👻',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class SpookyTitle extends StatelessWidget {
  const SpookyTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '🎃 HALLOWEEN 🎃',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.orange.shade700,
            shadows: [
              Shadow(
                blurRadius: 20,
                color: Colors.orange.shade900,
                offset: const Offset(0, 0),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Spooky Treasure Hunt',
          style: TextStyle(
            fontSize: 24,
            color: Colors.grey.shade300,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

class PulsingGhost extends StatefulWidget {
  const PulsingGhost({super.key});

  @override
  State<PulsingGhost> createState() => _PulsingGhostState();
}

class _PulsingGhostState extends State<PulsingGhost>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _animation = Tween<double>(
      begin: 1.0,
      end: 1.2,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: const Text('👻', style: TextStyle(fontSize: 120)),
    );
  }
}

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  int _currentPage = 0;

  final List<Map<String, String>> _storyPages = [
    {
      'text':
          'On a dark and stormy Halloween night, you find yourself in front of an old haunted mansion...',
      'emoji': '🏚️',
    },
    {
      'text':
          'Legend says that a magical golden pumpkin is hidden somewhere inside, guarded by mischievous spirits...',
      'emoji': '🎃',
    },
    {
      'text':
          'But beware! Not all that glows is gold. Some spirits will try to trick you with jump scares!',
      'emoji': '👻',
    },
    {
      'text':
          'Your mission: Find the GOLDEN PUMPKIN among the floating objects. But be careful what you click!',
      'emoji': '⭐',
    },
  ];

  void _nextPage() {
    if (_currentPage < _storyPages.length - 1) {
      setState(() {
        _currentPage++;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const GameScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1a1a2e), Color(0xFF16213e), Color(0xFF0f3460)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Hero(
                  tag: 'story_emoji_${_storyPages[_currentPage]['emoji']}',
                  child: Text(
                    _storyPages[_currentPage]['emoji']!,
                    style: const TextStyle(fontSize: 120),
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  _storyPages[_currentPage]['text']!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 22,
                    color: Colors.white,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    _storyPages.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 12,
                      height: 12,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _currentPage == index
                            ? Colors.orange
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    _currentPage < _storyPages.length - 1
                        ? 'Continue...'
                        : 'Start Hunt! 🎯',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================
// GAME SCREEN
// ============================================

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  final List<FloatingObject> _objects = [];
  final Random _random = Random();
  bool _gameWon = false;
  int _trapClicks = 0;
  Timer? _gameTimer;
  late AnimationController _backgroundController;

  @override
  void initState() {
    super.initState();
    _initializeObjects();
    _startObjectMovement();

    _backgroundController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    )..repeat();
  }

  void _initializeObjects() {
    // Add trap objects
    final traps = ['👻', '💀', '🦇', '🕷️', '🕸️', '🧟', '😈'];
    for (int i = 0; i < 8; i++) {
      _objects.add(
        FloatingObject(
          emoji: traps[_random.nextInt(traps.length)],
          isWinningObject: false,
          position: Offset(
            _random.nextDouble() * 300,
            _random.nextDouble() * 500,
          ),
          velocity: Offset(
            _random.nextDouble() * 2 - 1,
            _random.nextDouble() * 2 - 1,
          ),
        ),
      );
    }

    // Add winning object (golden pumpkin)
    _objects.add(
      FloatingObject(
        emoji: '🎃',
        isWinningObject: true,
        position: Offset(
          _random.nextDouble() * 300,
          _random.nextDouble() * 500,
        ),
        velocity: Offset(
          _random.nextDouble() * 2 - 1,
          _random.nextDouble() * 2 - 1,
        ),
      ),
    );

    _objects.shuffle();
  }

  void _startObjectMovement() {
    _gameTimer = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      if (!_gameWon && mounted) {
        setState(() {
          final size = MediaQuery.of(context).size;
          for (var obj in _objects) {
            obj.position += obj.velocity;

            // Bounce off walls
            if (obj.position.dx < 0 || obj.position.dx > size.width - 60) {
              obj.velocity = Offset(-obj.velocity.dx, obj.velocity.dy);
            }
            if (obj.position.dy < 0 || obj.position.dy > size.height - 200) {
              obj.velocity = Offset(obj.velocity.dx, -obj.velocity.dy);
            }
          }
        });
      }
    });
  }

  void _handleObjectClick(FloatingObject object) {
    if (_gameWon) return;

    if (object.isWinningObject) {
      setState(() {
        _gameWon = true;
      });
      _gameTimer?.cancel();
      _showWinDialog();
    } else {
      setState(() {
        _trapClicks++;
      });
      _showJumpScare();
    }
  }

  void _showJumpScare() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const JumpScareDialog(),
    );

    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.of(context).pop();
      }
    });
  }

  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => WinDialog(trapClicks: _trapClicks),
    );
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _backgroundController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1a1a2e),
              const Color(0xFF16213e),
              Color.lerp(
                const Color(0xFF0f3460),
                Colors.purple.shade900,
                _backgroundController.value,
              )!,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Find the Golden Pumpkin! 🎃',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                        Text(
                          'Trap Clicks: $_trapClicks ⚠️',
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Need Help?'),
                            content: const Text(
                              'Find the GOLDEN PUMPKIN 🎃 among the floating objects!\n\nBeware: clicking wrong objects will trigger scary surprises! 👻',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text('Got it!'),
                              ),
                            ],
                          ),
                        );
                      },
                      icon: const Icon(Icons.help_outline, color: Colors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Stack(
                  children: _objects
                      .map(
                        (obj) => AnimatedPositioned(
                          duration: const Duration(milliseconds: 50),
                          left: obj.position.dx,
                          top: obj.position.dy,
                          child: GestureDetector(
                            onTap: () => _handleObjectClick(obj),
                            child: FloatingObjectWidget(object: obj),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FloatingObject {
  String emoji;
  bool isWinningObject;
  Offset position;
  Offset velocity;

  FloatingObject({
    required this.emoji,
    required this.isWinningObject,
    required this.position,
    required this.velocity,
  });
}

class FloatingObjectWidget extends StatefulWidget {
  final FloatingObject object;

  const FloatingObjectWidget({super.key, required this.object});

  @override
  State<FloatingObjectWidget> createState() => _FloatingObjectWidgetState();
}

class _FloatingObjectWidgetState extends State<FloatingObjectWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(
      begin: 0.7,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _glowAnimation,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: widget.object.isWinningObject
              ? [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.6),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ]
              : null,
        ),
        child: Center(
          child: Text(
            widget.object.emoji,
            style: const TextStyle(fontSize: 40),
          ),
        ),
      ),
    );
  }
}

class JumpScareDialog extends StatefulWidget {
  const JumpScareDialog({super.key});

  @override
  State<JumpScareDialog> createState() => _JumpScareDialogState();
}

class _JumpScareDialogState extends State<JumpScareDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: Tween<double>(begin: 0.8, end: 1.2).animate(_controller),
      child: Dialog(
        backgroundColor: Colors.black,
        child: Container(
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.red.shade900,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.red, width: 3),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('👻', style: TextStyle(fontSize: 100)),
              const SizedBox(height: 20),
              const Text(
                'BOO!',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Wrong choice!',
                style: TextStyle(fontSize: 24, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WinDialog extends StatelessWidget {
  final int trapClicks;

  const WinDialog({super.key, required this.trapClicks});

  @override
  Widget build(BuildContext context) {
    String performanceMessage;
    if (trapClicks == 0) {
      performanceMessage = 'PERFECT! You avoided all traps! 🏆';
    } else if (trapClicks <= 2) {
      performanceMessage = 'Great job! Only $trapClicks trap(s) triggered! 🎉';
    } else {
      performanceMessage = 'You made it, but $trapClicks traps got you! 😅';
    }

    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange.shade800, Colors.orange.shade600],
          ),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.yellow, width: 3),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎃', style: TextStyle(fontSize: 100)),
            const SizedBox(height: 20),
            const Text(
              'YOU FOUND IT!',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Text(
              performanceMessage,
              style: const TextStyle(fontSize: 18, color: Colors.white),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const GameScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Play Again'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const WelcomeScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.home),
                  label: const Text('Home'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
