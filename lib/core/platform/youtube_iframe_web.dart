// Web-only implementation of YouTube iframe embed via HtmlElementView.
// ignore: avoid_web_libraries_in_flutter
import 'dart:ui_web' as ui_web;
// ignore: avoid_web_libraries_in_flutter
import 'package:web/web.dart' as web;
import 'package:flutter/widgets.dart';

final _registeredViews = <String>{};

/// Returns a Flutter widget that renders a muted, autoplaying YouTube iframe.
Widget buildYoutubeIframe(String videoKey, double width, double height) {
  // Each unique key+mute combo gets its own view registration.
  final viewId = 'yt-$videoKey';

  if (!_registeredViews.contains(viewId)) {
    _registeredViews.add(viewId);
    ui_web.platformViewRegistry.registerViewFactory(viewId, (int id) {
      final src =
          'https://www.youtube.com/embed/$videoKey'
          '?autoplay=1'
          '&mute=1'
          '&loop=1'
          '&controls=0'
          '&playlist=$videoKey'
          '&playsinline=1'
          '&rel=0'
          '&modestbranding=1'
          '&showinfo=0'
          '&iv_load_policy=3'
          '&disablekb=1';

      final iframe = web.document.createElement('iframe')
          as web.HTMLIFrameElement;
      iframe.src = src;
      iframe.style.border         = 'none';
      iframe.style.width          = '100%';
      iframe.style.height         = '100%';
      iframe.style.pointerEvents  = 'none';
      iframe.style.objectFit      = 'cover';
      iframe.setAttribute(
          'allow', 'autoplay; encrypted-media; picture-in-picture');
      iframe.setAttribute('allowfullscreen', '');
      return iframe;
    });
  }

  return SizedBox(
    width : width,
    height: height,
    child : HtmlElementView(viewType: viewId),
  );
}
