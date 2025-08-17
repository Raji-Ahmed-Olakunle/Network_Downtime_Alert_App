import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network_alert_system/Model/custom_message.dart';

import '../Model/subnet_info.dart';
import '../Services/LocalStorageService.dart';

class Localstorageviewmodel extends AsyncNotifier<LocalDetail?> {
 late final LocalStorageServices _LocalServices;
  @override
  FutureOr<LocalDetail?> build() async {
    _LocalServices = LocalStorageServices();
    return (await _LocalServices.getDetail());
  }

  Future<void> setDetail(List<SubnetInfo>subnetInfo,String Message,String name,String mailto)async{
    await _LocalServices.storeDetail(subnetInfo, Message, name, mailto);
   state = AsyncValue.data((await _LocalServices.getDetail())!);
   print(state.value!.Subnetinfo);
   print(state.value!.mailto);
   print(state.value!.Message);
   print(state.value!.name);
  }

}
final LocalDetailProvider=AsyncNotifierProvider<Localstorageviewmodel,LocalDetail?>
  (()=>Localstorageviewmodel());