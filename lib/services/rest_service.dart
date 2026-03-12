import 'dart:convert';
import 'package:http/http.dart' as http;

class RestService {

  Future<List<dynamic>> getTopAnime() async {

    final response = await http.get(
      Uri.parse("https://api.jikan.moe/v4/top/anime")
    );

    if(response.statusCode == 200){

      final data = jsonDecode(response.body);

      return data["data"];

    }else{

      throw Exception("Error cargando anime");

    }

  }

}