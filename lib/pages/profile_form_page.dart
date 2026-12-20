import 'package:flutter/material.dart';
import 'package:homework_university/models/profile_model.dart';
import 'package:homework_university/services/profile_list_service.dart';

class ProfileFormPage extends StatefulWidget {
  ProfileModel ?profile;
  ProfileFormPage({super.key, this.profile});

  @override
  State<ProfileFormPage> createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  TextEditingController firstName = TextEditingController();

  TextEditingController lastName = TextEditingController();

  TextEditingController numberFllorwers = TextEditingController();

  GlobalKey<FormState> scaffoldKey = GlobalKey();

  bool stuts = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("  ملف جديد   ", style: TextStyle(fontSize: 30)),
        backgroundColor: Colors.blue,
      ),
      body: Form(
        key: scaffoldKey,
        child: Container(
          padding: EdgeInsets.all(30),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text("الاسم الأول *", style: TextStyle(fontSize: 20)),
                SizedBox(height: 15),
                TextFormField(
                  controller: firstName,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "هذا الحقل مطلوب";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Text("الاسم الأخير *", style: TextStyle(fontSize: 20)),
                SizedBox(height: 15),
                TextFormField(
                  controller: lastName,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "هذا الحقل مطلوب";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                ),
                SizedBox(height: 15),
                Text(" عدد المتابعين * ", style: TextStyle(fontSize: 20)),
                SizedBox(height: 15),
                TextFormField(
                  controller: numberFllorwers,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "هذا الحقل مطلوب";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 20),
                Card(
                  child: Container(
                    padding: EdgeInsets.all(5),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Switch(
                          value: stuts,
                          onChanged: (value) {
                            setState(() {
                              stuts = value;
                            });
                          },
                          activeColor: Colors.white,
                          activeTrackColor: Colors.blue,
                        ),
                        Text("حساب موّثق ", style: TextStyle(fontSize: 20)),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 140),
                FilledButton(
                  onPressed: () async {
                  
                   if (scaffoldKey.currentState!.validate()) {
      bool isSaved = false;

      if (widget.profile == null) {
       
        isSaved = await createProfile(
          newProfile: ProfileModel(
            firstName: firstName.text,
            lastName: lastName.text,
            followers: numberFllorwers.text,
            isAccountVerified: stuts,
          ),
        );
      } else {
        
        isSaved = await updateProfile(
          updateProfile: ProfileModel(
            id: widget.profile!.id,
            image: widget.profile!.image,
            firstName: firstName.text,
            lastName: lastName.text,
            followers: numberFllorwers.text,
            isAccountVerified: stuts,
          ),
        );
      }

      if (isSaved) {
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("فشل الحفظ")),
        );
      }
    }
  },
                  child: Text("حفظ"),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    fixedSize: Size(322, 50),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
