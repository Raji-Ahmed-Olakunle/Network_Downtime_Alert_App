import 'dart:async';

import 'package:dart_ping/dart_ping.dart';
import 'package:flutter_email_sender/flutter_email_sender.dart';
import 'package:network_alert_system/Model/subnet_info.dart';
import 'package:network_alert_system/Services/LocalStorageService.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Model/Notification_detail.dart';
import '../Model/custom_pingModel.dart';
import '../Services/EmailServices.dart';
import '../Services/NotificationSevice.dart';
import '../Services/PingService.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'LocalStorageViewModel.dart';

class PingController extends StateNotifier<List<customPing>> {
  final PingServices _pingServices=PingServices();
  final LocalStorageServices _localservice=LocalStorageServices();
  final Map<String, StreamSubscription> _subscriptions = {};
  final Map<String,int> _counter={};
  Ref ref;
  PingController(this.ref) : super([]);



  Future<List<Ping>> setPing({SubnetInfo? subinfo,required bool firstTime})async{
  final ips=await ref.watch(LocalDetailProvider.future);
    List<Ping> pings=[];
    if(subinfo!.Ips!=null){
      if(!(ips!.Subnetinfo.contains(subinfo.Ips))){
        // ips.Subnetinfo.add(ip!);
        print([...ips.Subnetinfo,subinfo!]);
        ref.read(LocalDetailProvider.notifier).
        setDetail([...ips.Subnetinfo,subinfo!],
            ips.Message, ips.name, ips.mailto);

      }

    }
    for(SubnetInfo subinfo in ips!.Subnetinfo){
      final ping=_pingServices.SetPingInfo(subinfo.Ips);

      pings.add(ping);
    }
    // await _pingServices.StartNetworkListening(ping);
    return pings;
  }


  Future<void> addOne(SubnetInfo subinfo) async {

    final List<Ping> pings=await setPing( subinfo:subinfo,firstTime: false);
    late final subscription;
    subscription = pings[0].stream.listen(
            (value) {
            final  ip=value.response!.ip!;
              if(!_subscriptions.containsKey(ip)){
                _subscriptions.addAll({ip!:subscription});
                print(_subscriptions);
              }
              customPing cp=customPing(Ip: ip, DisplayMessage:
              "Reply: ${ip}:TimeOut");
            if (!mounted) return;
              if(state.length>10) {
                if (!mounted) return;
                state = [...state, cp].sublist(
                    state.length - 10);
              }
              else{
                if (!mounted) return;
                state = [...state, cp];
              }
          ;}

      // onError: (err, stack) => state = AsyncValue.error(err, stack),
    );

  }



