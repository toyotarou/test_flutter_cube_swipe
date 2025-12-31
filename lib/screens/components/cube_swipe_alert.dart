import 'package:flutter/material.dart';
import 'package:flutter_carousel_slider/carousel_slider.dart';

import '../../utility/utility.dart';

class CubeSwipeAlert extends StatefulWidget {
  const CubeSwipeAlert({super.key});

  @override
  State<CubeSwipeAlert> createState() => _CubeSwipeAlertState();
}

class _CubeSwipeAlertState extends State<CubeSwipeAlert> {
  static const int _itemCount = 100000;
  static const int _initialIndex = _itemCount ~/ 2;

  late final DateTime _baseMonth;
  int currentIndex = _initialIndex;

  Utility utility = Utility();

  ///
  @override
  void initState() {
    super.initState();
    final DateTime now = DateTime.now();
    _baseMonth = DateTime(now.year, now.month);
  }

  ///
  DateTime _addMonths(DateTime base, int deltaMonths) {
    final int totalMonths = base.year * 12 + (base.month - 1) + deltaMonths;
    final int newYear = totalMonths ~/ 12;
    final int newMonth = (totalMonths % 12) + 1;
    return DateTime(newYear, newMonth);
  }

  ///
  DateTime _monthForIndex(int index) {
    final int rawOffset = index - _initialIndex;
    final int offset = -rawOffset;
    return _addMonths(_baseMonth, offset);
  }

  ///
  String _formatYearMonth(DateTime dt) {
    final String y = dt.year.toString().padLeft(4, '0');
    final String m = dt.month.toString().padLeft(2, '0');
    return '$y-$m';
  }

  ///
  Color _colorForIndex(int index) {
    final List<Color> colors = utility.getTwentyFourColor();
    return colors[index % colors.length].withValues(alpha: 0.4);
  }

  ///
  Widget _slide(int index) {
    final DateTime month = _monthForIndex(index);
    final Color color = _colorForIndex(index);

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
      backgroundColor: Colors.transparent,
      body: CarouselSlider.builder(
        itemCount: _itemCount,
        initialPage: _initialIndex,
        slideTransform: const CubeTransform(),

        onSlideChanged: (int index) => setState(() => currentIndex = index),
        slideBuilder: (int index) => _slide(index),
      ),
    );
  }
}
