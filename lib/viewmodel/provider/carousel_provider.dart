import 'package:cred_carousel/DataModel/models/carousel_section.dart';
import 'package:cred_carousel/DataModel/repository/carousel_repository.dart';
import 'package:cred_carousel/config/app_config.dart';
import 'package:flutter/material.dart';

class CarouselProvider extends ChangeNotifier {
  final CarouselDataRepository repository;

  CarouselProvider(this.repository);

  bool isLoading = false;
  String? error;
  CarouselSection? section;

  Future<void> loadSection({required bool useMock1, required bool useMock2}) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      section = await repository.fetchSection(AppConfig.ApiUrl);
    } catch (e) {
      error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
