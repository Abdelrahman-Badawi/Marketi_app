
import 'dart:convert';

ResetPasswordResponseModels resetPasswordResponseModelsFromJson(String str) => ResetPasswordResponseModels.fromJson(json.decode(str));

String resetPasswordResponseModelsToJson(ResetPasswordResponseModels data) => json.encode(data.toJson());

class ResetPasswordResponseModels {
    String? message;

    ResetPasswordResponseModels({
        this.message,
    });

    factory ResetPasswordResponseModels.fromJson(Map<String, dynamic> json) => ResetPasswordResponseModels(
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "message": message,
    };
}
