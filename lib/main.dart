import 'package:flutter/material.dart';

// 1. Import your new login screen
// replaced direct login import with the AuthWrapper which decides the initial screen
import 'package:ecommerce_app/screens/auth_wrapper.dart';

// 1. Import the Firebase core package
import 'package:firebase_core/firebase_core.dart';
// 2. Import the auto-generated Firebase options file
import 'firebase_options.dart';

// 1. Import the native splash package
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  // 1. Make the 'main' function asynchronous and preserve the native splash
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // 2. Initialize Firebase
  await Firebase.initializeApp(
    // 3. Use the options from our generated file
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // 3. Run the app wrapped with our CartProvider
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );

  // 4. Remove the splash screen after app is ready
  FlutterNativeSplash.remove();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
  // Use AuthWrapper so the app shows the correct screen based on auth state
  home: const AuthWrapper(),
    );
  }
}
