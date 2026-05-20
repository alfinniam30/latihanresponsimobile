import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/character_controller.dart';
import 'detail_character_view.dart';
import 'spells_view.dart';

class CharacterView extends StatelessWidget {
  CharacterView({super.key});

  final CharacterController controller =
      Get.put(CharacterController());

  final AuthController authController =
      Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Characters"),
        actions: [

          IconButton(
            onPressed: () {
              Get.to(() => SpellsView());
            },
            icon: const Icon(Icons.auto_fix_high),
          ),

          IconButton(
            onPressed: () {
              authController.logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Obx(() {

        return ListView.builder(
          itemCount: controller.characters.length,
          itemBuilder: (context, index) {

            var character =
                controller.characters[index];

            return ListTile(
              leading: Image.network(
                character.image ?? "",
                width: 50,
                errorBuilder:
                    (context, error, stackTrace) {
                  return const Icon(Icons.person);
                },
              ),
              title: Text(
                character.fullName ?? "",
              ),
              subtitle: Text(
                character.nickname ?? "",
              ),
              onTap: () {
                Get.to(
                  () => DetailCharacterView(
                    character: character,
                  ),
                );
              },
            );
          },
        );
      }),
    );
  }
}