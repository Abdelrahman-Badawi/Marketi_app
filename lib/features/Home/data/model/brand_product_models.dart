import 'dart:convert';

BrandsProductModels brandsProductModelsFromJson(String str) =>
    BrandsProductModels.fromJson(json.decode(str));

String brandsProductModelsToJson(BrandsProductModels data) =>
    json.encode(data.toJson());

class BrandsProductModels {
  List<BrandElement>? list;

  BrandsProductModels({this.list});

  factory BrandsProductModels.fromJson(Map<String, dynamic> json) =>
      BrandsProductModels(
        list: json["list"] == null
            ? []
            : List<BrandElement>.from(
                json["list"]!.map((x) => BrandElement.fromJson(x)),
              ),
      );

  Map<String, dynamic> toJson() => {
    "list": list == null
        ? []
        : List<dynamic>.from(list!.map((x) => x.toJson())),
  };
}

class BrandElement {
  String? name;
  String? emoji;

  BrandElement({this.name, this.emoji});

  factory BrandElement.fromJson(Map<String, dynamic> json) =>
      BrandElement(name: json["name"], emoji: json["emoji"]);

  Map<String, dynamic> toJson() => {"name": name, "emoji": emoji};
}
