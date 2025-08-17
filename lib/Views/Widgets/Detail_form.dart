import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:network_alert_system/Model/subnet_info.dart';

import '../../ViewModels/Button_activatedModel.dart';
import '../../ViewModels/LocalStorageViewModel.dart';
import '../../ViewModels/PingViewModel.dart';
import '../../ViewModels/pingModelview.dart';

class DetailForm extends ConsumerStatefulWidget {
  const DetailForm({super.key});

  @override
  ConsumerState<DetailForm> createState() => _DetailFormState();
}

class _DetailFormState extends ConsumerState<DetailForm> {
  TextEditingController nameControler=TextEditingController();
  TextEditingController mailtoCOntroller=TextEditingController();
  TextEditingController messageController=TextEditingController();
  TextEditingController IpController=TextEditingController();
  TextEditingController SubnetNameController=TextEditingController();
  bool showMessageSetting =false;
  final GlobalKey<FormState> _formstate1=GlobalKey<FormState>();
  final GlobalKey<FormState> _formstate2=GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    Future<void> SaveDetail(bool foraddingEmail) async{
      if(foraddingEmail) {
        if (_formstate1.currentState!.validate()) {
          final detail = await ref.watch(LocalDetailProvider.future);
          String name = nameControler.text ?? 'Network Alert System';
          String mailto = mailtoCOntroller.text ??
              (detail!.mailto.isEmpty ? 'rajia0571@gmail.com' : detail!.mailto);
          String Message = messageController.text ?? "Network down";

          ref.read(LocalDetailProvider.notifier).setDetail(detail!.Subnetinfo, Message, name, mailto);
          nameControler.text='';
          mailtoCOntroller.text='';
          messageController.text='';
        }
      }
      else {
        if (_formstate2.currentState!.validate()) {
          final detail = await ref.watch(LocalDetailProvider.future);
          String SubnetName = SubnetNameController.text;
          String Ips = IpController.text;
          print(detail == null);
          if (detail == null) {
            print('contain');
            // if(detail!.Subnetinfo.length==1){
            //   print('contain1');
            await ref.read(LocalDetailProvider.notifier).setDetail([
              SubnetInfo(Ips: Ips, SubnetName: SubnetName)
            ], "Network Down", "Network Alert System", "detail!.mailto");
          }
          else {
            print('contain2');
            ref.read(LocalDetailProvider.notifier).setDetail([
              ...detail!.Subnetinfo,
              SubnetInfo(Ips: Ips, SubnetName: SubnetName)
            ], detail!.Message, detail!.name, detail!.mailto);
            print('save first');
          }
        }
      }
          bool isOn=ref.read(ButtonNotifierProvider);
          if(!isOn){
            await ref.read(ButtonNotifierProvider.notifier).setActived(true);
           await ref.read(pingControllerProvider2.notifier).startAll();
          }
          else{
           await ref.read(pingControllerProvider2.notifier).stop();
            await ref.read(pingControllerProvider2.notifier).startAll();
            // if(!context.mounted){
             // ref.read(pingControllerProvider2.notifier).addOne(SubnetInfo(Ips:IpController.text , SubnetName: SubnetNameController.text));

              }
          SubnetNameController.text='';
          IpController.text='';
        }



