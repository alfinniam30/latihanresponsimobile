import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/spell_controller.dart';
import 'favorite_spell_view.dart';

class SpellsView extends StatelessWidget {
  SpellsView({super.key});

  final SpellController controller =
      Get.put(SpellController());

  final AuthController authController =
      Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SpellController>(
      builder: (_) {

        return Scaffold(
          appBar: AppBar(
            title: const Text("Spells"),
            actions: [

              IconButton(
                onPressed: () {
                  Get.to(() => FavoriteSpellView());
                },
                icon: const Icon(Icons.favorite),
              ),

              IconButton(
                onPressed: () {
                  authController.logout();
                },
                icon: const Icon(Icons.logout),
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: controller.spells.length,
            itemBuilder: (context, index) {

              var spell =
                  controller.spells[index];

              return ListTile(
                title: Text(
                  spell.spell ?? "",
                ),
                subtitle: Text(
                  spell.use ?? "",
                ),
                trailing: IconButton(
                  onPressed: () {
                    controller.toggleFavorite(spell);
                  },
                  icon: Icon(
                    controller.isFavorite(
                      spell.spell ?? "",
                    )
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.red,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}