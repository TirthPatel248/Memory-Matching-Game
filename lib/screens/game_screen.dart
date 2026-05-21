import 'dart:math';
import 'package:flutter/material.dart';

// Import your custom widgets and models
import 'package:memory_matching_game/models/card_model.dart';

import '../widgets/memory_card.dart';

/// Main game screen with 4x5 grid of memory cards.
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late List<CardModel> _cards;
  int _moves = 0;
  int _matchesFound = 0;
  CardModel? _firstSelected;
  CardModel? _secondSelected;
  bool _isProcessing = false;

  // List of 10 animals for matching pairs
  static const List<Map<String, String>> _animals = [
    {'name': 'Cat', 'image': 'assets/images/cat.png'},
    {'name': 'Dog', 'image': 'assets/images/dog.png'},
    {'name': 'Elephant', 'image': 'assets/images/elephant.png'},
    {'name': 'Lion', 'image': 'assets/images/lion.png'},
    {'name': 'Panda', 'image': 'assets/images/panda.png'},
    {'name': 'Fox', 'image': 'assets/images/fox.png'},
    {'name': 'Owl', 'image': 'assets/images/owl.png'},
    {'name': 'Dolphin', 'image': 'assets/images/dolphin.png'},
    {'name': 'Tiger', 'image': 'assets/images/tiger.png'},
    {'name': 'Rabbit', 'image': 'assets/images/rabbit.png'},
  ];

  @override
  void initState() {
    super.initState();
    _initializeGame();
  }

  /// Creates and shuffles 20 cards (10 matching pairs).
  void _initializeGame() {
    List<CardModel> cards = [];
    int id = 0;

    for (var animal in _animals) {
      // Create two cards for each animal (a matching pair)
      cards.add(CardModel(
        id: id++,
        animalName: animal['name']!,
        imagePath: animal['image']!,
      ));
      cards.add(CardModel(
        id: id++,
        animalName: animal['name']!,
        imagePath: animal['image']!,
      ));
    }

    // Shuffle the cards randomly
    cards.shuffle(Random());

    setState(() {
      _cards = cards;
      _moves = 0;
      _matchesFound = 0;
      _firstSelected = null;
      _secondSelected = null;
      _isProcessing = false;
    });
  }

  /// Handles card tap logic: flip, match check, and win detection.
  void _onCardTapped(int index) {
    if (_isProcessing) return;
    if (_cards[index].isFaceUp || _cards[index].isMatched) return;

    setState(() {
      _cards[index].isFaceUp = true;
    });

    if (_firstSelected == null) {
      // First card selection
      _firstSelected = _cards[index];
    } else {
      // Second card selection
      _secondSelected = _cards[index];
      _moves++;
      _isProcessing = true;

      // Check for a match
      if (_firstSelected!.animalName == _secondSelected!.animalName) {
        // Match found!
        setState(() {
          _firstSelected!.isMatched = true;
          _secondSelected!.isMatched = true;
          _matchesFound++;
        });
        _resetSelection();

        // Check win condition
        if (_matchesFound == 10) {
          _showWinDialog();
        }
      } else {
        // No match — flip cards back after a delay
        Future.delayed(const Duration(milliseconds: 800), () {
          if (mounted) {
            setState(() {
              _firstSelected!.isFaceUp = false;
              _secondSelected!.isFaceUp = false;
            });
            _resetSelection();
          }
        });
      }
    }
  }

  void _resetSelection() {
    _firstSelected = null;
    _secondSelected = null;
    _isProcessing = false;
  }

  /// Shows congratulations dialog when all pairs are matched.
  void _showWinDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Column(
          children: [
            Text('🎉', style: TextStyle(fontSize: 48)),
            SizedBox(height: 8),
            Text(
              'Congratulations!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF6C63FF),
              ),
            ),
          ],
        ),
        content: Text(
          'You matched all pairs in $_moves moves!\nGreat memory!',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).pop();
              _initializeGame();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Play Again'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6C63FF),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF6C63FF), Color(0xFF3F3D99)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header section
              _buildHeader(),
              // Card grid section
              Expanded(child: _buildCardGrid()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Column(
        children: [
          // Title
          const Text(
            '🧠 Memory Match',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 12),
          // Move counter and restart button row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Move counter
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.touch_app, color: Colors.white, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'Moves: $_moves',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              // Matches counter
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.stars, color: Colors.amber, size: 18),
                    const SizedBox(width: 6),
                    Text(
                      'Pairs: $_matchesFound/10',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              // Restart button
              ElevatedButton.icon(
                onPressed: _initializeGame,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text('Restart'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCardGrid() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Calculate card dimensions for 4 columns x 5 rows dynamically
          double spacing = 8;
          double cardWidth = (constraints.maxWidth - (spacing * 3)) / 4;
          double cardHeight = (constraints.maxHeight - (spacing * 4)) / 5;

          return GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: spacing,
              mainAxisSpacing: spacing,
              childAspectRatio: cardWidth / cardHeight,
            ),
            itemCount: _cards.length,
            itemBuilder: (context, index) {
              return MemoryCard(
                card: _cards[index],
                onTap: () => _onCardTapped(index),
              );
            },
          );
        },
      ),
    );
  }
}