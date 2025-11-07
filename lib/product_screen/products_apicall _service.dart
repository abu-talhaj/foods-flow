import 'dart:convert';

import 'package:http/http.dart' as http;

class ProductsApicallService {
  Future<List<dynamic>?> getProducts() async {
    String url = "https://api.zhndev.site/wp-json/base/api/products";

    try {
      http.Response response = await http.get(Uri.parse(url));

      if (response.statusCode == 200 || response.statusCode == 201) {
        var data = jsonDecode(response.body);
        print(response.body);
        return data["data"];
      } else {
        print("Error:${response.body}");
        return null;
      }
    } catch (e) {
      print(e);
      return null;
    }
  }
}

