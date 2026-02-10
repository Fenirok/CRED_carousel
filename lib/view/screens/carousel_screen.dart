import 'package:flutter_test/flutter_test.dart';
import 'package:cred_carousel/viewmodel/provider/carousel_provider.dart';

void main() {
  test('loadSection sets section and stops loading', () async {
    final provider = CarouselProvider();

    expect(provider.isLoading, false);

    await provider.loadSection(useMock1: true, useMock2: false);

    expect(provider.isLoading, false);
    expect(provider.section, isNotNull);
    expect(provider.section!.items.isNotEmpty, true);
  });
}
