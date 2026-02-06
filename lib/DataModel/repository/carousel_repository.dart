import 'package:cred_carousel/DataModel/api_service/carousel_api.dart';
import 'package:cred_carousel/DataModel/models/carousel_section.dart';

class CarouselDataRepository{
  late CarouselApiService apiService;
  CarouselDataRepository(this.apiService);

  Future<CarouselSection> fetchSection(String url) async{
    final json = await apiService.fetchJsonData(url);
    return CarouselSection.fromJson(json);
  }
}