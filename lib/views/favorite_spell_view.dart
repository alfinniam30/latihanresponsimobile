import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/spell_controller.dart';

class FavoriteSpellView extends StatelessWidget {
  FavoriteSpellView({super.key});

  final SpellController controller =
      Get.find<SpellController>();

  @override
  Widget build(BuildContext context) {

    return GetBuilder<SpellController>(
      builder: (_) {

        var favorites =
            controller.getFavorites();

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              "Favorite Spell",
            ),
          ),

          body: favorites.isEmpty
              ? const Center(
                  child: Text(
                    "Belum ada favorite",
                  ),
                )
              : ListView.builder(
                  itemCount: favorites.length,
                  itemBuilder: (context, index) {

                    var spell = favorites[index];

                    return Card(
                      child: ListTile(

                        title: Text(
                          spell['spell'],
                        ),

                        subtitle: Text(
                          spell['use'],
                        ),

                        trailing: IconButton(
                          onPressed: () {

                            controller.deleteFavorite(
                              spell['spell'],
                            );
                          },

                          icon: const Icon(
                            Icons.delete,
                            color: Colors.red,
                          ),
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