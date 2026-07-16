# 5TH Resource Recruit

Premium Flutter recruitment management application.

## Flow

Splash → Onboarding → Login ⇄ Registration  
Login → Forgot Password → OTP → Reset Password → Login  
Login → Dashboard (Jobs, Applicants, Messages, Profile)

## Structure

```
lib/
  main.dart
  theme/
  widgets/
  screens/          # one folder per feature (screen + data + widgets)
```

## Run

```bash
flutter pub get
flutter run -d chrome
```
