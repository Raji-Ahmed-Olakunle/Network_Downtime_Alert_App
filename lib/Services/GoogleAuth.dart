import 'package:google_sign_in/google_sign_in.dart';
class GoogleAuthApi {
  static final _googleSignIn = GoogleSignIn(scopes: ["https://mail.google.com"]);


  static Future<GoogleSignInAccount?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

    if(await GoogleAuthApi._googleSignIn.isSignedIn()){
      return _googleSignIn.currentUser;
    }
    else{
      return googleUser;
    }
  }
}