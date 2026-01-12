🧪 Flutter Version

Flutter Channel: stable

Flutter Version: 3.35.7

Operating System: Windows

====================================================================================

⚙️ Project Setup Steps



Clone the repository or extract the ZIP file



Open the project in VS Code or Android Studio



Run the following command to install dependencies:



flutter pub get





Connect an Android device or start an emulator



Run the app using:



flutter run

============================================================

📦 APK Build \& Installation Steps

Generate APK

flutter build apk --release



Install APK



Navigate to:



build/app/outputs/flutter-apk/app-release.apk





Transfer the APK to an Android device



Enable Install from unknown sources



Tap the APK to install



==================================================

App Navigation Flow

---------------------------------

Splash Screen



Displays app name



Automatically navigates after 2 seconds

--------------------------------------------------

Signup Screen



Input fields:



Email



Password



Age



Gender



Basic form validation



On submit → navigates to Home screen

---------------------------------------------------



Home Screen (Profile Feed)



Displays list of user profiles in card format



User can:



&nbsp;Like a profile



&nbsp;Dislike a profile

===============================================================

Favorites Screen :- on heart icon tap from app bar



Shows list of liked profiles



User can select a match to open chat

=========================================================

Chat Screen



Dummy chat UI (left-right message alignment)



No real-time messaging or backend logic

