import '../../../core/network/network_caller.dart';
import '../../../core/network/api_endpoints.dart';
import '../model/home_model.dart';
import 'package:get/get.dart';

class HomeService {
  final NetworkCaller networkCaller = Get.find<NetworkCaller>();

  Future<List<HomeModel>> fetchPosts(int page, int limit) async {
    try {
      final response = await networkCaller.getRequest(
        '${ApiEndpoints.posts}?_page=$page&_limit=$limit',
        showLoading: false,
        showErrorMessage: false,
      );

      if (response.isSuccess) {
        List<dynamic> data = response.responseData;
        return data.map((json) => HomeModel.fromJson(json)).toList();
      } else {
        throw Exception(
          response.errorMessage.isNotEmpty
              ? response.errorMessage
              : 'API Request Failed',
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
