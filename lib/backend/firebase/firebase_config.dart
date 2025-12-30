import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyDaMtgGFw55t3xcwHSXveD_telH3kn7QK0",
            authDomain: "neo-nurture-1rla3i.firebaseapp.com",
            projectId: "neo-nurture-1rla3i",
            storageBucket: "neo-nurture-1rla3i.firebasestorage.app",
            messagingSenderId: "323252229860",
            appId: "1:323252229860:web:b352103423a1fe5a08fef1"));
  } else {
    await Firebase.initializeApp();
  }
}
