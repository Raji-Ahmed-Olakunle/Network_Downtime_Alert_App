import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../Model/custom_message.dart';
import '../Model/subnet_info.dart';
class LocalStorageServices{
  static final LocalStorageServices _instance=LocalStorageServices._internal();
  factory LocalStorageServices()=>_instance;
  LocalStorageServices._internal();

Future<void> storeDetail(List<SubnetInfo> Subnetinfo,String Message,String name,String mailto)async{
  final storeDetail=LocalDetail(Subnetinfo: Subnetinfo, Message: Message,name: name,mailto:mailto).tojson();
  final prefAccess = await SharedPreferences.getInstance();
  print(storeDetail);
  prefAccess.setString('StoreInfo',json.encode(storeDetail));
}

FutureOr<LocalDetail?> getDetail()async {
  final prefAccess = await SharedPreferences.getInstance();
  if (prefAccess.containsKey('StoreInfo')) {
    Map<String, dynamic> extractedData = json.decode(
        prefAccess.getString('StoreInfo')!);
    print(LocalDetail.fromJson(extractedData));
    return LocalDetail.fromJson(extractedData);
  }
  else{
    return null;
  }
}
}

