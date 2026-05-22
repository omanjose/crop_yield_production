import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next/views/home_view.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  var isInitialized=false.obs;
  @override
  void initState() {
    super.initState();
    _openHomeiew();
  }

  _openHomeiew()async{
    await Future.delayed(Duration(milliseconds: 3000));
    // Get.toNamed('/');
    isInitialized.value=true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (!isInitialized.value) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                      Container(
                        width: 100,
                          height: 70,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,

                            border: BoxBorder.all(color: Colors.green,width: 2,style: BorderStyle.solid),
                          ),
                          child: Icon(Icons.grass,size: 50,color: Colors.green)),
                      Text('farmHERO',
                      style: TextStyle(fontWeight: FontWeight.bold,color: Colors.teal,fontSize: 30),),


                SizedBox(height: 30),
                Center(
                  child: Text(
                    'Crop Yield Prediction System for Nigerian Farmers',textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                ),
                SizedBox(height: 20),
                Text('A Case study of Benue State Farmers',
                  style: TextStyle(fontStyle: FontStyle.italic, fontSize: 16,color: Colors.black87),),

              ],
            ),
          );
        }
        return HomeView();
      }),
    );
  }
}
