import 'dart:typed_data';

import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';

import '../Model/Notification_detail.dart';
import '../Model/subnet_info.dart';

class NotificattionServices{
  static NotificattionServices _instance=NotificattionServices._internal();
  factory NotificattionServices()=>_instance;
  NotificattionServices._internal();

  void showCustomNotification({required bool forAlert,required List<NotificationDetail> subInfo}){

for(int i=0;i<subInfo.length;i++){
  print(subInfo[i].Ips);
  AwesomeNotifications().createNotification(
      content: NotificationContent(
        id:i,
        channelKey:!forAlert?'channel01':'channel02',
        title: '${subInfo[i].SubnetName}',
        notificationLayout: NotificationLayout.Inbox,
        body: "Subnet:${subInfo[i].Ips} Status:${subInfo[i].Status} ${subInfo[i].Status=='Down'?'TimeDown:':'Time:'} ${subInfo[i].time}",
        summary: 'Total:${subInfo.length},Down:${subInfo.where((info)=>info.Status=='Down').length} ,up:${subInfo.where((info)=>info.Status=='Up').length}',
        groupKey: 'networkAlert',
        category: NotificationCategory.Status,
      ),


    actionButtons: [
    NotificationActionButton(key: 'Stop All',
    label: 'Stop All'),
    //NotificationActionButton(key: '', label: label)
    ]

    );
    }

  }
   void checkNotificationPermission(){
    AwesomeNotifications().isNotificationAllowed().then((isAllowed){
      if(!isAllowed){
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });
  }
  Future<void> NotificationInitialization()async{
    checkNotificationPermission();
   await AwesomeNotifications().initialize(
        '',
        [
        NotificationChannel(
            channelKey: 'channel01',
            channelName: 'Network Alert System Notification',
            channelDescription: "Providing information on Network Status being checked for"
        ,defaultColor: Colors.black,
          ledColor:Colors.white,
          groupKey: 'networkAlert'
        ),
          NotificationChannel(
              channelKey: 'channel02',
              channelName: 'Network Alert System Notification',
              channelDescription: "Providing information on Network Status being checked for"
              ,defaultColor: Colors.black,
              ledColor:Colors.white,
              enableVibration: true,
              onlyAlertOnce: false,
              playSound: true,
              // soundSource: 'resource://raw/notification',
              defaultRingtoneType: DefaultRingtoneType.Ringtone,
              groupAlertBehavior: GroupAlertBehavior.Children,
              groupKey: 'networkAlert',
            groupSort: GroupSort.Asc,
            importance: NotificationImportance.High
          ),


        ],



    );
  }


}