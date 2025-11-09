
import 'package:camera/camera.dart';
import 'package:card_application/main.dart';
import 'package:card_application/navigation_routes.dart';
import 'package:card_application/resources/borders.dart';
import 'package:card_application/resources/colors.dart';
import 'package:card_application/resources/images.dart';
import 'package:card_application/resources/strings.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';

class Scanner extends StatefulWidget {
  const Scanner({super.key});

  @override
  State<Scanner> createState() => _ScannerState();
}

class _ScannerState extends State<Scanner> with WidgetsBindingObserver{
    late Future<void> _initializeControllerFuture;
  
  @override
  void initState() {
    // TODO: implement initState
   
    super.initState();
    _initializeControllerFuture=  startCamera();
  }
 Future<void>  startCamera() async {
    // final CameraController? cameraController = cameracontroller;
  cameracontroller = CameraController(
    cameras[0],
    ResolutionPreset.high,
    enableAudio: false,
  );

  try {
    await cameracontroller.initialize();
    if (mounted) {
      setState(() {}); // Update the state after camera initialization
    }
  } catch (e) {
    print('Error initializing camera: $e');
  }
}

// void startcamera()async{

//     // final CameraController? cameraController = cameracontroller;

//      //cameras=await availableCameras();
//      cameracontroller=CameraController(cameras[0], ResolutionPreset.high,enableAudio: false);
     
//     if (mounted) {
//       setState(() async{
//   await cameracontroller.initialize();
//       });
//     }
//     //  await cameracontroller.initialize().then((value){
//     //   if(!mounted){
//     //     return;
//     //   }
//     //   setState(() {
        
//     //   });
//     //  }).catchError((e){
//     //   print(e);
//     //  });
//   }

  @override
  void dispose() {
    // TODO: implement dispose
    cameracontroller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    // if(cameracontroller.value.isInitialized){

      return Scaffold(
        appBar: PreferredSize(
        preferredSize: Size.fromHeight(50.0),
        child: ClipRRect(
          borderRadius: CustomBorders.bottomCircularBorderRadius1,
          child: AppBar(
            leading: IconButton(onPressed: (){Navigator.pushNamed(context, Routes.home);}, icon: Icon(Icons.arrow_back,color: Colors.white,)),
            backgroundColor: CustomColors.primaryColor,
            title: Text(Strings.business,style: TextStyle(color: Colors.white),),
          ),
        ),
      ),
        body: cameracontroller.value.isInitialized?Stack(
          alignment: Alignment.center,
          children: [
            CameraPreview(cameracontroller),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.qr_code,)),
                    IconButton(onPressed: (){}, icon: Icon(Icons.flash_on,)),
                    IconButton(onPressed: (){}, icon: Icon(Icons.question_mark,)),
                  ],
                ),
                Image.asset(Images.frame,),
              ],
            ),
          ],
          
        ): Center(child: CircularProgressIndicator()),
        bottomNavigationBar: Stack(
          alignment: Alignment.topCenter,
          clipBehavior: Clip.none,
          children:[ Container(
            height: height*0.07,
            decoration: BoxDecoration(
              color: CustomColors.primaryColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(15),topRight: Radius.circular(15))
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(onPressed: (){}, icon: Icon(Icons.image,color: Colors.white,)),
                  IconButton(onPressed: (){}, icon: Icon(Icons.rotate_90_degrees_ccw,color: Colors.white,)),
                ],
              ),
          ),
          Positioned(
            bottom: height*0.026,
            child: Image.asset(Images.scanner_icon,height: height*0.1,),)
          ]
        ),
      );
    
  }
}