/// Pure formatting utilities for session durations.
abstract final class DurationFormatter {
  /// Formats seconds as `MM:SS` (e.g., 305 -> `05:05`).
  static String formatTimer(int totalSeconds) {
    final safeSeconds = totalSeconds < 0 ? 0 : totalSeconds;
    final minutes = safeSeconds ~/ 60;
    final seconds = safeSeconds % 60;
    final mm = minutes.toString().padLeft(2, '0');
    final ss = seconds.toString().padLeft(2, '0');
    return '$mm:$ss';
  }

  /// Formats seconds into a concise readable label (e.g., `5 min`, `45 sec`).
  static String formatReadable(int totalSeconds) {
    if (totalSeconds < 60) {
      return '$totalSeconds sec';
    }
    final minutes = totalSeconds ~/ 60;
    final seconds = totalSeconds % 60;
    if (seconds == 0) {
      return '$minutes min';
    }
    return '$minutes min $seconds sec';
  }
}
