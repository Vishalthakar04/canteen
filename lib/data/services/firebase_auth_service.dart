import 'package:canteen_app/data/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
// We can remove the google_sign_in import for now
// import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService implements AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<void> signInWithGoogle() async {
    // TODO: Implement Google Sign-In later
    print("Google Sign-In is not yet implemented.");
  }
}