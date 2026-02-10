import 'package:flutter_test/flutter_test.dart';
import 'package:cred_carousel/viewmodel/provider/carousel_provider.dart';
import 'package:cred_carousel/DataModel/models/carousel_section.dart';
import 'package:cred_carousel/DataModel/models/card_animation_model.dart';

import 'mocks/mock_carousel_repository.dart';

void main() {
  group('CarouselProvider', () {
    test('loadSection sets section and stops loading', () async {
      // Arrange: fake section
      final fakeSection = CarouselSection(
        title: 'Test Section',
        billsCount: '2',
        autoScrollEnabled: false,
        orientation: 'vertical',
        animationConfig: CardsAnimationModel.fromJson({}),
        items: [],
      );

      // Arrange: fake repository
      final repository = MockCarouselRepository(
        sectionToReturn: fakeSection,
      );

      final provider = CarouselProvider(repository);

      // Initial state
      expect(provider.isLoading, false);
      expect(provider.section, isNull);
      expect(provider.error, isNull);

      // Act
      await provider.loadSection();

      // Assert
      expect(provider.isLoading, false);
      expect(provider.section, isNotNull);
      expect(provider.section!.title, 'Test Section');
      expect(provider.error, isNull);
    });

    test('loadSection sets error when repository throws', () async {
      final repository = MockCarouselRepository(
        shouldThrow: true, sectionToReturn: null,
      );

      final provider = CarouselProvider(repository);

      await provider.loadSection();

      expect(provider.isLoading, false);
      expect(provider.section, isNull);
      expect(provider.error, isNotNull);
    });

  });
}
