


import 'package:emailjs/emailjs.dart' as emailjs;
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:network_alert_system/Model/custom_message.dart';

import 'GoogleAuth.dart';
import 'LocalStorageService.dart';


class EmailService {
  static final  EmailService _instance =EmailService._internal();
  factory EmailService()=>_instance;
  EmailService._internal();
  Future<Map<String, dynamic>> SetMessage() async {
    LocalStorageServices _localService=LocalStorageServices();
    LocalDetail? getDetail=await _localService.getDetail();
    String name=getDetail!.name??"Network Alert System";
    String message=getDetail!.Message??"Network Down";
    String mailto=getDetail!.mailto;
    return {
      'to_email': mailto,
      'from_name': name,
      'message': message,
    };
  }
Future<void> SendEmail() async{
  await emailjs.send(
      dotenv.env['SERVICE_ID']!,
      dotenv.env['TEMPLATE_ID']!,
      await SetMessage(),
       emailjs.Options(
      publicKey: dotenv.env['PUBLIC_KEY'],
      privateKey: dotenv.env['PRIVATE_KEY'],
  )
  );
}
Future sendEmail() async{

 final user=await GoogleAuthApi.signInWithGoogle();
 final  auth=await user!.authentication;
 final accessToken=auth.accessToken;
  final userEmail=dotenv.env['EMAIL']??'rajia0571@gmail.com';
  final smtpServer=gmailSaslXoauth2(userEmail, accessToken!);

  final message=Message()
  ..from=Address(userEmail)
  ..recipients=['rajia)571@gmail.com']
  ..subject='Network Alert System'
  ..text='Network Down';
  try{
  await send(message, smtpServer);
  }
  catch(e){
    print(e);
  }
  }

}

