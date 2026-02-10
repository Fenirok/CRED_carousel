import 'package:flutter_test/flutter_test.dart';
import 'package:cred_carousel/DataModel/repository/carousel_repository.dart';
import 'package:cred_carousel/DataModel/models/carousel_section.dart';

import '../test/mocks/mock_api_service.dart';

// void main() {
//   test('fetchSection returns section with cards', () async {
//     final fakeApi = FakeCarouselApiService({
//       "template_properties": {
//         "body": {
//           "title": "UPCOMING BILLS",
//           "bills_count": "2",
//           "auto_scroll_enabled": true,
//           "orientation": "vertical",
//           "cards_animation_config": {}
//         },
//         "child_list": [
//           {
//             "template_properties": {
//               "body": {
//                 "title": "VIL",
//                 "payment_amount": "₹200"
//               }
//             }
//           },
//           {
//             "template_properties": {
//               "body": {
//                 "title": "HDFC",
//                 "payment_amount": "₹45,000"
//               }
//             }
//           }
//         ]
//       }
//     });
//
//     final repository = CarouselDataRepository(fakeApi);
//
//     final section = await repository.fetchSection("any_url");
//
//     expect(section, isA<CarouselSection>());
//     expect(section.items.length, 2);
//   });
// }

void main() {
  test('fetchSection returns section with cards', () async {
    final Map<String, dynamic> fakeResponse = {
      "template_properties": {
        "body": {
          "title": "UPCOMING BILLS",
          "bills_count": "2",
          "auto_scroll_enabled": true,
          "orientation": "vertical",
          "cards_animation_config": {}
        },
        "child_list": [
          {
            "template_properties": {
              "body": {
                "title": "VIL",
                "payment_amount": "₹200"
              }
            }
          },
          {
            "template_properties": {
              "body": {
                "title": "HDFC",
                "payment_amount": "₹45,000"
              }
            }
          }
        ]
      }
    };

    final fakeApi = MockApiService(fakeResponse);
    final repository = CarouselDataRepository(fakeApi);

    final section = await repository.fetchSection("any_url");

    expect(section, isA<CarouselSection>());
    expect(section.items.length, 2);
  });
}
