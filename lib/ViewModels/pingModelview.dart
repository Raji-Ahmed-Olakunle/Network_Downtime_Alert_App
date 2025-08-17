import 'dart:async';

import 'package:dart_ping/dart_ping.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:network_alert_system/Model/subnet_info.dart';
import 'package:network_alert_system/Services/LocalStorageService.dart';
import 'package:network_alert_system/ViewModels/parserVieModel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/Notification_detail.dart';
import '../Model/custom_pingModel.dart';
import '../Services/EmailServices.dart';
import '../Services/NotificationSevice.dart';
import '../Services/PingService.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../Settings/No_subnet_exception.dart';
import 'LocalStorageViewModel.dart';
// class PingViewModel extends StateNotifier<Ping>{
//   final PingServices _pingServices=PingServices();
//   PingViewModel():super(Ping());
//    Stream<Ping> StartPing(String ip)async*{
//     final ping=_pingServices.SetPingInfo(ip);
//
//
//     // await _pingServices.StartNetworkListening(ping);
//     return ping;
//   }
//   // Future<void> StopPing()async{
//   //   await _pingServices.StopListening();
//   // }
// }

class PingController extends StateNotifier<List<customPing>> {
  final PingServices _pingServices = PingServices();
  static final Map<String, StreamSubscription> subscriptions = {};
  static final Map<String, dynamic> counter = {};
 static   List<NotificationDetail>? NotificationInfos;
  Ref ref;

  PingController(this.ref) : super([]);


  Future<void> addOne(SubnetInfo subinfo) async {
    var ips = await ref.watch(LocalDetailProvider.future);

     NotificationInfos = List.generate(
        ips!.Subnetinfo.length,
            (index) =>
            NotificationDetail(Ips: '${ips!.Subnetinfo[index].Ips}',
                SubnetName: '${ips!.Subnetinfo[index].SubnetName}',
                Status: 'Unknow',
                time: "${DateTime
                    .now()
                    .day}-${DateTime
                    .now()
                    .month}-${DateTime
                    .now()
                    .year}")
    );
    NotificattionServices()
      ..showCustomNotification(forAlert:false,subInfo: NotificationInfos!);
    String? ip;
    late final subscription;
    final parser = ref.read(ParserProvider);
    final ping = Ping(subinfo.Ips, parser: parser);
    subscription = ping.stream.listen(
          (value) async {
        ip = value.response?.ip;
        if (value.error != null) {
          state = _pingServices.PingError(ips: ips!,

              value: value,
              subinfo: subinfo,
              state: state,
              subscription: subscription,
              mounted: mounted)!;
        }
        if (value.response != null && value.response!.ip != null) {
          state = _pingServices.PingResponsee(ips: ips!,
              subinfo: subinfo, value: value, state: state,subscription:  subscription,mounted:  mounted)!;

        };
      },
      onError: (err, stack) {
        print("encouter error");
        print(err);
        print(stack);
        // return Text("error");
      },
    );
  }


  Future<void> startAll() async {
    // try {
      var ips = await ref.watch(LocalDetailProvider.future);
      //print(ips!==null);
      print(ips==null);

      if (ips==null) {
        throw NoSubnetSetException();
      }
      print('starting');
      NotificationInfos = List.generate(
          ips!.Subnetinfo.length,
              (index) =>
              NotificationDetail(Ips: '${ips!.Subnetinfo[index].Ips}',
                  SubnetName: '${ips!.Subnetinfo[index].SubnetName}',
                  Status: 'Unknow',
                  time: "${DateTime
                      .now()
                      .day}-${DateTime
                      .now()
                      .month}-${DateTime
                      .now()
                      .year}")
      );
      NotificattionServices()
        ..showCustomNotification(forAlert: true, subInfo: NotificationInfos!);

      String? ip;
      for (SubnetInfo subinfo in ips!.Subnetinfo) {
        print(subinfo.Ips);
        late final subscription;
        final parser = ref.read(ParserProvider);
        final ping = Ping(subinfo.Ips, parser: parser);
        print(subinfo.Ips);

        subscription = ping.stream.listen(
                (value) async {
                  print('it is ${value}');
              ip = value.response?.ip;
              if (value.error != null) {
                state = await _pingServices.PingError(ips: ips!,
                    NotificationInfos: NotificationInfos,
                    value: value,
                    subinfo: subinfo,
                    state: state,
                    subscription:
                    subscription,
                    mounted: mounted)!;
                print(state);
              };


              if (value.response != null && value.response!.ip != null) {
                state = await _pingServices.PingResponsee(ips: ips!,
                    subinfo: subinfo,
                    value: value,
                    state: state,
                    subscription: subscription,
                    mounted: mounted)!;
              }
              print(state);
            }
            ,
            onError:
                (err, stack) {
              print("encouter error");
              print(err);
              print(stack);
              // return Text("error");
            },
            // onDone: () {
            //   print('done');
            // }
        );
      }
      print('donnnne');
    // }on NoSubnetSetException catch (e) {
    //
    //   print('encouter');
    //   rethrow ;
    //   //throw NoSubnetSetException();
    // }


  }


 Future<void>  stop([String? ip]) async {
    if (ip == null) {
      print("stoping all");
      print(subscriptions.values);
      print(subscriptions.values);
      for (final subscription in subscriptions.values) {
        print(subscription);
        subscription.cancel();
        // subscriptions.remove(ip);
      }
      subscriptions.clear();

      state = [];
    }

    else {
      if (subscriptions.containsKey(ip)) {
        subscriptions[ip]?.cancel();
        subscriptions.remove(ip);
        // state = const AsyncValue.data(null);
      }
    }
    if(NotificationInfos!=null) {
      NotificationInfos!.clear();
    }
  }

  void reset() {
    stop();
    startAll();
  }

  @override
  void dispose() {
    for (final subscription in subscriptions.values) {
      subscription.cancel();
    }
    super.dispose();
  }
}

final pingControllerProvider2 =
StateNotifierProvider<PingController, List<customPing>>(
      (ref) => PingController(ref),
);