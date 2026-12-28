import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../models/user_model.dart';
import 'local_db_service.dart';

class AuthService extends GetxService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  // final String userCollection = 'users';
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final CollectionReference<Map<String, dynamic>> _usersRef =
  FirebaseFirestore.instance.collection('users');

  User? get currentUser => _auth.currentUser;
  // String get uid => _auth.currentUser?.uid ?? '';
  String? get currentUid => _auth.currentUser?.uid;
  // bool get isLoggedIn => _auth.currentUser != null;

  ///Login Method
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    // 1. Firebase Auth se login
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final uid = cred.user!.uid;

    // 2. Firestore se user ka data lao
    final doc = await _usersRef.doc(uid).get();
    final now = DateTime.now();
    UserModel user;
    if (doc.exists && doc.data() != null) {
      user = UserModel.fromMap(doc.data()!);
      await _usersRef.doc(uid).update({
        'isOnline': true,
        'lastSeen': now.millisecondsSinceEpoch,
      });
    } else {
      // Purana account jiska document nahi bana: ab bana do
      user = UserModel(
        uid: uid,
        name: cred.user!.displayName ?? '',
        email: cred.user!.email ?? email,
        isOnline: true,
        createdAt: now,
        lastSeen: now,
      );
      await _usersRef.doc(uid).set(user.toMap());
    }

    // 3. SQLite mein bhi save karo
    await LocalDbService.saveUser(user);
    return user;
  }

  ///Sign Up Method
  Future<UserCredential> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    final userCred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await userCred.user!.updateDisplayName(fullName);
    final uid = userCred.user!.uid;

    // 2. User ka data Firestore mein save karo: users/<uid>
    final now = DateTime.now();
    final user = UserModel(
      uid: uid,
      name: fullName,
      email: email,
      isOnline: true,
      createdAt: now,
      lastSeen: now,
    );
    await _usersRef.doc(uid).set(user.toMap());

    // 3. SQLite mein bhi save karo
    await LocalDbService.saveUser(user);
    return userCred;
  }

  // ---------------- LOGOUT ----------------
  Future<void> logout() async {
    final uid = currentUid;
    if (uid != null) {
      try {
        // Internet na ho to 3 second baad aage barho, logout na ruke
        await _usersRef
            .doc(uid)
            .update({
              'isOnline': false,
              'lastSeen': DateTime.now().millisecondsSinceEpoch,
            })
            .timeout(const Duration(seconds: 3));
      } catch (_) {
        // Status update na bhi ho, logout phir bhi hoga
      }
    }
    await LocalDbService.clearUser();
    await _auth.signOut();
  }

  // ---------------- LOGIN CHECK ----------------
  /// Firebase Auth aur SQLite, dono mein ek hi user hona chahiye
  Future<bool> isLoggedIn() async {
    final firebaseUser = _auth.currentUser;
    if (firebaseUser == null) return false;
    final localUser = await LocalDbService.getUser();
    return localUser?.uid == firebaseUser.uid;
  }

  // ---------------- PASSWORD RESET ----------------
  Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }
}
