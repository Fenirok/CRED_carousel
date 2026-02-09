import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';
import 'package:cred_carousel/view/widgets/card_items.dart';
import 'package:cred_carousel/view/widgets/main_list_items.dart';
import 'package:cred_carousel/viewmodel/provider/carousel_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CarouselScreen extends StatefulWidget {
  const CarouselScreen({super.key});

  @override
  State<CarouselScreen> createState() => _CarouselScreenState();
}

class _CarouselScreenState extends State<CarouselScreen> {
  ScrollController controller = ScrollController();

  double topContainer = 0;

  void initState() {
    super.initState();
    controller.addListener(() {
      double value = controller.offset / 119;

      setState(() {
        topContainer = value;
      });
    });
    Future.microtask(() {
      context.read<CarouselProvider>().loadSection();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text("Carousel"),
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
      ),
      body: SafeArea(
        child: Consumer<CarouselProvider>(
          builder: (context, provider, _) {
            if (provider.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.error != null) {
              return Center(child: Text(provider.error!));
            }
            if (provider.section == null) {
              return Center(child: Text("error")); // or empty state
            }
            final section = provider.section!;
            final List<CarouselCardItem> items = section.items;
            bool isTwoorless = items.length <= 2;
            final visibleCount = items.length > 2 ? 3 : items.length;
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 20),
              height: double.infinity,
              width: double.infinity,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("${section.title} (${section.billsCount})"),

                      Text("view All"),
                    ],
                  ),
                  SizedBox(height: 20),
                  // Expanded(
                  //   child: MainListItems(items: section.items),
                  // ),
                  Expanded(
                    child: ListWheelScrollView(
                      controller: controller,

                      itemExtent: 120,
                      perspective: 0.005,
                      children:
                        List.generate(
                            items.length,
                                (stackIndex) {
                              final reverseIndex = items.length - stackIndex - 1;
                              final offsetY = reverseIndex * 18.0;
                              final scale = 1 - (reverseIndex * 0.085);

                              return Transform.translate(
                                offset: Offset(0, offsetY),
                                child: Transform.scale(
                                  scale: scale,
                                  alignment: Alignment.topCenter,
                                  child: CardItems(
                                    item: items[reverseIndex],
                                  ),
                                ),
                              );
                            },
                          ),
                    ),
                  ),

                  // Expanded(
                  //   child: Transform.translate(
                  //     offset: const Offset(0, -18),
                  //     child: Stack(
                  //       alignment: Alignment.topCenter,
                  //       children: List.generate(
                  //         visibleCount,
                  //             (index) {
                  //           final reverseIndex = visibleCount - index - 1;
                  //           final offsetY = reverseIndex * 18.0;
                  //           final scale = 1 - (reverseIndex * 0.085);
                  //
                  //           return Transform.translate(
                  //             offset: Offset(0, offsetY),
                  //             child: Transform.scale(
                  //               scale: scale,
                  //               alignment: Alignment.topCenter,
                  //               child: CardItems(
                  //                 item: items[reverseIndex],
                  //               ),
                  //             ),
                  //           );
                  //         },
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
