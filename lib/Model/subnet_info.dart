class SubnetInfo{
  String Ips;
  String SubnetName;
  SubnetInfo({required this.Ips,required this.SubnetName});
  Map<String,dynamic> tojson(){
    return {
      'Ips':Ips,
      'SubnetName':SubnetName
    };
  }
  factory SubnetInfo.fromJson(Map<String, dynamic> json) {
    return SubnetInfo(Ips: json['Ips'], SubnetName: json['SubnetName']);
  }
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is SubnetInfo &&
            runtimeType == other.runtimeType &&
            Ips == other.Ips &&
            SubnetName == other.SubnetName;
  }

  @override
  int get hashCode => Ips.hashCode ^ SubnetName.hashCode;

}