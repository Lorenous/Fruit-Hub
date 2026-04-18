import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:fruits_hub/core/errors/exceptions.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  Future<User> createUserWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw CustomException(message: 'كلمة المرور ضعيفة جداً');
      } else if (e.code == 'email-already-in-use') {
        throw CustomException(
          message: 'الحساب موجود بالفعل لهذا البريد الإلكتروني.',
        );
      } else if (e.code == 'invalid-email') {
        throw CustomException(message: ' البريد الإلكتروني غير صحيح.');
      } else {
        log('FirebaseAuthException: ${e.code} - ${e.message}');
        throw CustomException(message: 'حدث خطأ غير متوقع');
      }
    } catch (e) {
      throw CustomException(message: 'حدث خطأ غير متوقع');
    }
  }

  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user!;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw CustomException(
          message: 'لا يوجد مستخدم بهذا البريد الإلكتروني.',
        );
      } else if (e.code == 'wrong-password') {
        throw CustomException(message: 'كلمة المرور خاطئة.');
      } else if (e.code == 'invalid-email') {
        throw CustomException(message: 'البريد الإلكتروني غير صحيح.');
      } else if (e.code == 'invalid-credential') {
        throw CustomException(message: 'الحساب غير صحيح.');
      } else {
        log('FirebaseAuthException: ${e.code} - ${e.message}');
        throw CustomException(message: 'حدث خطأ غير متوقع');
      }
    } catch (e) {
      log('Exception: ${e.toString()}');
      throw CustomException(message: 'حدث خطأ غير متوقع');
    }
  }

  Future<User> signInWithGoogle() async {
    try {
      final GoogleSignIn signIn = GoogleSignIn.instance;
      await signIn.initialize();
      final googleUser = await signIn.authenticate();

      final googleAuth = googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );
      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      return userCredential.user!;
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw CustomException(message: 'تم إلغاء تسجيل الدخول بواسطة جوجل');
      } else {
        log('FirebaseAuthException: ${e.code} - ${e.toString()}');
        throw CustomException(message: 'حدث خطأ غير متوقع');
      }
    } catch (e) {
      log('Exception: ${e.toString()}');
      throw CustomException(message: 'حدث خطأ غير متوقع');
    }
  }

  Future<User> signInWithFacebook() async {
    // Trigger the sign-in flow
    final LoginResult loginResult = await FacebookAuth.instance.login();
    try {
      // Create a credential from the access token
      final OAuthCredential facebookAuthCredential =
          FacebookAuthProvider.credential(loginResult.accessToken!.tokenString);

      // Once signed in, return the UserCredential
      return (await FirebaseAuth.instance.signInWithCredential(
        facebookAuthCredential,
      )).user!;
    } catch (e) {
      if (loginResult.status == LoginStatus.cancelled) {
        throw CustomException(message: 'تم إلغاء تسجيل الدخول بواسطة فيسبوك');
      }
      log('Exception: ${e.toString()}');
      throw CustomException(message: 'حدث خطأ غير متوقع');
    }
  }

  bool isLoggedIn() {
    return FirebaseAuth.instance.currentUser != null;
  }
}
