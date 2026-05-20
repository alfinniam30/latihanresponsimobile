import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../models/character_model.dart';

class CharacterController extends GetxController {

  var characters = <CharacterModel>[].obs;

  @override
  void onInit() {
    fetchCharacter();
    super.onInit();
  }

  void fetchCharacter() async {

    var response = await http.get(
      Uri.parse(
        "https://potterapi-fedeperin.vercel.app/en/characters",
      ),
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      characters.value =
          data.map((e) => CharacterModel.fromJson(e)).toList();
    }
  }
}