import 'dart:convert';

CategoryProductModels categoryProductModelsFromJson(String str) => CategoryProductModels.fromJson(json.decode(str));

String categoryProductModelsToJson(CategoryProductModels data) => json.encode(data.toJson());

class CategoryProductModels {
    List<ListElement>? list;

    CategoryProductModels({
        this.list,
    });

    factory CategoryProductModels.fromJson(Map<String, dynamic> json) => CategoryProductModels(
        list: json["list"] == null ? [] : List<ListElement>.from(json["list"]!.map((x) => ListElement.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "list": list == null ? [] : List<dynamic>.from(list!.map((x) => x.toJson())),
    };
}

class ListElement {
    String? slug;
    String? name;
    String? url;
    String? image;

    ListElement({
        this.slug,
        this.name,
        this.url,
        this.image,
    });

    factory ListElement.fromJson(Map<String, dynamic> json) => ListElement(
        slug: json["slug"],
        name: json["name"],
        url: json["url"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "slug": slug,
        "name": name,
        "url": url,
        "image": image,
    };
}
