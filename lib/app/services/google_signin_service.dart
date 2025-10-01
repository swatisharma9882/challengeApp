import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class GoogleSignInService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

  static Future<User?> signInWithGoogle() async {
    await _googleSignIn.initialize(serverClientId: "444832949089-uvogce6c32bvvo0j5557m2pr60kanvjf.apps.googleusercontent.com");
    try {
      print('signInWithGoogleW');
      final GoogleSignInAccount googleUser = await _googleSignIn.authenticate();
      print('googleUser $googleUser');
      final GoogleSignInAuthentication googleAuth =
       googleUser.authentication;
      print('googleAuth $googleAuth');

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      print('credential $credential');
      final userCredential = await _auth.signInWithCredential(credential);

      print('userCredential $userCredential');

      return userCredential.user;
    } catch (e) {
      print('Google Sign-In Error: $e');
      return null;
    }
  }

  static Future<void> signOut() async {
    await _googleSignIn.signOut();
    await _auth.signOut();
  }
}