  void startAll() async{

    var ips=await ref.watch(LocalDetailProvider.future);
    List<NotificationDetail> NotificationInfos=List.generate(ips!.Subnetinfo.length,
            (index)=>NotificationDetail(Ips: '${ips!.Subnetinfo[index].Ips}', SubnetName: '${ips!.Subnetinfo[index].SubnetName}', Status: 'Unknow',
                time: "${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}")
    );
    NotificattionServices()..showCustomNotification(forAlert:false,subInfo: NotificationInfos);
    String? ip;
    for(SubnetInfo subinfo in ips!.Subnetinfo){
      print(subinfo.Ips);
      late final  subscription;
      final parser = PingParser(
        responseRgx: RegExp(
        r'(?<bytes>\d+)\s+bytes from (?<ip>[\d\.]+): icmp_seq=\d+ ttl=(?<ttl>\d+) time=(?<time>[\d\.]+) ms',
        caseSensitive: false,
      ),

          summaryRgx: RegExp(
          r'Sent = (?<tx>\d+), Received = (?<rx>\d+), Lost = \d+',
          caseSensitive: false,
        ),

        timeoutRgx: RegExp(
          r'(Request timed out|Destination Host Unreachable|Destination host unreachable)',
          caseSensitive: false,
        ),

        timeToLiveRgx: RegExp(
          r'TTL=(?<ttl>\d+)',
          caseSensitive: false,
        ),

        unknownHostStr: RegExp(
          r'Ping request could not find host',
          caseSensitive: false,
        ),
      );

      final ping=Ping(subinfo.Ips,parser: parser);
      subscription = ping.stream.listen(

              (value) async {
                // final Email email = Email(
                //   body:"Network Down",
                //   subject: "Network Alert System",
                //   recipients: ["rajia0571@gmail.com"],
                //   // attachmentPaths: attachments,
                //   // isHTML: isHTML,
                // );
                //
                // String platformResponse;
                //
                // try {
                //   await FlutterEmailSender.send(email);
                //   platformResponse = 'success';
                // } catch (error) {
                //   print(error);
                //   platformResponse = error.toString();
                // }
                // print(platformResponse);
               // print(value);
 print(subinfo.Ips);
 print(value);
 print(value.response);
 print(value.error);
 print(value.error!=null);
 print(value.response!=null);

            ip=value.response?.ip;
              // PingError(response:PingResponse(seq:1), error:requestTimedOut)
              if(value.error!=null) {
                final err = value.error!.error.message;

                if (err == 'Network Down') {
                  if (!_counter.containsKey('${subinfo.Ips}Count')) {
                    _counter.addAll({'${subinfo.Ips}Count': 1});
                    customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
                    "Reply: ${subinfo.Ips}Network Host Unreachable:");
                    if (!mounted) return;
                    if (state.length > 10) {
                      if (!mounted) return;
                      state = [...state, cp].sublist(
                          state.length - 10);
                    }
                    else{
                      if (!mounted) return;
                      state=[...state,cp];
                    }
                  }
                    else {
                      if (_counter['${subinfo.Ips}Count']! > 20 ) {
                        List<NotificationDetail> NewNotificationInfos=List.generate(ips!.Subnetinfo.length,
                                (index){
                          if(ips!.Subnetinfo[index].Ips==subinfo.Ips){
                            return NotificationDetail(Ips: '${ips!.Subnetinfo[index]}', SubnetName: '${ips!.Subnetinfo[index].SubnetName}', Status: 'Down',
                                time: "${DateTime.now().day}-${DateTime.now().month}-${DateTime.now().year}");
                          }
                          else{
                          return NotificationDetail(Ips: '${NotificationInfos[index].Ips}', SubnetName: '${NotificationInfos[index].SubnetName}', Status: NotificationInfos[index].Status,
                          time:NotificationInfos[index].time);
                          }
                                }
                        );
                        NotificationInfos=NewNotificationInfos;
                        NotificattionServices()..showCustomNotification(forAlert:true,subInfo: NotificationInfos);

                        // final Email email = Email(
                        //   body:"Network Down",
                        //   subject: "Network Alert System",
                        //   recipients: ["rajia0571@gmail.com"],
                        //   // attachmentPaths: attachments,
                        //   // isHTML: isHTML,
                        // );
                        //
                        // String platformResponse;
                        //
                        // try {
                        //   await FlutterEmailSender.send(email);
                        //   platformResponse = 'success';
                        // } catch (error) {
                        //   print(error);
                        //   platformResponse = error.toString();
                        // }
                        // print(platformResponse);

                        customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:

                        "Reply: ${subinfo.Ips}:NetworkDown Sending Alert Message");
                        if (!mounted) return;
                        if (state.length > 10) {

                          state = [...state, cp].sublist(
                              state.length - 10);
                        }
                        else{
                          if (!mounted) return;
                          state = [...state, cp];
                        }
                        // EmailService _emailservices = EmailService();
                        // _emailservices.SendEmail();
                        // _subscriptions[Ip]?.cancel();
                      }
                      else {
                        _counter['${subinfo.Ips}Count'] = _counter['${subinfo.Ips}Count']! + 1;
                        customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
                        "Reply: ${subinfo.Ips}:NetworkDown ");
                        if (!mounted) return;
                        if (state.length > 10) {
                          if (!mounted) return;
                          state = [...state, cp].sublist(
                              state.length - 10);
                        }
                        else{
                          if (!mounted) return;
                          state = [...state, cp];
                        }

                      }
                    }

                  } else if (err == 'Request timed out') {
                    customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
                    "Reply: ${subinfo.Ips}:TimeOut");
                    if (!mounted) return;
                    if (state.length > 10) {
                      state = [...state, cp].sublist(
                          state.length - 10);
                      print("PingResultType.timeout");
                    }
                  }

                if (!_subscriptions.containsKey(subinfo.Ips)) {
                  _subscriptions.
                  addAll({subinfo.Ips: subscription});
                  print(_subscriptions.values);
                }
              }
                  if (value.response != null && value.response!.ip!=null) {
                    if (!_subscriptions.containsKey(subinfo.Ips)) {
                      _subscriptions.addAll({subinfo.Ips: subscription});
                      print(_subscriptions);
                    }

                    customPing cp = customPing(Ip: subinfo.Ips, DisplayMessage:
                    "Reply: ${value!.response!.ip} "
                        "time=${value!.response!.time
                        ?.inMilliseconds}ms'");
                    if (!mounted) return;
                    if (state.length > 10) {
                      state = [...state, cp].sublist(
                          state.length - 10);
                    }
                    else {
                      if (!mounted) return;
                      state = [...state, cp];
                    }
                  }

              },
         onError: (err, stack){

                print("encouter error");
                print(err);
                print(stack);
                // return Text("error");
    },
      );
    }

  //  for(final ping in pings){
 //      int  counter=0;
 // counter++;
 // print(counter);
 // print(ping.command);
 //      String? ip;
 //      // print(ping.stream.first);
 //      late final  subscription;
 //      subscription = ping.stream.listen(
 //
 //            (value) {
 //              ip=value.response?.ip;
 //              if(!_subscriptions.containsKey(ip)){
 //                _subscriptions.addAll({ip!:subscription});
 //                print(_subscriptions);
 //              }
 //
 //              print(_subscriptions);
 //
 //              if(state.length>10) {
 //                state = [...state, value].sublist(
 //                    state.length - 10);
 //              }
 //              else{
 //                state = [...state, value];
 //              }
 //              ;}
 //
 //        // onError: (err, stack) => state = AsyncValue.error(err, stack),
 //      );
 //
  }

  void stop([String? ip]) {
    print("stopping");
    print(ip==null);
    if(ip==null){
      print("stoping all");
      print(_subscriptions.values);
      for(final subscription in _subscriptions.values){
        print(subscription);
        subscription.cancel();
        // _subscriptions.remove(ip);
      }
      _subscriptions.clear();
      state = [];
    }

    else{
      if(_subscriptions.containsKey(ip)){
        _subscriptions[ip]?.cancel();
        _subscriptions.remove(ip);
        // state = const AsyncValue.data(null);
      }
    }
  }

  void reset() {
    stop();
    startAll();
  }

  @override
  void dispose() {
    for(final subscription in _subscriptions.values){
      subscription.cancel();
    }
    super.dispose();
  }
}
final pingControllerProvider =
StateNotifierProvider<PingController, List<customPing>>(
      (ref) => PingController(ref),
);