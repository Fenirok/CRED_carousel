import 'package:cred_carousel/DataModel/models/carousel_section.dart';
import 'package:cred_carousel/DataModel/repository/carousel_repository.dart';

import '../mocks/mock_api_service.dart';

class MockCarouselRepository extends CarouselDataRepository {
  final CarouselSection? sectionToReturn;
  final bool shouldThrow;

  MockCarouselRepository({
    required this.sectionToReturn,
    this.shouldThrow = false,
  }) : super(
    MockApiService({}),
  );

  @override
  Future<CarouselSection> fetchSection(String url) async {
    if (shouldThrow) {
      throw Exception("Failed to load section");
    }
    return sectionToReturn!;
  }
}
