<h2>Firebase setup instruction</h2>


1. Create a Firebase project using the Firebase Console.
2. Enable Firebase Authentication and select Email/Password authentication.
3. Create a Cloud Firestore database in test mode.
4. Add an Android app to the Firebase project using the application ID from the android/app/build.gradle file.
5. Download the google-services.json file and place it inside the android/app directory of the Flutter project.
6. Ensure the required Firebase dependencies are added in the pubspec.yaml file.
7. Run flutter pub get to fetch dependencies.
8. Run the application using flutter run.