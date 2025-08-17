import 'package:network_alert_system/Model/subnet_info.dart';

class LocalDetail{
  String name;
  List<SubnetInfo> Subnetinfo;
  String Message;
  String mailto;
  LocalDetail({this.name='',required this.Subnetinfo,required this.Message, required this.mailto });
  factory LocalDetail.fromJson(Map<String, dynamic> json) {
    print(json['Ips'].runtimeType);
    return LocalDetail(
      name: json['name'],
      Subnetinfo:  (json['Subnetinfo'] as List)
          .map((e) => SubnetInfo.fromJson(e))
          .toList(),
      Message: json['Message'],
      mailto: json['mailto'],
    );
  }
Map<String,dynamic> tojson()=>{
    'name':name,
    'Subnetinfo':Subnetinfo.map((item)=>item.tojson() ).toList(),
    'Message':Message,
  'mailto':mailto
};
}