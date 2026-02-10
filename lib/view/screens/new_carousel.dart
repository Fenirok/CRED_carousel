/*

* THIS CODE IS JUST THE FIRST LOOK OF THE CARDS

 */


import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:cred_carousel/DataModel/models/carousel_card_item.dart';
import 'package:cred_carousel/view/widgets/card_items.dart';
// import 'package:cred_carousel/view/widgets/main_list_items.dart';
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
                    child: ListView.builder(
                      physics: BouncingScrollPhysics(),
                      itemCount: 2,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return CardItems(item: items[0]);
                        }

                        final stackedItems = items.sublist(1);
                        final visibleCount = stackedItems.length > 2 ? 3 : stackedItems.length;

                        return Transform.translate(
                          offset: const Offset(0, -18),
                          child: Stack(
                            alignment: Alignment.topCenter,
                            children: List.generate(
                              visibleCount,
                                  (stackIndex) {
                                final reverseIndex = visibleCount - stackIndex - 1;
                                final offsetY = reverseIndex * 18.0;
                                final scale = 1 - (reverseIndex * 0.085);

                                return Transform.translate(
                                  offset: Offset(0, offsetY),
                                  child: Transform.scale(
                                    scale: scale,
                                    alignment: Alignment.topCenter,
                                    child: CardItems(
                                      item: stackedItems[reverseIndex],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );

                        //   Column(
                        //   children: [
                        //     CardItems(item: stackedItems[reverseIndex]),
                        //     Card(
                        //       margin: const EdgeInsets.symmetric(
                        //         horizontal: 5,
                        //         vertical: 10,
                        //       ),
                        //
                        //       child: Container(
                        //         height: 90,
                        //         width: double.infinity,
                        //         padding: EdgeInsets.only(left: 10, right: 10),
                        //         decoration: BoxDecoration(
                        //           borderRadius: BorderRadius.all(
                        //             Radius.circular(10.0),
                        //           ),
                        //           color: Colors.white,
                        //           boxShadow: [
                        //             BoxShadow(
                        //               color: Colors.black.withAlpha(90),
                        //               blurRadius: 10.0,
                        //             ),
                        //           ],
                        //         ),
                        //         child: Row(
                        //           children: [
                        //             ///circle logo widget
                        //             Container(
                        //               height: 45,
                        //               width: 45,
                        //               decoration: BoxDecoration(
                        //                 shape: BoxShape.circle,
                        //                 color: Colors.white,
                        //                 border: Border.all(
                        //                   color: Colors.grey.shade300,
                        //                   width: 1.5,
                        //                 ),
                        //               ),
                        //               child: Center(
                        //                 child: Image.network(
                        //                   items[index]
                        //                       .logoUrl, // or SvgPicture.asset()
                        //                   height: 26,
                        //                   width: 26,
                        //                 ), // Image.asset or SvgPicture
                        //               ),
                        //             ),
                        //
                        //             SizedBox(width: 10),
                        //
                        //             /// title and subtitle widget
                        //             Expanded(
                        //               child: Column(
                        //                 crossAxisAlignment:
                        //                     CrossAxisAlignment.start,
                        //                 mainAxisAlignment: MainAxisAlignment.center,
                        //                 children: [
                        //                   Text(
                        //                     "${items[index].title}",
                        //                     style: TextStyle(
                        //                       fontSize: 14.5,
                        //                       fontWeight: FontWeight.w900,
                        //                       color: Colors.black,
                        //                     ),
                        //                   ),
                        //                   Text(
                        //                     "${items[index].subTitle}",
                        //                     style: TextStyle(
                        //                       fontSize: 12,
                        //                       fontWeight: FontWeight.w700,
                        //                       color: Colors.grey,
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ),
                        //             ),
                        //
                        //
                        //             Expanded(
                        //               child: Column(
                        //                 crossAxisAlignment: CrossAxisAlignment.center,
                        //                 mainAxisAlignment: MainAxisAlignment.center,
                        //                 children: [
                        //                   Container(
                        //                     height: 50,
                        //                     width: 115,
                        //                     decoration: BoxDecoration(
                        //                       borderRadius: BorderRadius.all(
                        //                         Radius.circular(6.0),
                        //                       ),
                        //                       color: Colors.black,
                        //                     ),
                        //                     child: Center(
                        //                       child: Text(
                        //                         "${items[index].primaryCtaTitle}",
                        //                         style: TextStyle(
                        //                           color: Colors.white,
                        //                           fontWeight: FontWeight.bold,
                        //                         ),
                        //                       ),
                        //                     ),
                        //                   ),
                        //                   SizedBox(
                        //                     width: 110,
                        //                     height: 20,
                        //                     child: Center(
                        //                       child: buildFooter(items[index]),
                        //                     ),
                        //                   ),
                        //                 ],
                        //               ),
                        //             ),
                        //           ],
                        //         ),
                        //       ),
                        //     ),
                        //   ],
                        // );
                      },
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


// Widget buildFooter(CarouselCardItem item) {
//   if (item.hasFlipper && item.flipperConfig != null) {
//     final ValueNotifier<bool> animationFinished =
//     ValueNotifier<bool>(false);
//
//     return ValueListenableBuilder<bool>(
//       valueListenable: animationFinished,
//       builder: (context, finished, _) {
//         if (finished) {
//           return Text(
//             item.flipperConfig!.finalText,
//             style: const TextStyle(
//               fontSize: 10,
//               fontWeight: FontWeight.w600,
//               color: Colors.redAccent,
//             ),
//           );
//         }
//         return AnimatedTextKit(
//           animatedTexts: item.flipperConfig!.items
//               .map(
//                 (text) => FadeAnimatedText(
//                   text,
//                   duration: Duration(
//                     milliseconds: item.flipperConfig!.flipDelay,
//                   ),
//                   textStyle: const TextStyle(
//                     fontSize: 8,
//                     fontWeight: FontWeight.w600,
//                     color: Colors.redAccent,
//                   ),
//                 ),
//               )
//               .toList(),
//           totalRepeatCount: item.flipperConfig!.flipCount,
//           isRepeatingAnimation: false,
//           pause: const Duration(milliseconds: 300),
//           onFinished: () {
//             animationFinished.value = true;
//           },
//         );
//       },
//     );
//   }
//
//   if (item.footerText == null || item.footerText!.isEmpty) {
//     return const SizedBox.shrink();
//   }
//
//   return Text(
//     item.footerText!,
//     style: const TextStyle(
//       fontSize: 10,
//       fontWeight: FontWeight.w600,
//       color: Colors.redAccent,
//     ),
//   );
// }
//
