import 'package:meta/meta.dart';
import 'dart:convert';

class ProfileModel {
    final String firstName;
    final String lastName;
    final String followers;
    final bool isAccountVerified;
    final String ? image;
    final String ?id;

    ProfileModel({
        required this.firstName,
        required this.lastName,
        required this.followers,
        required this.isAccountVerified,
         this.image,
         this.id,
    });
    

    ProfileModel copyWith({
        String? firstName,
        String? lastName,
        String? followers,
        bool? isAccountVerified,
        String? image,
        String? id,
    }) => 
        ProfileModel(
            firstName: firstName ?? this.firstName,
            lastName: lastName ?? this.lastName,
            followers: followers ?? this.followers,
            isAccountVerified: isAccountVerified ?? this.isAccountVerified,
            image: image ?? this.image,
            id: id ?? this.id,
        );

    factory ProfileModel.fromJson(String str) => ProfileModel.fromMap(json.decode(str));

    String toJson() => json.encode(toMap());

    factory ProfileModel.fromMap(Map<String, dynamic> json) => ProfileModel(
        firstName: json["first_name"],
        lastName: json["last_name"],
        followers: json["followers"],
        isAccountVerified: json["is_account_verified"],
        image: json["image"],
        id: json["id"],
    );

    Map<String, dynamic> toMap() => {
        "first_name": firstName,
        "last_name": lastName,
        "followers": followers,
        "is_account_verified": isAccountVerified,
        "image": image,
        "id": id,
    };
}