    return Center(
      child: Card(
        elevation: 0.05,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
          // height: MediaQuery.of(context).size.height*0.5,
          width: MediaQuery.of(context).size.width*0.95,
          child: Form(
            key: _formstate1,

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                Container(

                  width: MediaQuery.of(context).size.width*0.95,
                  height: MediaQuery.of(context).size.height*0.05,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                     Text("Message Settings",style: Theme.of(context).textTheme.titleMedium,),
                      IconButton(onPressed: (){
                          setState(() {
                            showMessageSetting=!showMessageSetting;
                          });
                        }, icon:Icon(!showMessageSetting ? Icons.expand_more : Icons.expand_less,size: 30,)),


                    ],
                  ),
                ),
                if (showMessageSetting)
                  Container(

                    height: 300,
                    child:
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height:70,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [


                                          Expanded(
                                            flex:10,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                 Text("Sender Name:",style:Theme.of(context).textTheme.titleSmall),
                                                Expanded(
                                                  flex: 2,
                                                  child: TextFormField(
                                                    controller: nameControler,
                                                    // validator: (input){
                                                    //   if(input!.isEmpty){
                                                    //     return "";
                                                    //   }
                                                    //
                                                    //   return null;
                                                    // },

                                                    decoration: InputDecoration(
                                                      labelStyle: TextStyle(fontSize: 10),
                                                      labelText: 'Default:Network Alert System',
                                                      helperText: 'Enter Name to be Shown as Sender',
                                                      helperStyle: TextStyle(fontSize: 10,color: Colors.green),
                                                      // border: OutlineInputBorder(
                                                      //   borderRadius: BorderRadius.circular(10)
                                                      //
                                                      // )
                                                    ),



                                                  ),
                                                )
                                              ],
                                            ),
                                          ),
                                          Spacer(flex: 1,),
                                          Expanded(
                                            flex: 10,
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                 Text("Mail To:",style:Theme.of(context).textTheme.titleSmall),
                                                Expanded(
                                                  flex: 2,
                                                  child: TextFormField(
                                                    controller: mailtoCOntroller,
                                                    validator: (input){
                                                      if(input!.isEmpty){
                                                        return "Enter a valid Email";
                                                      }
                                                      return null;
                                                    },
                                                    decoration: InputDecoration(
                                                        labelStyle: TextStyle(fontSize: 10),
                                                        labelText: 'Add Mail Address',
                                                        helperText: 'Enter correct Email Address',
                                                      helperStyle: TextStyle(fontSize: 10,color: Colors.green),
                                                        // border: OutlineInputBorder(
                                                        //                   borderRadius: BorderRadius.circular(10)
                                                        //
                                                        // )
                                                    ),
                                                  ),
                                                ),

                                              ],
                                            ),
                                          )],
                                          ),
                            ),
                Container(
                  height: 150,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                       Text("Message:",style:Theme.of(context).textTheme.titleSmall),
                      Expanded(
                        child: TextFormField(
                          controller: messageController,

                          // validator: (input){
                          //   if(input!.isEmpty){
                          //     return "";
                          //   }
                          //
                          //   return null;
                          // },
                                      maxLength: 10,
                                      maxLines: 20,
                          decoration: InputDecoration(

                              labelText: 'Default: Network Down',
                              labelStyle: TextStyle(fontSize: 10),
                              helperText: 'Enter Network Down Message',

                              helperStyle: TextStyle(fontSize: 10,color: Colors.green),
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5)

                              )
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                            ElevatedButton(onPressed: ()=>SaveDetail(false), child: Text("Set Detail"))
                          ]
                        )
                  )
                ,
                Form(
                  key:_formstate2,
                  child: Container(
                    height: MediaQuery.of(context).size.height*0.1,
                    width: MediaQuery.of(context).size.width*0.95,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        height: MediaQuery.of(context).size.height*0.1,
                        width: MediaQuery.of(context).size.width*0.4,
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text("Subnet Name:",style:Theme.of(context).textTheme.titleSmall)),
                              Expanded(
                                flex: 2,
                                child: TextFormField(
                                  controller: SubnetNameController,
                                  validator: (input){
                                    if(input!.isEmpty){
                                      return "Enter  Subnet Ip Address";
                                    }

                                    return null;
                                  },
                                  decoration: InputDecoration(
                                    labelText: '',
                                    helperText: 'Enter SubnetName to be Ping',
                                    helperStyle: TextStyle(fontSize: 10,color: Colors.green),

                                    // border: OutlineInputBorder(
                                    //     borderRadius: BorderRadius.circular(10)
                                    //
                                    // )
                                  ),
                                ),
                              ),],)),
                    Spacer(flex: 1),
                    Container(
                      height: MediaQuery.of(context).size.height*0.1,
                      width: MediaQuery.of(context).size.width*0.40,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(child: Text("IP Address:",style:Theme.of(context).textTheme.titleSmall)),
                         Expanded(
                           flex: 2,
                           child: TextFormField(
                                controller: IpController,
                                keyboardType: TextInputType.number,
                                validator: (input){
                                  RegExp pattern=RegExp(r'^(?:(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)\.){3}(?:25[0-5]|2[0-4][0-9]|[01]?[0-9][0-9]?)$');
                                  if(input!.isEmpty){
                                    return "Enter a valid Address";
                                  }
                                  
                                  if(!pattern.hasMatch(input)){
                                    return "Invalid Address";
                                  }

                                  return null;
                                },
                                decoration: InputDecoration(
                                    labelText: '',
                                    helperText: 'Enter Ip to be Ping',
                                    helperStyle: TextStyle(fontSize: 10,color: Colors.green),

                                    // border: OutlineInputBorder(
                                    //     borderRadius: BorderRadius.circular(10)
                                    //
                                    // )
                                ),
                              ),
                         ),
                        ]
                      ),
                    ),

                    ]
                    ),
                  ),
                ),
                          ElevatedButton(onPressed: ()async{
                           await SaveDetail(false);
                            // ref.read(pingControllerProvider2.notifier).startAll();

                            //ref.read(pingControllerProvider2.notifier).addOne(SubnetInfo(Ips:IpController.text, SubnetName:SubnetNameController.text));
// ref.read(LocalDetailProvider.notifier).setDetail([IpController.text], messageController.text, nameControler.text, mailtoCOntroller.text);
                          }, child: Text("Add"))

                        ],
                      ),
              ),
        )),

    );
  }
}
