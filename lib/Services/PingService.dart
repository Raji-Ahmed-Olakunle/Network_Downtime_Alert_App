


import 'dart:async';
import 'dart:io';

import 'package:dart_ping/dart_ping.dart';
import 'package:network_alert_system/Model/custom_message.dart';
import 'package:network_alert_system/Model/subnet_info.dart';
// import 'package:network_alert_system/ViewModels/PingViewModel.dart';
import 'package:network_alert_system/ViewModels/pingModelview.dart';
import '../Model/Notification_detail.dart';
import '../Model/custom_pingModel.dart';
import 'NotificationSevice.dart';

class PingServices {
  static final PingServices _instance = PingServices._internal();
  factory PingServices()=> _instance;
  PingServices._internal();


  List<customPing>? setState(List<customPing> state, mounted,customPing cp) {
    if (state.length > 10) {

      return [...state, cp].sublist(
          state.length - 10);

    }
    else {

          return [...state, cp];

      }

  }




  void checkSubscription( subinfo, subscription) {
    if (!PingController.subscriptions.containsKey(subinfo.Ips)) {
      PingController.subscriptions.
      addAll({subinfo.Ips: subscription});

    }

  }

  List<customPing>? PingResponsee({required LocalDetail ips,required SubnetInfo subinfo, value, state, subscription,
      mounted}) {
   int index= PingController.NotificationInfos!.indexWhere((info)=>info.Ips==subinfo.Ips);
   print(index);
   if(index>=0) {
     if (PingController.NotificationInfos![index].Status == 'Unknow') {
       PingController.NotificationInfos![index].Status = 'Up';
       NotificattionServices()
         ..showCustomNotification(
             forAlert: false, subInfo: PingController.NotificationInfos!);
     }
   }
        checkSubscription(subinfo, subscription);
        customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
        "Reply: ${value!.response!.ip} "
            "time=${value!.response!.time
            ?.inMilliseconds}ms'");
        return setState(state, mounted, cp);
      }








  List<customPing>? PingError({value,subinfo,required LocalDetail ips,state,mounted,NotificationInfos,subscription}) {
    checkSubscription(subinfo, subscription);
    final err = value.error!.error.message;

    if (err == 'Network Down') {
      if (!PingController.counter.containsKey('${subinfo.Ips}Count')) {
        PingController.counter.addAll({'${subinfo.Ips}Count': 1});
        customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
        "Reply: ${subinfo.Ips}Network Host Unreachable:");
        return setState(state, mounted, cp);
      }

      else {
        if (PingController.counter['${subinfo.Ips}Count']! > 20 &&
            PingController.counter['${subinfo.Ips}firstTime']) {
          int index = PingController.NotificationInfos!.indexWhere((info) =>
          info.Ips == subinfo.Ips);
          if(index>=0) {
            PingController.NotificationInfos![index] =
                NotificationDetail(Ips: '${ips.Subnetinfo[index].Ips}',
                    SubnetName: '${ips.Subnetinfo[index].SubnetName}',
                    Status: 'Down',
                    time: "${DateTime
                        .now()
                        .day}-${DateTime
                        .now()
                        .month}-${DateTime
                        .now()
                        .year}");
            NotificattionServices()
              ..showCustomNotification(
                  forAlert: true, subInfo: PingController.NotificationInfos!);
          }
          // List<NotificationDetail> NewNotificationInfos! = List.generate(
          //     ips.Subnetinfo.length,
          //         (index) {
          //       if (ips.Subnetinfo[index].Ips == subinfo.Ips) {
          //         return NotificationDetail(Ips: '${ips.Subnetinfo[index]}',
          //             SubnetName: '${ips.Subnetinfo[index].SubnetName}',
          //             Status: 'Down',
          //             time: "${DateTime
          //                 .now()
          //                 .day}-${DateTime
          //                 .now()
          //                 .month}-${DateTime
          //                 .now()
          //                 .year}");
          //       }
          //       else {
          //         return NotificationDetail(
          //             Ips: '${NotificationInfos![index].Ips}',
          //             SubnetName: '${NotificationInfos![index].SubnetName}',
          //             Status: NotificationInfos![index].Status,
          //             time: NotificationInfos![index].time);
          //       }
          //     }
          // );
          // NotificationInfos! = NewNotificationInfos!;

          customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
          "Reply: ${subinfo.Ips}:NetworkDown Sending Alert Message");
          PingController.counter['${subinfo.Ips}firstTime'] = false;
          PingController.subscriptions['${subinfo.Ips}']?.cancel();
          return setState(state, mounted, cp);

      }

        else {
          if(PingController.counter['${subinfo.Ips}Count']==1) {

            PingController.counter['${subinfo.Ips}firstTime'] = true;
          }
          PingController.counter['${subinfo.Ips}Count'] =
              PingController.counter['${subinfo.Ips}Count']! + 1;

          customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
          "Reply: ${subinfo.Ips}:NetworkDown ");
          return setState(state, mounted, cp);
        }
      }
    } else if (err == 'Request timed out') {
      customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
      "Reply: ${subinfo.Ips}:TimeOut");

      return setState(state, mounted, cp);
    }

  }

    Ping SetPingInfo(String ip) {
      final ping = Ping(ip,);
      return ping;
    }

}