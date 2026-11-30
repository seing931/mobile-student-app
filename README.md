Installation:
________________

1.Git

2.VS Code

3.Flutter extension (https://docs.flutter.dev/install/manual)

4.Flutter SDK (https://docs.flutter.dev/platform-integration/android/setup)

5.Android Studio (https://developer.android.com/studio)

PS D:\student_app> flutter doctor

Doctor summary (to see all details, run flutter doctor -v):

[√] Flutter (Channel stable, 3.44.8, on Microsoft Windows [Version
    10.0.19045.6466], locale en-MY)
    
[√] Windows Version (10 Pro 64-bit, 22H2, 2009)

[√] Android toolchain - develop for Android devices (Android SDK version 36.0.0)

[√] Chrome - develop for the web

[√] Visual Studio - develop Windows apps (Visual Studio Community 2026 18.8.2)

[√] Connected device (3 available)

[√] Network resources


1.PS D:\student_app>npm install -g firebase-tools

2.PS D:\student_app>firebase login

3.Open Firebase Console(https://console.firebase.google.com/), select Add project, enter the project name, then follow the wizard until the project is complete.

4.PS D:\student_app>flutterfire configure

i Found 1 Firebase projects.                                                                                              
✔ Select a Firebase project to configure your Flutter application with · student-app-f3a8b (student-app)                  
? Which platforms should your configuration support (use arrow keys & space to select)? ›                                 
✔ android                                                                                                                 
✔ ios                                                                                                                     
  macos                                                                                                                   
  web                                                                                                                     
  windows                                                   

>Firebase configuration file lib\firebase_options.dart generated successfully

PS D:\student_app>flutter pub add firebase_core

PS D:\student_app>flutter pub add cloud_firestore
