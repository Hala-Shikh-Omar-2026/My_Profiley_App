import 'package:flutter/material.dart';
import 'package:homework_university/models/profile_model.dart';
import 'package:homework_university/pages/profile_details_page.dart';
import 'package:homework_university/pages/profile_form_page.dart';
import 'package:homework_university/services/profile_list_service.dart';

class ProfileListPage extends StatefulWidget {
  const ProfileListPage({super.key});

  @override
  State<ProfileListPage> createState() => _ProfileListPageState();
}

class _ProfileListPageState extends State<ProfileListPage> {
   ProfileModel ? profile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Container(
          alignment: Alignment.centerRight,
          child: const Text(
            "الملفات الشخصية",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
        ),
        leading: const Icon(Icons.search, color: Colors.white),
        actions: const [
          SizedBox(width: 10),
          Icon(Icons.arrow_forward, color: Colors.white),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: FutureBuilder<List<ProfileModel>?>(
              future: get(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.lightBlue),
                  );
                }

                if (snapshot.hasError || !snapshot.hasData) {
                  return const Center(
                    child: Text(
                      "failed to fetch data, the server is sleeping...",
                    ),
                  );
                }

                final profiles = snapshot.data!;
                profiles.sort((a, b) => int.parse(b.followers).compareTo(int.parse(a.followers)));

                return RefreshIndicator(
                  onRefresh: () async {
                    setState(() {});
                    await get();
                  },
                  child: ListView.builder(
                    itemCount: profiles.length,
                    itemBuilder: (context, index) {
                      final ProfileModel profile = profiles[index];

                      return Dismissible(
                        key: Key(profile.id.toString()),
                        direction: DismissDirection.endToStart,
                        onDismissed: (direction) {
                          setState(() {});
                        },


                        background: Container(
                          color: Colors.blue,
                          alignment: Alignment.centerLeft,
                          padding: EdgeInsets.only(left: 20),
                          child: Icon(Icons.delete, color: Colors.white),
                        ),

                        confirmDismiss: (direction) async {
                          bool? confirm = await showDialog<bool>(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: Text("حذف الملف؟"),
                                content: Text(
                                  "سيتم حذف ${profile.firstName} ${profile.lastName} نهائياً ولا يمكن التراجع عن هذا الإجراء.",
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
                                    style: FilledButton.styleFrom(
                                      backgroundColor: Colors.red,
                                    ),
                                    child: Text("حذف"),
                                  ),
                                ],
                              );
                            },
                          );

                          if (confirm == true) {
                            bool isDeleted = await deleteProfile(
                              idProfile: profile.id.toString(),
                            );
                            if (isDeleted == true) {
                              return true;
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("فشل الحذف")),
                              );
                              return false;
                            }
                          }
                          return false;
                        },

                        child: Card(
                          child: ListTile(
                            onTap: () async {
                              bool? changed = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return ProfileDetailsPage(profile: profile);
                                  },
                                ),
                              );

                              if (changed == true) {
                                setState(() {});
                              }
                            },
                            leading: CircleAvatar(
                              radius: 25,
                              backgroundImage:
                                  (profile.image != null && profile.image != "")
                                  ? NetworkImage(profile.image!)
                                  : null,
                              child:
                                  (profile.image == null || profile.image == "")
                                  ? Text(profile.firstName[0])
                                  : null,
                            ),
                            title: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    profile.firstName.toString(),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    profile.lastName.toString(),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: 10),
                                if (profile.isAccountVerified == true)
                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.blue,
                                    size: 15,
                                  ),
                              ],
                            ),
                            subtitle: Text(profile.followers.toString()),
                            trailing: const Icon(Icons.arrow_back_ios),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
          FilledButton(
            onPressed: () async {
              bool? added = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (BuildContext context) {
                    return ProfileFormPage(profile: profile);
                  },
                ),
              );
              if (added == true) setState() {}
            },
            style: FilledButton.styleFrom(backgroundColor: Colors.blue),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [Text("إضافة"), SizedBox(width: 5), Icon(Icons.add)],
            ),
          ),
        ],
      ),
    );
  }
}
