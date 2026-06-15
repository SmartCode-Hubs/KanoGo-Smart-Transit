import 'package:flutter/material.dart';
import '../utils/constants.dart';

class TimelineWidget extends StatelessWidget {
  final List<String> stops;
  final List<StopTiming> timings;
  final String? currentStop;

  const TimelineWidget({
    super.key,
    required this.stops,
    required this.timings,
    this.currentStop,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(stops.length, (index) {
        final stop = stops[index];
        final timing = timings.firstWhere(
          (t) => t.stopName == stop,
          orElse: () =>
              StopTiming(stopId: '', stopName: stop, arrivalOffset: 0),
        );
        final isCurrent = stop == currentStop;
        final isPassed =
            currentStop != null &&
            timings.indexWhere((t) => t.stopName == currentStop) > index;

        return _buildTimelineItem(
          stop: stop,
          time: _formatTime(timing.arrivalOffset),
          isCurrent: isCurrent,
          isPassed: isPassed,
          isLast: index == stops.length - 1,
        );
      }),
    );
  }

  Widget _buildTimelineItem({
    required String stop,
    required String time,
    required bool isCurrent,
    required bool isPassed,
    required bool isLast,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline indicator
        SizedBox(
          width: 40,
          child: Column(
            children: [
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCurrent
                      ? AppConstants.primaryGreen
                      : isPassed
                      ? Colors.green
                      : Colors.grey.shade400,
                  border: isCurrent
                      ? Border.all(color: Colors.white, width: 3)
                      : null,
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 40,
                  color: isPassed
                      ? Colors.green.withOpacity(0.5)
                      : Colors.grey.shade300,
                ),
            ],
          ),
        ),

        // Stop info
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        stop,
                        style: TextStyle(
                          fontWeight: isCurrent
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isCurrent
                              ? AppConstants.primaryGreen
                              : isPassed
                              ? Colors.grey.shade600
                              : Colors.black,
                        ),
                      ),
                    ),
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 12,
                        color: isPassed
                            ? Colors.grey.shade500
                            : Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
                if (isCurrent)
                  Container(
                    margin: const EdgeInsets.only(top: 4),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppConstants.primaryGreen.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Current Stop',
                      style: TextStyle(
                        fontSize: 10,
                        color: AppConstants.primaryGreen,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _formatTime(int minutes) {
    if (minutes == 0) return 'Start';

    final hours = minutes ~/ 60;
    final mins = minutes % 60;

    if (hours > 0) {
      return '$hours hr ${mins > 0 ? '$mins min' : ''}';
    }
    return '$mins min';
  }
}

class StopTiming {
  final String stopId;
  final String stopName;
  final int arrivalOffset;

  StopTiming({
    required this.stopId,
    required this.stopName,
    required this.arrivalOffset,
  });
}
