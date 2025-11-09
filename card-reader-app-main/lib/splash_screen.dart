
import 'package:card_application/landing_page.dart';
import 'package:card_application/resources/images.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';


class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _requestPermissionsAndNavigate();
  }

  Future<void> _requestPermissionsAndNavigate() async {
    await _requestPermissions();
    Navigator.push(context, MaterialPageRoute(builder: (context){return LandingPage();}));
  }

  Future<void> _requestPermissions() async {
    List<Permission> deniedPermissions = [];

    var cameraStatus = await Permission.camera.request();
    if (cameraStatus.isDenied) {
      deniedPermissions.add(Permission.camera);
    }

    var storageStatus = await Permission.storage.request();
    if (storageStatus.isDenied) {
      deniedPermissions.add(Permission.storage);
    }

    var locationStatus = await Permission.location.request();
    if (locationStatus.isDenied) {
      deniedPermissions.add(Permission.location);
    }

    var microphoneStatus = await Permission.microphone.request();
    if (microphoneStatus.isDenied) {
      deniedPermissions.add(Permission.microphone);
    }

    var phoneStatus = await Permission.phone.request();
    if (phoneStatus.isDenied) {
      deniedPermissions.add(Permission.phone);
    }

    if (deniedPermissions.isNotEmpty) {
      await _showPermissionDeniedDialog(deniedPermissions);
    }
  }

  Future<void> _showPermissionDeniedDialog(
      List<Permission> deniedPermissions) async {
    if (!mounted) {
      return;
    }

    String deniedPermissionsText = deniedPermissions
        .map((permission) => permission.toString().split('.').last)
        .join(', ');

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Permissions Required'),
          content: SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text(
                    'This app requires $deniedPermissionsText permissions to function properly.'),
                Text(
                    'Please grant all the required permissions in the app settings.'),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Go to Settings'),
              onPressed: () {
                openAppSettings();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Images.splash_screen),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
    );
  }
}
