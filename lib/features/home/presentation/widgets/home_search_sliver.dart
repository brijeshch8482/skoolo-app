import 'package:flutter/material.dart';
import 'home_search_bar.dart';

/// A floating search header that always stays below the system status bar.
/// Uses a [SliverPersistentHeader] with a delegate for correct sliver sizing.
class HomeSearchSliver extends StatelessWidget {
  const HomeSearchSliver({
    super.key,
    required this.compact,
    required this.topInset,
  });

  /// Whether the search bar should render in compact mode.
  final bool compact;

  /// Top padding to avoid the system status bar (usually MediaQuery padding.top).
  final double topInset;

  @override
  Widget build(BuildContext context) {
    return SliverPersistentHeader(
      floating: true,
      delegate: _HomeSearchHeaderDelegate(
        compact: compact,
        topInset: topInset,
      ),
    );
  }
}

class _HomeSearchHeaderDelegate extends SliverPersistentHeaderDelegate {
  _HomeSearchHeaderDelegate({
    required this.compact,
    required this.topInset,
  });

  final bool compact;
  final double topInset;

  static const double _barHeight = 50.0;
  static const EdgeInsets _contentPadding = EdgeInsets.fromLTRB(16, 8, 16, 8);

  @override
  double get minExtent => _barHeight + topInset;

  @override
  double get maxExtent => _barHeight + topInset;

  @override
  Widget build(
      BuildContext context,
      double shrinkOffset,
      bool overlapsContent,
      ) {
    // NOTE: The header height already includes [topInset] via min/max extent.
    // We only apply padding here so the content starts below the status bar.
    return Material(
      // Material ensures proper clipping/elevation behavior if you add shadows later.
      color: compact? Colors.white : Colors.transparent,
      child: Padding(
        padding: EdgeInsets.only(top: topInset),
        child: Container(
          height: _barHeight,
          color: Colors.transparent,
          padding: _contentPadding,
          alignment: Alignment.center,
          child: HomeSearchBar(compact: compact),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _HomeSearchHeaderDelegate oldDelegate) {
    return oldDelegate.compact != compact || oldDelegate.topInset != topInset;
  }
}
