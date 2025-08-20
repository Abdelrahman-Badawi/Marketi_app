
import 'dart:convert';

VerifyCodeResponseModels verifyCodeResponseModelsFromJson(String str) => VerifyCodeResponseModels.fromJson(json.decode(str));

String verifyCodeResponseModelsToJson(VerifyCodeResponseModels data) => json.encode(data.toJson());

class VerifyCodeResponseModels {
    String? message;

    VerifyCodeResponseModels({
        this.message,
    });

    factory VerifyCodeResponseModels.fromJson(Map<String, dynamic> json) => VerifyCodeResponseModels(
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "message": message,
    };
}
