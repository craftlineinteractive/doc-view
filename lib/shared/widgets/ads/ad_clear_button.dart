import 'package:flutter/material.dart';

/// Knows where the ads of a page are, so that nothing is drawn over them.
class AdPlaces extends ChangeNotifier {
  final Set<State> _ads = {};

  void add(State ad) => _ads.add(ad);

  void remove(State ad) => _ads.remove(ad);

  /// Something scrolled or changed its size.
  void moved() => notifyListeners();

  /// The ads on the page in the coordinates of [box], with their margins.
  Iterable<Rect> rectsIn(RenderBox box) sync* {
    for (final ad in _ads) {
      final adBox = ad.context.findRenderObject();
      if (adBox is! RenderBox || !adBox.attached || !adBox.hasSize) continue;
      if (adBox.size.isEmpty) continue;
      final corner = box.globalToLocal(adBox.localToGlobal(Offset.zero));
      // A row that the list only keeps alive has no place on the page.
      if (!corner.isFinite) continue;
      yield corner & adBox.size;
    }
  }

  static AdPlaces? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<_AdPlacesScope>()?.places;
}

class _AdPlacesScope extends InheritedWidget {
  final AdPlaces places;

  const _AdPlacesScope({required this.places, required super.child});

  @override
  bool updateShouldNotify(_AdPlacesScope oldWidget) =>
      places != oldWidget.places;
}

/// Lays [button] over the bottom end corner of [child] and keeps it off every
/// ad: an ad that scrolls under the button pushes it up, and where there is no
/// room above the ad the button is hidden until the ad is gone.
class AdClearButton extends StatefulWidget {
  final Widget child;
  final Widget button;

  const AdClearButton({super.key, required this.child, required this.button});

  @override
  State<AdClearButton> createState() => _AdClearButtonState();
}

class _AdClearButtonState extends State<AdClearButton> {
  final AdPlaces _places = AdPlaces();
  final GlobalKey _layer = GlobalKey();

  @override
  void dispose() {
    _places.dispose();
    super.dispose();
  }

  bool _onMoved(Notification notification) {
    if (notification is ScrollNotification ||
        notification is ScrollMetricsNotification ||
        notification is SizeChangedLayoutNotification) {
      _places.moved();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: NotificationListener<Notification>(
            onNotification: _onMoved,
            child: _AdPlacesScope(places: _places, child: widget.child),
          ),
        ),
        Positioned.fill(
          child: Flow(
            key: _layer,
            delegate: _ButtonDelegate(
              places: _places,
              layer: _layer,
              direction: Directionality.of(context),
              insets: MediaQuery.paddingOf(context),
            ),
            children: [widget.button],
          ),
        ),
      ],
    );
  }
}

/// Places the button while painting: by then the list has its new position, so
/// the button never lags behind the ad.
class _ButtonDelegate extends FlowDelegate {
  static const double _side = 16;
  static const double _bottom = 32;
  static const double _top = 8;

  final AdPlaces places;
  final GlobalKey layer;
  final TextDirection direction;
  final EdgeInsets insets;

  _ButtonDelegate({
    required this.places,
    required this.layer,
    required this.direction,
    required this.insets,
  }) : super(repaint: places);

  @override
  BoxConstraints getConstraintsForChild(int i, BoxConstraints constraints) =>
      constraints.loosen();

  @override
  void paintChildren(FlowPaintingContext context) {
    final size = context.getChildSize(0)!;
    final left = direction == TextDirection.rtl
        ? insets.left + _side
        : context.size.width - insets.right - _side - size.width;
    var button = Offset(
          left,
          context.size.height - insets.bottom - _bottom - size.height,
        ) &
        size;

    final box = layer.currentContext!.findRenderObject()! as RenderBox;
    // The lowest ad first: moving above it can meet the next one.
    final ads = places.rectsIn(box).toList()
      ..sort((a, b) => b.top.compareTo(a.top));
    for (final ad in ads) {
      if (button.overlaps(ad)) {
        button = button.translate(0, ad.top - button.bottom);
      }
    }
    if (ads.isNotEmpty && button.top < _top) return;
    context.paintChild(
      0,
      transform: Matrix4.translationValues(button.left, button.top, 0),
    );
  }

  @override
  bool shouldRepaint(_ButtonDelegate oldDelegate) => true;
}
