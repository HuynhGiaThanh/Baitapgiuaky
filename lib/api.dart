// ignore: depend_on_referenced_packages
import 'package:dio/dio.dart';
import 'package:flutter_baigiuaky_nhom5/model/product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    final dio = Dio();
    const url = "https://fakestoreapi.com/products";

    try {
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final List data = response.data;
        return data.map((json) => Product.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print("Lỗi API: $e");
      return [];
    }
  }
}

final api = API();
