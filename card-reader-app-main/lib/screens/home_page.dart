//ignore_for_file: prefer_const_constructors, sort_child_properties_last, sized_box_for_whitespace

import 'dart:io';

import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:card_application/data/database/database.dart';
import 'package:card_application/data/database/registeruserDAO.dart';
import 'package:card_application/data/database/userdataDAO.dart';
import 'package:card_application/domain/entity/user_data.dart';
import 'package:card_application/domain/entity/user_images.dart';
import 'package:card_application/domain/entity/user_register.dart';
import 'package:card_application/landing_page.dart';
import 'package:card_application/resources/borders.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/strings.dart';
import 'package:card_application/screens/home_page_content.dart';
import 'package:card_application/screens/home_view_card.dart';
import 'package:card_application/widgets/home_page_widget.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_storage/firebase_storage.dart' as firebase_storage;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/database/userimagesDAO.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  late final List<UserRegistrationModel> users;
  late final List<UserImagesModel> getallimages;
  late final File imageFile;
  bool uploading = false;
  double upprogress = 0.0;
  int? userId;
  late final RegisterUserDAO registerUserDAO;
  late final UserImagesDAO userImagesDAO;
  late final UserDataDAO userDataDAO;
  String username = "";
  String useremail = "";
  int userid = 0;

  firebase_storage.FirebaseStorage staorage =
      firebase_storage.FirebaseStorage.instance;
  final uploadImagereference = FirebaseDatabase.instance.ref().child("Post");
  @override
  void initState() {
    getdatabase();
    _loadUserInfo();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  _loadUserInfo() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    username = (prefs.getString('username') ?? "");
    useremail = (prefs.getString('useremail') ?? "");
    userid = (prefs.getInt('userId') ?? 0);
    setState(() {});
  }

  getdatabase() async {
    final app_database =
        await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    registerUserDAO = app_database.registerUserDAO;
    userImagesDAO = app_database.userImagesDAO;
    userDataDAO = app_database.userDataDAO;
  }

  void onSelected(BuildContext context, int item) {
    switch (item) {
      case 0:
        print('Item 1 selected');
        break;
      case 1:
        print('Item 2 selected');
        break;
      case 2:
        print('Item 3 selected');
        break;
    }
  }

  logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) {
      return LandingPage();
    }),(route)=>false);
  }

  bool _isBusy = false;
  var scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        key: scaffoldKey,
        drawer: Drawer(
          child: Column(children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  SizedBox(
                    height: 120,
                    child: DrawerHeader(
                      margin: EdgeInsets.zero,
                      padding: EdgeInsets.zero,
                      decoration: BoxDecoration(
                        color: CustomColors.primaryColor,
                        borderRadius: CustomBorders.bottomCircularBorderRadius1,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 60,
                            width: 60,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(13),
                                color: CustomColors.primaryColor,
                                boxShadow: [
                                  BoxShadow(
                                      color: Color.fromARGB(255, 58, 57, 57),
                                      blurRadius: 3),
                                ]),
                            child: Center(
                                child: Text(
                              "logo",
                              style: TextStyle(color: Colors.white),
                            )),
                          ),
                          SizedBox(
                            width: 20,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "${username}",
                                style: TextStyle(color: Colors.white),
                              ),
                              Text(
                                "${useremail}",
                                style: TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  _createDrawerItem(
                    icon: Icons.card_membership,
                    text: Strings.premium,
                    onTap: () {},
                  ),
                  _createDrawerItem(
                    icon: Icons.bookmark,
                    text: Strings.bookmark,
                    onTap: () {},
                  ),
                  _createDrawerItem(
                    icon: Icons.settings,
                    text: Strings.settings,
                    onTap: () {},
                  ),
                  _createDrawerItem(
                    icon: Icons.support_agent,
                    text: Strings.support,
                    onTap: () {},
                  ),
                  _createDrawerItem(
                    icon: Icons.star_rate,
                    text: Strings.rate,
                    onTap: () {},
                  ),
                  _createDrawerItem(
                    icon: Icons.share,
                    text: Strings.share,
                    onTap: () {},
                  ),
                  _createDrawerItem(
                    icon: Icons.privacy_tip,
                    text: Strings.policy,
                    onTap: () {},
                  ),
                  _createDrawerItem(
                    icon: Icons.logout,
                    text: "Logout",
                    onTap: () {logout();},
                  ),
                ],
              ),
            ),
            Text(
              Strings.version,
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
            SizedBox(
              height: 10,
            )
          ]),
        ),
        appBar: AppBar(
          iconTheme: IconThemeData(color: Colors.white),
          leading: IconButton(
            onPressed: () {
              scaffoldKey.currentState!.openDrawer();
            },
            icon: CustomDrawerIcon(),
          ),
          backgroundColor: CustomColors.primaryColor,
          title: Text(
            Strings.home_page,
            style: TextStyle(color: CustomColors.white),
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.search,
                color: CustomColors.white,
              ),
              onPressed: () {},
            ),
            PopupMenuButton<int>(
              iconColor: CustomColors.white,
              onSelected: (item) => onSelected(context, item),
              itemBuilder: (context) => [
                PopupMenuItem<int>(
                  value: 0,
                  child: Text('Item 1'),
                ),
                PopupMenuItem<int>(
                  value: 1,
                  child: Text('Item 2'),
                ),
                PopupMenuItem<int>(
                  value: 2,
                  child: Text('Item 3'),
                ),
              ],
            ),
          ],
        ),
        extendBody: true,
        bottomNavigationBar: CurvedNavigationBar(
          index: _selectedIndex,
          color: CustomColors.primaryColor,
          backgroundColor: Colors.white,
          buttonBackgroundColor: Colors.white,
          animationCurve: Curves.ease,
          iconPadding: 0,
          items: [
            CurvedNavigationBarItem(
                child: _selectedIndex == 0
                    ? Icon(
                        Icons.home,
                        color: CustomColors.primaryColor,
                      )
                    : Icon(
                        Icons.home,
                        color: CustomColors.white,
                      ),
                label: "Home",
                labelStyle: TextStyle(color: CustomColors.white)),
            CurvedNavigationBarItem(
                child: _selectedIndex == 1
                    ? Icon(
                        Icons.qr_code,
                        color: CustomColors.primaryColor,
                      )
                    : Icon(
                        Icons.qr_code,
                        color: CustomColors.white,
                      ),
                label: "Scanner",
                labelStyle: TextStyle(color: CustomColors.white)),
            CurvedNavigationBarItem(
                child: _selectedIndex == 2
                    ? Icon(
                        Icons.bookmark,
                        color: CustomColors.primaryColor,
                      )
                    : Icon(
                        Icons.bookmark,
                        color: CustomColors.white,
                      ),
                label: "Bookmark",
                labelStyle: TextStyle(color: CustomColors.white)),
            CurvedNavigationBarItem(
                child: _selectedIndex == 3
                    ? Icon(
                        Icons.group,
                        color: CustomColors.primaryColor,
                      )
                    : Icon(
                        Icons.group,
                        color: CustomColors.white,
                      ),
                label: "Groups",
                labelStyle: TextStyle(color: CustomColors.white)),
          ],
          onTap: (value) {
            _selectedIndex = value;
            print(_selectedIndex);
            setState(() {});
            if (_selectedIndex == 1) {
              imagePickerModal(context, onCameraTap: () {
                pickImage(source: ImageSource.camera).then((value) async {
                  if (value != '') {
                    if (kDebugMode) {
                      print(
                          userId.toString() + "print hte userid and give me ");
                      print("object");
                    }
                    setState(() {
                      uploading = true;
                      imageFile = File(value);
                    });

                    DateTime date = DateTime.now();
                    firebase_storage.Reference reference = firebase_storage
                        .FirebaseStorage.instance
                        .ref("/card/image$userid!/$imageFile"
                            // userId' + '_' + '$timestamp.jpg"
                            // $userId$date.now().millisecondsSinceEpoch}.jpg

                            );
                    final Uint8List imageData = await imageFile.readAsBytes();

                    final uploadTask = reference.putData(imageData);

                    uploadTask.snapshotEvents.listen((event) {
                      double progress = (event.bytesTransferred.toDouble() /
                              event.totalBytes.toDouble()) *
                          100;
                      setState(() {
                        upprogress = progress;
                      });
                      print("Upload progress: $upprogress%");
                    });

                    try {
                      await uploadTask;
                      var newUrl = await reference.getDownloadURL();
                      print("print the url of image $newUrl");

                      // print( "camera path  ${value}");
                      final image_path =
                          UserImagesModel(userid: userid, image_path: newUrl);
                      await userImagesDAO.insertImage(image_path);
                      print("image added");

                      AwesomeDialog(
                        context: context,
                        animType: AnimType.scale,
                        dialogType: DialogType.success,
                        body: const Center(
                          child: Text(
                            'Thank you for uploading Image',
                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                        btnOkOnPress: () {
                          Navigator.pop(context);
                          processImage(value, newUrl);
                        },
                      ).show();
                    } catch (error) {
                      print('Error uploading image: $error');
                      AwesomeDialog(
                        context: context,
                        animType: AnimType.scale,
                        dialogType: DialogType.error,
                        body: const Center(
                          child: Text(
                            'Image Upload failed',
                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                        btnOkOnPress: () {
                          Navigator.pop(context);
                        },
                      ).show();
                    } finally {
                      setState(() {
                        uploading = false;
                      });
                    }
                  }
                });
              }, //on camera tap
                  onGalleryTap: () {
                pickImage(source: ImageSource.gallery).then((value) async {
                  if (value != '') {
                    print("gallary path  ${value}");

                    if (kDebugMode) {
                      print(
                          userId.toString() + "print hte userid and give me ");
                    }
                    setState(() {
                      uploading = true;
                      imageFile = File(value);
                    });

                    DateTime date = DateTime.now();
                    firebase_storage.Reference reference = firebase_storage
                        .FirebaseStorage.instance
                        .ref("/card/image$userid!/$imageFile"
                            // userId' + '_' + '$timestamp.jpg"
                            // $userId$date.now().millisecondsSinceEpoch}.jpg

                            );
                    final Uint8List imageData = await imageFile.readAsBytes();
                    final uploadTask = reference.putData(imageData);

                    uploadTask.snapshotEvents.listen((event) {
                      double progress = (event.bytesTransferred.toDouble() /
                              event.totalBytes.toDouble()) *
                          100;
                      setState(() {
                        upprogress = progress;
                      });
                      print("Upload progress: $upprogress%");
                    });

                    try {
                      await uploadTask;
                      var newUrl = await reference.getDownloadURL();
                      print("print the url of image $newUrl");

                      // print( "camera path  ${value}");
                      final image_path =
                          UserImagesModel(userid: userid, image_path: newUrl);
                      await userImagesDAO.insertImage(image_path);
                      print("image added");

                      AwesomeDialog(
                        context: context,
                        animType: AnimType.scale,
                        dialogType: DialogType.success,
                        body: const Center(
                          child: Text(
                            'Thank you for uploading Image',
                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                        btnOkOnPress: () {
                          Navigator.pop(context);
                          processImage(value, newUrl);
                        },
                      ).show();
                    } catch (error) {
                      print('Error uploading image: $error');
                      AwesomeDialog(
                        context: context,
                        animType: AnimType.scale,
                        dialogType: DialogType.error,
                        body: const Center(
                          child: Text(
                            'Image Upload failed',
                            style: TextStyle(fontStyle: FontStyle.italic),
                          ),
                        ),
                        btnOkOnPress: () {
                          Navigator.pop(context);
                        },
                      ).show();
                    } finally {
                      setState(() {
                        uploading = false;
                      });
                    }
                  }
                });
              });
            }
          },
        ),
        body: _selectedIndex == 0 ? BottomNavbarHomePage() : Container());
  }

  Widget _createDrawerItem(
      {required IconData icon,
      required String text,
      required GestureTapCallback onTap}) {
    return SizedBox(
      height: 45,
      child: ListTile(
        leading: Icon(icon, color: CustomColors.primaryColor),
        title: Text(
          text,
          style: TextStyle(
              color: CustomColors.grey,
              fontSize: 18,
              fontWeight: FontWeight.bold),
        ),
        onTap: onTap,
      ),
    );
  }

  void processImage(String path, String imageurl) async {
    final InputImage inputImage = InputImage.fromFilePath(path);
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

    setState(() {
      _isBusy = true;
    });

    print(inputImage.filePath!);
    final RecognizedText recognizedText =
        await textRecognizer.processImage(inputImage);

    final name = RegExp(r'\b([a-zA-Z]+.?)+\b').firstMatch(recognizedText.text);
    final phone = RegExp(r'\b\+?\d[\w-]{8,}\d\b|\b\+?\d.{8,}\d\b')
        .firstMatch(recognizedText.text);
    final email = RegExp(r'\b.{1,}\@.{1,}\b|\b.{1,}\@\s.{1,}\b')
        .firstMatch(recognizedText.text);
    final address = RegExp(
            r'\b(.{1,}\,.{1,})+\d{3,6}\b|\b(.{1,}\,.{1,})+\s.{1,}\d{3,6}\b|\b(.{1,}\,.{1,})+\s\d{3,6}\b|\b(.{1,}\,.{1,}\s?)+\b')
        .firstMatch(recognizedText.text);

    if (name != null && phone != null && email != null && address != null) {
      final username = name![0];
      final userphone = phone![0];
      final useremail = email![0];
      final useraddress = address![0];

      print("regexname  $username");
      print("regexphone $userphone");
      print("regexemail  $useremail");
      print("regexaddress  $useraddress");

      final UserDataModel userdatamodel = UserDataModel(
          userid: userid,
          name: username!,
          phone: userphone!,
          email: useremail!,
          address: useraddress!,
          card_image: imageurl);

      userDataDAO.insertUserData(userdatamodel);
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return HomepageViewCard();
      }));
      print("user details added");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("card not scanned properly please scanned it again")));
    }

    setState(() {
      _isBusy = false;
    });
  }
}

