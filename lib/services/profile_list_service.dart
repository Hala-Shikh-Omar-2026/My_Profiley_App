import 'package:dio/dio.dart';
import 'package:homework_university/models/profile_model.dart';

Future<List<ProfileModel>?> get()async{
  Dio dio =Dio();
  try {
    Response response=await dio .get("https://6b06c92557fa1297bb56291e.mockapi.io/profiles");
    if(response.statusCode==200){
    List <ProfileModel> profiles=[];
    for(int i =0;i<response.data.length;i++){
        ProfileModel profile=ProfileModel.fromMap(response.data[i]);
        profiles.add(profile);
    }
    return profiles;}
    else 
    return null;

  } catch (e) {
print(e);
return null;

  }
}
Future<ProfileModel?> getProfile({required int idprofile})async{
  Dio dio =Dio();
  try {
    Response response=await dio .get("https://6b06c92557fa1297bb56291e.mockapi.io/profiles/$idprofile");
    if(response.statusCode==200){
        ProfileModel profile=ProfileModel.fromMap(response.data);
    
    return profile;}
    else 
    return null;

  } catch (e) {
print(e);
return null;

  }
}
Future<bool> createProfile({required ProfileModel newProfile})async{
  Dio dio =Dio();
  try {
    Response response=await dio .post("https://6b06c92557fa1297bb56291e.mockapi.io/profiles",
    data: newProfile.toMap());
    if(response.statusCode==201){
    
    return true;}
    else 
    return false;

  } catch (e) {
print(e);
return false;

  }
}
Future<bool> updateProfile({required ProfileModel updateProfile})async{
  Dio dio =Dio();
  try {
    Response response=await dio .put("https://6b06c92557fa1297bb56291e.mockapi.io/profiles/${updateProfile.id}",
    data: updateProfile.toMap());
    if(response.statusCode==200){
    
    return true;}
    else 
    return false;

  } catch (e) {
print(e);
return false;

  }
}
Future<bool> deleteProfile({required String idProfile})async{
  Dio dio =Dio();
  try {
    Response response=await dio .delete("https://6b06c92557fa1297bb56291e.mockapi.io/profiles/$idProfile",
   );
    if(response.statusCode==200){
    
    return true;}
    else 
    return false;

  } catch (e) {
print(e);
return false;

  }
}
