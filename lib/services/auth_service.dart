import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  // CREATE / UPDATE USER IN FIRESTORE
  Future<void> _saveUser(User user, String provider) async {
    final doc = _firestore.collection('users').doc(user.uid);
    final snap = await doc.get();

    if (!snap.exists) {
      await doc.set({
        'uid': user.uid,
        'email': user.email,
        'username': user.displayName ?? '',
        'provider': provider,
        'createdAt': FieldValue.serverTimestamp(),
        'lastLoginAt': FieldValue.serverTimestamp(),
      });
    } else {
      await doc.update({
        'lastLoginAt': FieldValue.serverTimestamp(),
      });
    }
  }

  // EMAIL SIGNUP
  Future<bool> signUp(String email, String password, String username) async {
  try {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // 🔥 IMPORTANT: update display name
    await cred.user!.updateDisplayName(username);

    // 🔥 IMPORTANT: reload user (forces auth state update)
    await cred.user!.reload();

    final user = _auth.currentUser;

    await _saveUser(user!, "email");

    return true;
  } catch (e) {
    print("Signup error: $e");
    return false;
  }
}

  // EMAIL LOGIN
  Future<bool> login(String email, String password) async {
  try {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    await _saveUser(cred.user!, "email");

    return true;
  } catch (e) {
    print("Login error: $e");
    return false;
  }
}

  // GOOGLE SIGN-IN 🔥
  Future<User?> signInWithGoogle() async {
    final googleUser = await GoogleSignIn().signIn();
    if (googleUser == null) return null;

    final googleAuth = await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCred = await _auth.signInWithCredential(credential);

    await _saveUser(userCred.user!, "google");

    return userCred.user;
  }
}