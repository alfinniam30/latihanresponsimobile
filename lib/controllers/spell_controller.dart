import 'dart:convert';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:http/http.dart' as http;

import '../models/spell_model.dart';

class SpellController extends GetxController {

  var spells = <SpellModel>[].obs;

  final box = Hive.box("favorite_spells");

  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  @override
  void onInit() {
    super.onInit();

    fetchSpell();
    initNotification();
  }

  void initNotification() async {

    const AndroidInitializationSettings android =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const InitializationSettings settings =
        InitializationSettings(android: android);

    await flutterLocalNotificationsPlugin.initialize(settings);
  }

  void fetchSpell() async {

    try {

      var response = await http.get(
        Uri.parse(
          "https://potterapi-fedeperin.vercel.app/en/spells",
        ),
      );

      print(response.body);

      if (response.statusCode == 200) {

        List data = jsonDecode(response.body);

        spells.value = data
            .map((e) => SpellModel.fromJson(e))
            .toList();

        update();

      } else {

        Get.snackbar(
          "Error",
          "Gagal load spell",
        );
      }

    } catch (e) {

      print(e);

      Get.snackbar(
        "Error",
        e.toString(),
      );
    }
  }

  bool isFavorite(String spell) {
    return box.containsKey(spell);
  }

  void toggleFavorite(SpellModel spell) {

    if (box.containsKey(spell.spell)) {

      box.delete(spell.spell);

      Get.snackbar(
        "Removed",
        "${spell.spell} dihapus",
      );

    } else {

      box.put(
        spell.spell,
        {
          "spell": spell.spell,
          "use": spell.use,
        },
      );

      Get.snackbar(
        "Favorite",
        "${spell.spell} ditambahkan",
      );
    }

    update();
  }

  List getFavorites() {
    return box.values.toList();
  }

  void deleteFavorite(String key) async {

    box.delete(key);

    const AndroidNotificationDetails android =
        AndroidNotificationDetails(
      'channel_id',
      'channel_name',
      importance: Importance.max,
      priority: Priority.high,
    );

    const NotificationDetails details =
        NotificationDetails(android: android);

    await flutterLocalNotificationsPlugin.show(
      0,
      'Favorite Dihapus',
      '$key berhasil dihapus',
      details,
    );

    update();
  }
}