class CharacterModel {
  String? fullName;
  String? nickname;
  String? hogwartsHouse;
  String? interpretedBy;
  String? image;

  CharacterModel({
    this.fullName,
    this.nickname,
    this.hogwartsHouse,
    this.interpretedBy,
    this.image,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      fullName: json['fullName'],
      nickname: json['nickname'],
      hogwartsHouse: json['hogwartsHouse'],
      interpretedBy: json['interpretedBy'],
      image: json['image'],
    );
  }
}