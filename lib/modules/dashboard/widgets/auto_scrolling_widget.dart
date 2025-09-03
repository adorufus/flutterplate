// Helper widget for auto-scrolling tabs
// You can move this to a separate file if needed
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

class AutoScrollingTabs extends StatefulWidget {
  final List<Widget> tabItems;
  final double scrollSpeed; // pixels per second
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;

  const AutoScrollingTabs({
    Key? key,
    required this.tabItems,
    this.scrollSpeed = 40,
    this.padding = EdgeInsets.zero,
    this.margin,
  }) : super(key: key);

  @override
  State<AutoScrollingTabs> createState() => _AutoScrollingTabsState();
}

class _AutoScrollingTabsState extends State<AutoScrollingTabs>
    with SingleTickerProviderStateMixin {
  late final ScrollController _scrollController;
  late final Ticker _ticker;
  double _scrollPosition = 0.0;
  bool _isUserScrolling = false;
  bool _isAutoScrolling = true;
  Timer? _resumeTimer;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _scrollController.addListener(_onScrollChanged);
    _ticker = createTicker(_onTick)..start();
  }

  void _onScrollChanged() {
    final isCurrentlyScrolling = _scrollController.position.isScrollingNotifier.value;
    
    if (isCurrentlyScrolling) {
      _cancelResumeTimer();
      if (!_isUserScrolling) {
        setState(() {
          _isUserScrolling = true;
          _isAutoScrolling = false;
        });
      }
    } else {
      if (_isUserScrolling) {
        _scheduleResumeTimer();
      }
    }
  }

  void _cancelResumeTimer() {
    _resumeTimer?.cancel();
    _resumeTimer = null;
  }

  void _scheduleResumeTimer() {
    _cancelResumeTimer();
    _resumeTimer = Timer(Duration(milliseconds: 1500), () {
      if (mounted && _isUserScrolling) {
        setState(() {
          _isUserScrolling = false;
          _isAutoScrolling = true;
        });
      }
    });
  }

  void _onTick(Duration elapsed) {
    if (!_scrollController.hasClients || !_isAutoScrolling) return;
    
    final maxScroll = _scrollController.position.maxScrollExtent;
    if (maxScroll == 0) return;

    final double pixelsPerTick = widget.scrollSpeed * (1 / 60);
    _scrollPosition += pixelsPerTick;

    if (_scrollPosition > maxScroll) {
      _scrollPosition = 0;
    }

    _scrollController.jumpTo(_scrollPosition.toDouble());
  }

  @override
  void dispose() {
    _cancelResumeTimer();
    _ticker.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget listView = ListView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      padding: widget.padding,
      children: widget.tabItems,
    );

    if (widget.margin != null) {
      listView = Container(margin: widget.margin, child: listView);
    }

    return listView;
  }
}