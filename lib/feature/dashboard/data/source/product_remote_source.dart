import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:technical_test/feature/dashboard/data/model/product_model.dart';

abstract class ProductRemoteSource {
  Future<List<ProductModel>> getProducts();
}

class ProductRemoteSourceImpl extends ProductRemoteSource {
  @override
  Future<List<ProductModel>> getProducts() async {
    try {
      final response = await http.get(
        Uri.parse('https://dummyjson.com/products'),
      );
      if (response.statusCode == 200) {
        //decode data
        final jsonResponse = jsonDecode(response.body);
        print(jsonResponse);
        List<ProductModel> finalData = (jsonResponse['products'] as List)
            .map((data) => ProductModel.fromJson(data))
            .toList();
        return finalData;
      } else {
        return [];
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
