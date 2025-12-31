import 'package:flutter/material.dart';
import 'package:flutter_carousel_slider/carousel_slider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const int _itemCount = 100000;
  static const int _initialIndex = _itemCount ~/ 2;

  late final DateTime _baseMonth;
  int currentIndex = _initialIndex;

  ///
  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _baseMonth = DateTime(now.year, now.month);
  }

  ///
  DateTime _addMonths(DateTime base, int deltaMonths) {
    final totalMonths = base.year * 12 + (base.month - 1) + deltaMonths;
    final newYear = totalMonths ~/ 12;
    final newMonth = (totalMonths % 12) + 1;
    return DateTime(newYear, newMonth);
  }

  ///
  DateTime _monthForIndex(int index) {
    final rawOffset = index - _initialIndex;
    final offset = -rawOffset;
    return _addMonths(_baseMonth, offset);
  }

  ///
  String _formatYearMonth(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    return '$y-$m';
  }

  ///
  Color _colorForIndex(int index) {
    switch (index % 3) {
      case 0:
        return Colors.deepPurple;
      case 1:
        return Colors.deepPurpleAccent;
      default:
        return Colors.deepPurple.shade200;
    }
  }

  ///
  Widget _slide(int index) {
    final month = _monthForIndex(index);
    final color = _colorForIndex(index);

    return Container(
      decoration: BoxDecoration(color: color),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            _formatYearMonth(month),
            style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1.2),
          ),
        ),
      ),
    );
  }

  ///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      body: CarouselSlider.builder(
        itemCount: _itemCount,
        initialPage: _initialIndex,
        slideTransform: CubeTransform(),
        slideIndicator: CircularSlideIndicator(
          padding: EdgeInsets.only(bottom: 30),
          currentIndicatorColor: Colors.white,
        ),
        onSlideChanged: (index) {
          setState(() => currentIndex = index);
        },
        slideBuilder: (index) {
          return _slide(index);
        },
      ),
    );
  }
}
