import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_ripple_animation/simple_ripple_animation.dart';

import '../../Settings/No_subnet_exception.dart';
import '../../ViewModels/Button_activatedModel.dart';
import '../../ViewModels/PingViewModel.dart';
import '../../ViewModels/pingModelview.dart';

class Ribblebutton extends ConsumerStatefulWidget {
 // bool isOn;
  const Ribblebutton({super.key});

  @override
  ConsumerState<Ribblebutton> createState() => _RibblebuttonState();
}

class _RibblebuttonState extends ConsumerState<Ribblebutton> {
  bool showErrorMessage=false;




  @override
  Widget build(BuildContext context) {

    bool isOn=ref.watch(ButtonNotifierProvider);
    return  Container(
      height: MediaQuery.of(context).size.height*0.2,
      width: MediaQuery.of(context).size.width*0.4,
      child:
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [

          Expanded(

            flex: 10,
            child: RippleAnimation(
              key: ValueKey(isOn),
              child:
                  ElevatedButton(
                onPressed: ()async {
            // final prefAccess = await SharedPreferences.getInstance();
            // prefAccess.clear();
            final current = ref.read(ButtonNotifierProvider);
            final newState = !current;
            await ref.read(ButtonNotifierProvider.notifier).setActived(newState);
            if (newState) {
              try {
                await ref.read(pingControllerProvider2.notifier).startAll();
              } on NoSubnetSetException catch (e) {
                print('no subnet info');
                setState(() {
                  showErrorMessage=true;
                });
              }
            } else {
              setState(() {
                showErrorMessage=false;
              });
              ref.read(pingControllerProvider2.notifier).stop();

            }
                  //     else {
                  // ScaffoldMessenger.of(context).showSnackBar(
                  // SnackBar(content: Container(
                  // child: Text("Not Connected"),
                  // )));
                  // }
                 //  final List<ConnectivityResult> connectivityResult =
                 //  await (Connectivity().checkConnectivity());
                 // // final ConnectivityResult connectivityResult  = await Connectivity().checkConnectivity();
                 //
                 //  if (connectivityResult.contains(ConnectivityResult.mobile)) {
                 //    if (connectivityResult.contains(ConnectivityResult.wifi) ||
                 //        connectivityResult.contains(ConnectivityResult.ethernet) ||
                 //        connectivityResult.contains(ConnectivityResult.vpn)) {
                 //      setState(() {
                 //        isOn = !isOn;
                 //      });
                 //      if (isOn) {
                 //        ref.read(pingControllerProvider2.notifier).startAll();
                 //      }
                 //
                 //      else {
                 //        ref.read(pingControllerProvider2.notifier).stop();
                 //      }
                 //    }
                 //    else {
                 //      ScaffoldMessenger.of(context).showSnackBar(
                 //          SnackBar(content: Container(
                 //            child: Text("Not Connected"),
                 //          )));
                 //    }
                 //  }
                }

                  , child:isOn?Icon(Icons.power_settings_new,size: 40,color: Colors.greenAccent,):
                  Icon(Icons.power_settings_new,size: 40,color:Colors.redAccent)),

              // CircleAvatar(
              //   minRadius: 75,
              //   maxRadius: 75,
              //   backgroundImage: NetworkImage(Constants.avtarUrl),
              // ),
              color: isOn?Colors.greenAccent:Colors.redAccent,
              delay: const Duration(milliseconds: 300),
              repeat: isOn,
              minRadius: 55,
              maxRadius: 100,
              ripplesCount:isOn? 3:0,

              duration: const Duration(milliseconds: 6 * 300),
            ),
          ),
          if(showErrorMessage)
            Container(
                child: Text("Subnet Info Not Set",style: TextStyle(fontSize: 30,color: Colors.red),))
        ],
      )
    );
  }
}
