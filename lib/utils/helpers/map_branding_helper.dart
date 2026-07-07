import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_navigation_flutter/google_navigation_flutter.dart';

enum AppMapMarkerKind {
  currentLocation,
  destination,
  connectPoint,
}

class AppMapBrandingHelper {
  static const Color routePrimaryColor = Color(0xFF0F8A84);
  static const String mapStyleJson = '''
[
  { "elementType": "geometry", "stylers": [{ "color": "#f3f1e8" }] },
  { "elementType": "labels.text.fill", "stylers": [{ "color": "#2b4e4a" }] },
  { "elementType": "labels.text.stroke", "stylers": [{ "color": "#f3f1e8" }] },
  { "featureType": "administrative", "elementType": "geometry", "stylers": [{ "color": "#a3b3aa" }] },
  { "featureType": "administrative.land_parcel", "elementType": "labels.text.fill", "stylers": [{ "color": "#8b9b93" }] },
  { "featureType": "landscape.man_made", "elementType": "geometry", "stylers": [{ "color": "#e9efe6" }] },
  { "featureType": "landscape.natural", "elementType": "geometry", "stylers": [{ "color": "#d8eee3" }] },
  { "featureType": "poi", "elementType": "geometry", "stylers": [{ "color": "#eaf4e3" }] },
  { "featureType": "poi", "elementType": "labels.icon", "stylers": [{ "color": "#f0a35a" }] },
  { "featureType": "poi.park", "elementType": "geometry", "stylers": [{ "color": "#bee4cd" }] },
  { "featureType": "poi.park", "elementType": "labels.text.fill", "stylers": [{ "color": "#2f6c66" }] },
  { "featureType": "road", "elementType": "geometry", "stylers": [{ "color": "#ffffff" }] },
  { "featureType": "road", "elementType": "geometry.stroke", "stylers": [{ "color": "#c7d3ce" }] },
  { "featureType": "road", "elementType": "labels.text.fill", "stylers": [{ "color": "#4a6461" }] },
  { "featureType": "road.arterial", "elementType": "geometry", "stylers": [{ "color": "#f8f5ee" }] },
  { "featureType": "road.highway", "elementType": "geometry", "stylers": [{ "color": "#1b9f94" }] },
  { "featureType": "road.highway", "elementType": "geometry.stroke", "stylers": [{ "color": "#12756d" }] },
  { "featureType": "road.highway", "elementType": "labels.text.fill", "stylers": [{ "color": "#ffffff" }] },
  { "featureType": "road.highway", "elementType": "labels.text.stroke", "stylers": [{ "color": "#12756d" }] },
  { "featureType": "road.local", "elementType": "geometry", "stylers": [{ "color": "#fcfbf8" }] },
  { "featureType": "transit.line", "elementType": "geometry", "stylers": [{ "color": "#83b6af" }] },
  { "featureType": "transit.station", "elementType": "geometry", "stylers": [{ "color": "#d8eee5" }] },
  { "featureType": "water", "elementType": "geometry", "stylers": [{ "color": "#9fd7d2" }] },
  { "featureType": "water", "elementType": "labels.text.fill", "stylers": [{ "color": "#205c57" }] },
  { "featureType": "water", "elementType": "labels.text.stroke", "stylers": [{ "color": "#9fd7d2" }] }
]
''';

  static final Map<AppMapMarkerKind, Future<ImageDescriptor>>
      _markerDescriptorCache = {};

  static Future<void> applyMapStyle(
    GoogleMapViewController controller,
  ) async {
    try {
      await controller.setMapStyle(mapStyleJson);
    } catch (_) {}
  }

  static Future<MarkerOptions> createMarkerOptions({
    required LatLng position,
    required AppMapMarkerKind kind,
    String? title,
    String? snippet,
  }) async {
    final icon = await _getMarkerDescriptor(kind);
    final hasInfo =
        (title?.isNotEmpty ?? false) || (snippet?.isNotEmpty ?? false);

    return MarkerOptions(
      position: position,
      icon: icon,
      anchor: const MarkerAnchor(u: 0.5, v: 0.92),
      infoWindow: hasInfo
          ? InfoWindow(title: title, snippet: snippet)
          : InfoWindow.noInfo,
      zIndex: kind == AppMapMarkerKind.currentLocation ? 2 : 1,
    );
  }

