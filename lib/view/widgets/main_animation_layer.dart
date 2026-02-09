import 'package:flutter/material.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';
import 'package:cred_carousel/view/widgets/carousel_stack.dart';

class MainAnimatedStackLayer extends StatefulWidget {
  final List<CarouselCardItem> items;

  const MainAnimatedStackLayer({super.key, required this.items});

  @override
  State<MainAnimatedStackLayer> createState() => _MainAnimatedStackLayerState();
}

class _MainAnimatedStackLayerState extends State<MainAnimatedStackLayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  bool _isSwipingDown = false;
  bool _isDragging = false;
  double _dragOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
      reverseCurve: Curves.easeInCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    setState(() {
      _isDragging = true;
      _dragOffset -= details.primaryDelta!;

      if (_dragOffset < -10 && !_isSwipingDown && _controller.value == 0) {
        _isSwipingDown = true;
        final last = widget.items.removeLast();
        widget.items.insert(0, last);
        _dragOffset = 250;
      }
    });
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    _isDragging = false;
    final velocity = details.primaryVelocity ?? 0;

    final progress = (_dragOffset / 250).clamp(0.0, 1.0);
    _controller.value = progress;

    if (progress > 0.4 || velocity < -400) {
      _controller.forward().whenComplete(() {
        setState(() {
          _dragOffset = 0.0;
          _controller.reset();
          final top = widget.items.removeAt(0);
          widget.items.add(top);
          _isSwipingDown = false;
        });
      });
    } else {
      _controller.reverse().whenComplete(() {
        setState(() {
          _dragOffset = 0.0;
          _isSwipingDown = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onVerticalDragUpdate: _onVerticalDragUpdate,
      onVerticalDragEnd: _onVerticalDragEnd,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (_, __) {
          final rawT = _isDragging
              ? (_dragOffset / 250).clamp(0.0, 1.0)
              : _animation.value;

          return CarouselStack(
            items: widget.items,
            t: rawT.clamp(0.0, 1.0),
            isDragging: _isDragging,
          );
        },
      ),
    );
  }
}

