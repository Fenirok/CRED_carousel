/*

* THIS CODE IS JUST THE PROTOTYPE OF FINAL CAROUSEL SCREEN

 */

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';
import 'package:cred_carousel/view/widgets/card_items.dart';
import 'package:cred_carousel/viewmodel/provider/carousel_provider.dart';

class CarouselScreen extends StatefulWidget {
  const CarouselScreen({super.key});

  @override
  State<CarouselScreen> createState() => _CarouselScreenState();
}

class _CarouselScreenState extends State<CarouselScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  bool _isSwipingDown = false;
  double _dragOffset = 0.0;
  bool _isDragging = false;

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

    Future.microtask(() {
      context.read<CarouselProvider>().loadSection();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onVerticalDragUpdate(DragUpdateDetails details, List<CarouselCardItem> items) {
    setState(() {
      _isDragging = true;
      // Capture the raw movement
      _dragOffset -= details.primaryDelta!;

      // Bi-directional detection
      if (_dragOffset < -10 && !_isSwipingDown && _controller.value == 0) {
        _isSwipingDown = true;
        final last = items.removeLast();
        items.insert(0, last);
        _dragOffset = 250;
      }
    });
  }

  void _onVerticalDragEnd(DragEndDetails details, List<CarouselCardItem> items) {
    _isDragging = false;
    final velocity = details.primaryVelocity ?? 0;


    double progress = (_dragOffset / 250).clamp(0.0, 1.0);
    _controller.value = progress;

    if (progress > 0.4 || velocity < -400) {
      _controller.forward().whenComplete(() {
        setState(() {
          _dragOffset = 0.0;
          _controller.reset();
          final top = items.removeAt(0);
          items.add(top);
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
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Carousel'), centerTitle: true, elevation: 0, backgroundColor: Colors.white),
      body: SafeArea(
        child: Consumer<CarouselProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) return const Center(child: CircularProgressIndicator());
            final section = provider.section;
            if (section == null) return const Center(child: Text('Error'));

            final items = section.items;

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text('${section.title} (${section.billsCount})', style: const TextStyle(fontWeight: FontWeight.bold)),
                    const Text('view all >', style: TextStyle(color: Colors.grey)),
                  ]),
                  const SizedBox(height: 20),
                  Expanded(
                    child: GestureDetector(
                      onVerticalDragUpdate: (d) => _onVerticalDragUpdate(d, items),
                      onVerticalDragEnd: (d) => _onVerticalDragEnd(d, items),

                      child: AnimatedBuilder(
                        animation: _animation,
                        builder: (_, __) {
                          final double rawT = _isDragging
                              ? (_dragOffset / 250).clamp(0.0, 1.0)
                              : _animation.value;

                          final double t = rawT.clamp(0.0, 1.0);

                          const double stackGap = 10.0; // Tighter gap for a more "solid" stack feel
                          const double tuckY = 95.0;

                          final widgets = items.asMap().entries.where((e) => e.key < 4).map((entry) {
                            final int index = entry.key;
                            final item = entry.value;

                            double y = 0, z = 0, rotateX = 0, opacity = 1.0, scale = 1.0;

                            if (index == 0) {

                              double moveDown = Curves.easeInOutCubic.transform(t);
                              double recedeBack = Curves.easeInQuint.transform(t);

                              y = moveDown * (tuckY + (2 * stackGap));
                              z = recedeBack * -200; // Moves back deep into the stack
                              rotateX = moveDown * -0.35;

                              if (t > 0.8) opacity = 1.0 - ((t - 0.8) * 5);
                            } else {
                              double easedT = Curves.easeOutCubic.transform(t);

                              double startY = tuckY + ((index - 1) * stackGap);
                              double endY = (index == 1) ? 0 : tuckY + ((index - 2) * stackGap);
                              y = startY - (easedT * (startY - endY));

                              double startZ = -10.0 * index;
                              double endZ = -10.0 * (index - 1);
                              z = startZ + (easedT * (endZ - startZ));

                              if (index == 1) {
                                rotateX = -0.08 * (1 - easedT);
                              }
                            }

                            scale = (1.0 + (z / 300)).clamp(0.90, 1.0);

                            return Positioned(
                              key: ValueKey(item.hashCode),
                              top: y,
                              left: 0,
                              right: 0,
                              child: Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.identity()
                                  ..setEntry(3, 2, 0.0012)
                                  ..translate(0.0, 0.0, z)
                                  ..rotateX(rotateX)
                                  ..scale(scale, scale * 0.98),
                                  child: Opacity(
                                  opacity: opacity.clamp(0.0, 1.0),
                                  child: CardItems(item: item),
                                ),
                              ),
                            );
                          }).toList();


                          final stack = List<Widget>.from(widgets.reversed);
                          if (t > 0.10 && stack.length > 1) {
                            final flyingCard = stack.removeLast();
                            stack.insert(0, flyingCard);
                          }

                          return Stack(clipBehavior: Clip.none, children: stack);
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}