class CustomFloatingActionButtonLocation extends FloatingActionButtonLocation {
  final double fabWidthAdjustment;

  CustomFloatingActionButtonLocation({required this.fabWidthAdjustment});

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry scaffoldGeometry) {
    final double fabX =
        scaffoldGeometry.scaffoldSize.width / 1.3 + fabWidthAdjustment;
    final double fabY = scaffoldGeometry.scaffoldSize.height -
        scaffoldGeometry.floatingActionButtonSize.height / 1 -
        45.0; // 28.0 is an arbitrary value, you might need to adjust it.
    return Offset(fabX, fabY);
  }
}

void imagePickerModal(BuildContext context,
    {VoidCallback? onCameraTap, VoidCallback? onGalleryTap}) {
  showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          height: 220,
          child: Column(
            children: [
              GestureDetector(
                onTap: onCameraTap,
                child: Card(
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(color: Colors.grey),
                    child: const Text("Camera",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20)),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: onGalleryTap,
                child: Card(
                  child: Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(color: Colors.grey),
                    child: const Text("Gallery",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 20)),
                  ),
                ),
              ),
            ],
          ),
        );
      });
}

Future<String> pickImage({ImageSource? source}) async {
  final picker = ImagePicker();

  String path = '';

  try {
    final getImage = await picker.pickImage(source: source!);

    if (getImage != null) {
      path = getImage.path;
    } else {
      path = '';
    }
  } catch (e) {
    // log(e.toString());
  }

  return path;
}

Future<String> imageCropperView(String? path, BuildContext context) async {
  CroppedFile? croppedFile = await ImageCropper().cropImage(
    sourcePath: path!,
    // aspectRatio: [
    //   CropAspectRatioPreset.square,
    //   CropAspectRatioPreset.ratio3x2,
    //   CropAspectRatioPreset.original,
    //   CropAspectRatioPreset.ratio4x3,
    //   CropAspectRatioPreset.ratio16x9
    // ],
    uiSettings: [
      AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Colors.blue,
          toolbarWidgetColor: CustomColors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: false),
      IOSUiSettings(
        title: 'Crop Image',
      ),
      WebUiSettings(
        context: context,
      ),
    ],
  );

  if (croppedFile != null) {
    // log("Image cropped");
    return croppedFile.path;
  } else {
    // log("Do nothing");
    return '';
  }
}
