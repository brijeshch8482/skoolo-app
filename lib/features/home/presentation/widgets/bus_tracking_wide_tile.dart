import 'package:flutter/material.dart';
import '../../../../widgets/live_pulse_badge.dart';

class BusTrackingWideTile extends StatelessWidget {
  final VoidCallback onTap;
  final bool isBusActive;

  const BusTrackingWideTile({
    super.key,
    required this.onTap,
    required this.isBusActive,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          gradient: LinearGradient(
            colors: [
              Colors.green.withAlpha(40),
              Colors.green.withAlpha(30),
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
        ),
        child: Stack(
          children: [
            /// MAP FEEL (BACKGROUND)
            Positioned(
              right: 46,
              top: 15,
              child: Icon(
                Icons.map_outlined,
                size: 40,
                color: Colors.green.withAlpha(80),
              ),
            ),
            Positioned(
              right: 46,
              bottom: 30,
              child: Icon(
                Icons.location_on_rounded,
                size: 30,
                color: Colors.green,
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                children: [
                  /// BUS ICON
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(20),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.directions_bus_rounded,
                      color: isBusActive ? Colors.green : Colors.grey,
                      size: 26,
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// TEXT CONTENT
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// TOP TEXT
                        const Text(
                          "Track your bus",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black54,
                          ),
                        ),
                        const SizedBox(height: 4),

                        /// LIVE / OFFLINE ROW
                        Row(
                          children: [
                            LivePulseBadge(isActive: isBusActive),
                            const SizedBox(width: 8),
                            Text(
                              isBusActive
                                  ? "Live Location"
                                  : "Bus not active",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  /// RIGHT ARROW
                  const Icon(
                    Icons.chevron_right_rounded,
                    color: Colors.black38,
                    size: 28,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
