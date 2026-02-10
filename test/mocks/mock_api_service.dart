import 'dart:convert';

import 'package:cred_carousel/DataModel/api_service/carousel_api.dart';

class MockApiService extends CarouselApiService {
  final Map<String, dynamic> response;

  MockApiService(this.response);

  @override
  Future<Map<String, dynamic>> fetchJsonData(String url) async {
    return jsonDecode(jsonEncode(response)) as Map<String, dynamic>;
  }
}
