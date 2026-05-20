import 'package:flutter/material.dart';

import '../models/character_model.dart';

class DetailCharacterView extends StatelessWidget {

  final CharacterModel character;

  const DetailCharacterView({
    super.key,
    required this.character,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(character.fullName ?? ""),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Image.network(
              character.image ?? "",
              height: 250,
            ),

            const SizedBox(height: 20),

            Text(
              "Full Name : ${character.fullName}",
            ),

            Text(
              "Nickname : ${character.nickname}",
            ),

            Text(
              "House : ${character.hogwartsHouse}",
            ),

            Text(
              "Actor : ${character.interpretedBy}",
            ),
          ],
        ),
      ),
    );
  }
}