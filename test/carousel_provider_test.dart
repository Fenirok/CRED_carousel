import 'package:flutter_test/flutter_test.dart';
import 'package:cred_carousel/viewmodel/provider/carousel_provider.dart';
import 'package:cred_carousel/DataModel/models/carousel_section.dart';
import 'package:cred_carousel/DataModel/models/card_animation_model.dart';

import '../test/mocks/mock_carousel_repository.dart';

void main() {
  test('loadSection sets section and stops loading', () async {
    // fake section data
    final fakeSection = CarouselSection(
      title: 'Test Section',
      billsCount: '2',
      autoScrollEnabled: false,
      orientation: 'vertical',
      animationConfig: CardsAnimationModel.fromJson({}),
      items: [],
    );

    // fake repository
    final repository = MockCarouselRepository(
      sectionToReturn: fakeSection,
    );

    final provider = CarouselProvider(repository);

    // before loading
    expect(provider.isLoading, false);
    expect(provider.section, null);

    // load data
    await provider.loadSection(useMock1: true, useMock2: false);

    // after loading
    expect(provider.isLoading, false);
    expect(provider.section, isNotNull);
    expect(provider.section!.title, 'Test Section');
  });

  test('loadSection sets error when repository fails', () async {
    final fakeSection = CarouselSection(
      title: '',
      billsCount: '',
      autoScrollEnabled: false,
      orientation: '',
      animationConfig: CardsAnimationModel.fromJson({}),
      items: [],
    );

    final repository = MockCarouselRepository(
      sectionToReturn: fakeSection,
      shouldThrow: true,
    );

    final provider = CarouselProvider(repository);

    await provider.loadSection(useMock1: true, useMock2: false);

    expect(provider.isLoading, false);
    expect(provider.error, isNotNull);
  });
}
