import 'package:flutter/widgets.dart';

/// No-op on non-web: returns an invisible box so the backdrop image shows.
Widget buildYoutubeIframe(String videoKey, double width, double height) {
  return const SizedBox.shrink();
}
