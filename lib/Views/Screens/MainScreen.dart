import 'package:flutter/material.dart';

import '../Widgets/Detail_form.dart';
import '../Widgets/ping_info.dart';
import '../Widgets/ribbleButton.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Title(color: Colors.teal,
          child: Text("Network Downtime Alert System")),


      ),
      body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
             DetailForm(),
              Spacer(flex: 1,),
              Ribblebutton(),
              Spacer(flex: 1),
              Expanded(
                flex:2,
                  child: PingInfo())




            ],
          ),

    );}



  }