  static Future<ImageDescriptor> _getMarkerDescriptor(AppMapMarkerKind kind) {
    return _markerDescriptorCache.putIfAbsent(kind, () async {
      final bitmap = await _drawMarkerBitmap(kind);

      return registerBitmapImage(
        bitmap: bitmap,
        imagePixelRatio: 3,
        width: 42,
      );
    });
  }

  static Future<ByteData> _drawMarkerBitmap(AppMapMarkerKind kind) async {
    const double size = 132;
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(
      recorder,
      const Rect.fromLTWH(0, 0, size, size),
    );

    final double radius = size * 0.23;
    final Offset center = Offset(size / 2, size * 0.38);
    final Offset tip = Offset(size / 2, size * 0.94);
    final Color fillColor = _markerColor(kind);

    final tailPath = Path()
      ..moveTo(center.dx - radius * 0.56, center.dy + radius * 0.6)
      ..quadraticBezierTo(
        center.dx,
        tip.dy,
        center.dx + radius * 0.56,
        center.dy + radius * 0.6,
      )
      ..close();

    final fullPinPath = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius))
      ..addPath(tailPath, Offset.zero);

    canvas.drawShadow(
      fullPinPath,
      Colors.black.withValues(alpha: 0.28),
      9,
      true,
    );

    final fillPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = fillColor;
    canvas.drawPath(fullPinPath, fillPaint);

    final strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size * 0.03
      ..color = Colors.white.withValues(alpha: 0.85);
    canvas.drawPath(fullPinPath, strokePaint);

    final centerCorePaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Colors.white;
    canvas.drawCircle(center, radius * 0.52, centerCorePaint);

    _drawMarkerSymbol(
      canvas: canvas,
      center: center,
      radius: radius,
      kind: kind,
      color: fillColor,
    );

    final picture = recorder.endRecording();
    final image = await picture.toImage(size.toInt(), size.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    if (byteData == null) {
      throw StateError('Failed to create map marker icon.');
    }

    return byteData;
  }

  static void _drawMarkerSymbol({
    required Canvas canvas,
    required Offset center,
    required double radius,
    required AppMapMarkerKind kind,
    required Color color,
  }) {
    switch (kind) {
      case AppMapMarkerKind.currentLocation:
        final outer = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 0.2
          ..color = color.withValues(alpha: 0.65);
        canvas.drawCircle(center, radius * 0.24, outer);
        final inner = Paint()
          ..style = PaintingStyle.fill
          ..color = color;
        canvas.drawCircle(center, radius * 0.12, inner);
        break;
      case AppMapMarkerKind.destination:
        final symbolPaint = Paint()
          ..style = PaintingStyle.fill
          ..color = color;
        final diamond = Path()
          ..moveTo(center.dx, center.dy - radius * 0.24)
          ..lineTo(center.dx + radius * 0.24, center.dy)
          ..lineTo(center.dx, center.dy + radius * 0.24)
          ..lineTo(center.dx - radius * 0.24, center.dy)
          ..close();
        canvas.drawPath(diamond, symbolPaint);
        break;
      case AppMapMarkerKind.connectPoint:
        final linePaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 0.16
          ..strokeCap = StrokeCap.round
          ..color = color;
        canvas.drawLine(
          Offset(center.dx - radius * 0.24, center.dy),
          Offset(center.dx + radius * 0.24, center.dy),
          linePaint,
        );
        canvas.drawLine(
          Offset(center.dx, center.dy - radius * 0.24),
          Offset(center.dx, center.dy + radius * 0.24),
          linePaint,
        );
        final ringPaint = Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = radius * 0.08
          ..color = color.withValues(alpha: 0.6);
        canvas.drawCircle(center, radius * 0.36, ringPaint);
        break;
    }
  }

  static Color _markerColor(AppMapMarkerKind kind) {
    switch (kind) {
      case AppMapMarkerKind.currentLocation:
        return const Color(0xFF0F8A84);
      case AppMapMarkerKind.destination:
        return const Color(0xFFF08F43);
      case AppMapMarkerKind.connectPoint:
        return const Color(0xFF1B7D62);
    }
  }
}
