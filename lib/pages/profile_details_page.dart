import 'package:flutter/material.dart';
import 'package:homework_university/models/profile_model.dart';
import 'package:homework_university/pages/profile_form_page.dart';
import 'package:homework_university/services/profile_list_service.dart';

class ProfileDetailsPage extends StatefulWidget {
  ProfileModel profile;
  ProfileDetailsPage({super.key, required this.profile});

  @override
  State<ProfileDetailsPage> createState() => _ProfileDetailsPageState();
}

class _ProfileDetailsPageState extends State<ProfileDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("تفاصيل الملف الشخصي "),
 actions: [

   
    IconButton(
      icon: Icon(Icons.edit),
      onPressed: () async {
        bool? edited = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (BuildContext context) {
              return ProfileFormPage(profile: widget.profile);
            },
          ),
        );

        if (edited == true) {
          Navigator.pop(context, true); 
        }
      },
    ),

    
    IconButton(
      icon: Icon(Icons.delete),
      onPressed: () async {
        bool? confirm = await showDialog<bool>(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("حذف الملف؟"),
              content: Text(
                "سيتم حذف ${widget.profile.firstName} ${widget.profile.lastName} نهائياً ولا يمكن التراجع عن هذا الإجراء.",
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context, false);
                  },
                  child: Text("إلغاء"),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(context, true);
                  },
                  style: FilledButton.styleFrom(backgroundColor: Colors.red),
                  child: Text("حذف"),
                ),
              ],
            );
          },
        );

        if (confirm == true) {
          bool isDeleted = await deleteProfile(idProfile: widget.profile.id.toString());

          if (isDeleted == true) {
            Navigator.pop(context, true); 
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("فشل الحذف")),
            );
          }
        }
      },
    ),
  ],
      
 
  
      ),

      body: Container(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(
                radius: 75,
                backgroundImage: NetworkImage(widget.profile.image.toString()),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (widget.profile.isAccountVerified == true)
                    const Icon(Icons.check_circle, color: Colors.blue),
                  Text("${widget.profile.firstName}", style: TextStyle(fontSize: 30)),
                  SizedBox(width: 5),
                  Text("${widget.profile.lastName}", style: TextStyle(fontSize: 30)),
                ],
              ),
              SizedBox(height: 10),
              if (widget.profile.isAccountVerified == true)
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    color: const Color.fromARGB(255, 170, 215, 171),
                  ),
                  child: Text(
                    " حساب موّثق ",
                    style: TextStyle(color: Colors.green, fontSize: 20),
                  ),
                ),
              SizedBox(height: 20),
              Card(
                child: Container(
                  alignment: Alignment(0, 0),
                  width: 380,
                  height: 150,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${widget.profile.followers}",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 40,
                          fontWeight: FontWeight(800),
                        ),
                      ),
                      SizedBox(height: 20),
                      Text("متابع"),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              Card(
                child: Container(
                  padding: EdgeInsets.all(15),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${widget.profile.id}", style: TextStyle(fontSize: 20)),
                          Text(" المعرف ", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "${widget.profile.firstName}",
                            style: TextStyle(fontSize: 20),
                          ),
                          Text(" الاسم الأول ", style: TextStyle(fontSize: 20)),
                        ],
                      ),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${widget.profile.lastName}",style: TextStyle(fontSize: 20),),
                          Text(" الاسم الأخير ",style: TextStyle(fontSize: 20),),
                        ],
                      ),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("${widget.profile.followers}",style: TextStyle(fontSize: 20),),
                          Text(" عدد المتابعين ",style: TextStyle(fontSize: 20),),
                        ],
                      ),
                      Divider(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (widget.profile.isAccountVerified == true) Text("موّثق ",style: TextStyle(fontSize: 20),),
                          Text(" حالة التوثيق ",style: TextStyle(fontSize: 20),),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 50,)
            ],
          ),
        ),
      ),
    );
  }
}
