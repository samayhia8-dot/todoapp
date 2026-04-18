import 'package:dio/dio.dart';
import 'package:todo_app1/features/data/models/proudcet_data_class.dart';

class DioManager {




  static final Dio _dio = Dio();

  static Dio get dio => _dio;

  static String baseUrl = 'https://fakestoreapi.com';

  static Future<List<ProudcetDataClass>?> getProducats() async {
    try {
      final Response response = await dio.get('$baseUrl/products');
      final List products = response.data as List;
      return products
          .map((e) => ProudcetDataClass.fromMap(e as Map<String, dynamic>))
          .toList() as List<ProudcetDataClass>;
    } catch (e) {
      return null;
    }
  }

  

 
}
