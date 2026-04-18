import 'dart:convert';


class ProudcetDataClass {
  final String id;
  final String name;
  final double price;

  ProudcetDataClass({
    required this.id,
    required this.name,
    required this.price,
  });

  // factory ProudcetDataClass.fromJson(Map<String, dynamic> json) {
  //   return ProudcetDataClass(
  //     id: json['id'],
  //     name: json['name'],
  //     price: json['price'].toDouble(),
  //   );
  // }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
    };
  }

  static fromMap(Map<String, dynamic> e) {}

}