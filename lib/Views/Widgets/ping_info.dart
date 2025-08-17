import 'package:dart_ping/dart_ping.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network_alert_system/Model/custom_pingModel.dart';

import '../../ViewModels/PingViewModel.dart';
import '../../ViewModels/pingModelview.dart';

class PingInfo extends ConsumerStatefulWidget {
  const PingInfo({super.key});

  @override
  ConsumerState<PingInfo> createState() => _PingInfoState();
}

class _PingInfoState extends ConsumerState<PingInfo> {
  @override
  Widget build(BuildContext context) {
    List<customPing?> pingDetail=ref.watch(pingControllerProvider2);
    return  Container(
      // height: MediaQuery.of(context).size.height*0.3,
      // width: MediaQuery.of(context).size.width*0.8,
      child:ListView.builder(itemCount: pingDetail.length,itemBuilder:
      (context,index){
        // String Message='';
        // if (pingDetail[index]!.response != null) {
        //
        //
        //   Message = 'Reply: ${pingDetail[index]!.response!.ip} time=${pingDetail[index]!.response!.time
        //       ?.inMilliseconds}ms';
        //   // print(pingDetail[index]!.summary!.received);
        // }
        // else if (pingDetail[index]!.error != null) {
        //   // throw PingException(message:pingDetail[index.!error);
        // } else if (pingDetail[index]!.summary != null) {
        //   final info = pingDetail[index]!.summary!;
        //   Message += 'transmitted=${info.transmitted}'
        //       'recceived=${info.received} loss= ${0.0}';
        //   if (pingDetail[index]!.summary!.received == 0) {
        //     final checkedping=pingDetail.where((pingd)=>pingd!.response!.ip==pingDetail![index]!.response!.ip);
        //     if(checkedping.length>4){
        //       for(PingData ping in checkedping as List<PingData>){
        //        if(ping.summary!.received==0){
        //          continue;
        //        }
        //        else{
        //          break;
        //        }
        //        Message = 'No packets received - subnet or host may be down';
        //        ref.read(pingControllerProvider.notifier).stop(pingDetail[index]!.response!.ip);
        //       }
        //     }
        //     //subnet down;
        //   }
        // }
        print(pingDetail[index]!.DisplayMessage);
        return Text(
            pingDetail[index]!.DisplayMessage,
            textAlign: TextAlign.center,
            style:
        TextStyle(fontSize: (index/pingDetail.length)*25,

        color: Colors.black.withOpacity((index/pingDetail.length)*1)
        ));
      }
      ),
    );
  }
}
