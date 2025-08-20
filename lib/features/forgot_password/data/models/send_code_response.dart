

import 'dart:convert';

SendCodeResponseModel sendCodeResponseModelFromJson(String str) => SendCodeResponseModel.fromJson(json.decode(str));

String sendCodeResponseModelToJson(SendCodeResponseModel data) => json.encode(data.toJson());

class SendCodeResponseModel {
    String? message;

    SendCodeResponseModel({
        this.message,
    });

    factory SendCodeResponseModel.fromJson(Map<String, dynamic> json) => SendCodeResponseModel(
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "message": message,
    };
}
