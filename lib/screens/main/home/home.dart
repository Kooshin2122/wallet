import 'package:flutter/material.dart';
import 'package:wallet/screens/main/home/widgets/home_app_bar.dart';
import 'package:wallet/screens/main/home/widgets/quick_actions.dart';
import 'package:wallet/screens/main/home/widgets/recent_transactions.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  //
  final ScrollController _scrollController = ScrollController();
  static const double _expandedHeight = 270.0;
  bool _isCollapsed = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final double threshold = _expandedHeight - kToolbarHeight;
    final bool collapsed =
        _scrollController.hasClients && _scrollController.offset >= threshold;
    if (collapsed != _isCollapsed) {
      setState(() => _isCollapsed = collapsed);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          HomeSliverAppBar(
            isCollapsed: _isCollapsed,
            expandedHeight: _expandedHeight,
          ),
          const QuickActions(),
          const RecentTransactions(),
        ],
      ),
    );
  }
}
