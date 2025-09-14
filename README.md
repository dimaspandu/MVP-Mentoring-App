# MVP Mentoring App

MVP Mentoring App is a modern Flutter web-based platform for mentoring and MVP prototyping.  
It offers a clean and engaging UI for users to explore, book, and manage sessions with expert mentors.

**Live Demo:** [https://mvpmentoringapp.netlify.app/](https://mvpmentoringapp.netlify.app/)

---

## Features

- Discover mentors by expertise
- Book sessions with custom slot selection
- View and manage order history
- Clean, responsive UI with custom fonts and colors
- Developed using Flutter Web

---

## Screenshots

![Screenshot 1](screenshots/screenshot-1.png)  
![Screenshot 2](screenshots/screenshot-2.png)  

---

## Getting Started

This project is built with **Flutter 3.27.x** and **Dart 3.5.x**.  
Make sure you are using the latest stable Flutter SDK:

```sh
flutter --version
```

If you just cloned this repo:

```sh
flutter pub get
```

---

## Development

Run the app on Chrome:

```sh
flutter run -d chrome
```

Optional renderers:

```sh
# HTML renderer (lighter, may have text rendering differences)
flutter run -d chrome --web-renderer html --profile

# CanvasKit renderer (heavier, better for complex graphics)
flutter run -d chrome --web-renderer canvaskit --profile
```

---

## Build for Web

```sh
# Standard build
flutter build web

# Release build
flutter build web --release

# Force HTML renderer
flutter build web --web-renderer html --release

# Force CanvasKit renderer
flutter build web --web-renderer canvaskit --release
```

The build output will be located in `build/web/`.

---

## Notes

- If you migrate this project or add web support to another Flutter app:
  ```sh
  flutter create .
  ```
- App name has been updated to **MVP Mentoring App**.  
- Dependencies have been upgraded for Flutter 3.x compatibility.  
- Uses custom fonts (`Ubuntu`, `MajorMonoDisplay`) and SVG assets.

---

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)
- [Flutter Web Overview](https://docs.flutter.dev/platform-integration/web)
- [License: MIT License](LICENSE) 
