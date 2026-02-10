import 'package:cred_carousel/view/widgets/main_animation_layer.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cred_carousel/viewmodel/provider/carousel_provider.dart';

class CarouselScreen extends StatefulWidget {
  const CarouselScreen({super.key});

  @override
  State<CarouselScreen> createState() => _CarouselScreenState();
}

class _CarouselScreenState extends State<CarouselScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CarouselProvider>().loadSection();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Carousel'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Consumer<CarouselProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            final section = provider.section;
            if (section == null) {
              return const Center(child: Text('Error'));
            }

            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _Header(section: section),
                  const SizedBox(height: 20),
                  Expanded(
                    child: MainAnimatedStackLayer(
                      items: section.items,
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

class _Header extends StatelessWidget {
  final dynamic section;
  const _Header({required this.section});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '${section.title} (${section.billsCount})',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        const Text('view all >', style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
