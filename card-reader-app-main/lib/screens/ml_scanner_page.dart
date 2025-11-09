import 'dart:developer';
import 'package:card_application/data/database/database.dart';
import 'package:card_application/data/database/userdataDAO.dart';
import 'package:card_application/domain/entity/user_data.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RecognizePage extends StatefulWidget {
  final String? path;
  final String? imageurl;
  const RecognizePage({Key? key, this.path,this.imageurl}) : super(key: key);

  @override
  State<RecognizePage> createState() => _RecognizePageState();
}

class _RecognizePageState extends State<RecognizePage> {
  bool _isBusy = false;

  RecognizePage? args;
  InputImage? inputImage;
  TextEditingController controller = TextEditingController();
  late final UserDataDAO userDataDAO;
  late final int userid;

  @override
  void initState() {
    super.initState();
    getappdatabase();
    final InputImage inputImage = InputImage.fromFilePath(widget.path!);
    processImage(inputImage);
  }

  getappdatabase()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userid= prefs.getInt('userId')!;
    print(userid);
    final app_database = await $FloorAppDatabase.databaseBuilder('app_database.db').build();
    userDataDAO=app_database.userDataDAO;
  }

  @override
  Widget build(BuildContext context) {
    // print(controller.text + "print the controller value");
    return Scaffold(
        appBar: AppBar(title: const Text("recognized page")),
        body: _isBusy == true
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Container(
                padding: const EdgeInsets.all(20),
                child: TextFormField(
                  maxLines: MediaQuery.of(context).size.height.toInt(),
                  controller: controller,
                  decoration:
                      const InputDecoration(hintText: "Text goes here..."),
                ),
              ));
  }

  void processImage(InputImage image) async {
    final textRecognizer = TextRecognizer(script: TextRecognitionScript.latin);

    setState(() {
      _isBusy = true;
    });

    log(image.filePath!);
    final RecognizedText recognizedText =
        await textRecognizer.processImage(image);

    controller.text = recognizedText.text;
    //  final phoneRegExp = RegExp(r'\b\d{10}\b');
    // final nameMatch = RegExp(r'(Founder & CEO\s+([A-Za-z\s]+)|\n([A-Za-z]+)\n)').firstMatch(controller.text);
    // final addressRegExp = RegExp(r'Near .*', caseSensitive: false); 
    // final emailRegExp = RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b');
    // setState(() {
    //   final match = phoneRegExp.firstMatch(controller.text);
    // final name =  nameMatch?.group(2) ?? nameMatch?.group(3) ?? '';
    //  final match1 = addressRegExp.firstMatch(controller.text);
    //   final address=  match1?.group(0) ?? '';
    //    final matc3 = emailRegExp.firstMatch(controller.text);
    //     final email= matc3?.group(0) ?? '';
    //   print(match!.group(0).toString()+name.toString()+address.toString()+email.toString()+"print the group");
    // });

    // print(controller.text + "print the recognize text");
    final name=RegExp(r'\b([a-zA-Z]+.?)+\b').firstMatch(controller.text);
    final phone=RegExp(r'\b\+?\d[\w-]{8,}\d\b|\b\+?\d.{8,}\d\b').firstMatch(controller.text);
    final email=RegExp(r'\b.{1,}\@.{1,}\b|\b.{1,}\@\s.{1,}\b').firstMatch(controller.text);
    final address=RegExp(r'\b(.{1,}\,.{1,})+\d{3,6}\b|\b(.{1,}\,.{1,})+\s.{1,}\d{3,6}\b|\b(.{1,}\,.{1,})+\s\d{3,6}\b|\b(.{1,}\,.{1,}\s?)+\b').firstMatch(controller.text);
    // final address=RegExp(r'\b(.{1,}\,.{1,}\s?)+\b|\b(.{1,}\,.{1,})+\s.{1,}\d{3,6}\b|\b(.{1,}\,.{1,})+\s\d{3,6}\b|\b(.{1,}\,.{1,})+\d{3,6}\b').firstMatch(controller.text);

      if(name!=null || phone!=null || email!=null || address!=null){

      final username=name![0];
      final userphone=phone![0];
      final useremail=email![0];
      final useraddress=address![0];

    print("regexname  $username");
    print("regexphone $userphone");
    print("regexemail  $useremail");
    print(address);
    print("regexaddress  $useraddress");

    final UserDataModel userdatamodel=UserDataModel(userid: userid, name: username!, phone: userphone!, email: useremail!, address: useraddress!, card_image: widget.imageurl!);

    userDataDAO.insertUserData(userdatamodel);

    print("user details added");

      }else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("card not scanned properly please scanned it again")));
      }

    setState(() {
      _isBusy = false;
    });
  }
}
