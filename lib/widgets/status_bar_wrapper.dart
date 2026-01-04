import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StatusBarWrapper extends StatelessWidget {
  final Widget child;
  final Gradient backgroundGradient;
  final SystemUiOverlayStyle overlayStyle;

  const StatusBarWrapper({
    super.key,
    required this.child,
    required this.backgroundGradient,
    this.overlayStyle = const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    ),
  });

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight =
        MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        body: Stack(
          children: [
            /// 🔵 STATUS BAR BACKGROUND
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: statusBarHeight,
              child: Container(
                decoration: BoxDecoration(
                  gradient: backgroundGradient,
                ),
              ),
            ),

            /// 🔹 ACTUAL SCREEN CONTENT
            Padding(
              padding: EdgeInsets.only(top: statusBarHeight),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
