# Car Showroom App

## Deskripsi Aplikasi

Car Showroom App adalah aplikasi Flutter sederhana yang dibuat untuk memenuhi tugas UTS Mobile Programming.

Aplikasi ini memiliki fitur login, lupa password, dan dashboard showroom mobil dengan tampilan modern dan sederhana.

---

## Fitur Aplikasi

### 1. Login Screen
- Input email dan password
- Validasi form
- Show / hide password
- Loading indicator
- Snackbar login berhasil / gagal
- Navigasi ke dashboard

### 2. Forgot Password Screen
- Input email
- Validasi email
- Loading state
- Dialog reset password
- Kembali ke login

### 3. Dashboard Screen
- Menampilkan data user login
- List mobil showroom
- Card mobil dengan gambar
- Logout
- Bottom Navigation Bar

---

## Screenshot

### Login Screen

![Login](assets/images/login.jpg)

---

### Forgot Password

![Forgot](assets/images/forgot.jpg)

---

### Dashboard

![Dashboard](assets/images/dashboard.jpg)

---

## Teknologi yang Digunakan

- Flutter
- Dart
- Material Design

---

## Struktur Folder

```text
lib/
│
├── main.dart
│
├── models/
│   └── car_model.dart
│
├── screens/
│   ├── login_screen.dart
│   ├── forgot_password_screen.dart
│   └── dashboard_screen.dart
│
├── utils/
│   └── validators.dart
│
└── widgets/
    └── custom_text_field.dart
```

---

## Cara Menjalankan Project

### 1. Clone Repository

```bash
git clone LINK_GITHUB_KAMU
```

### 2. Masuk ke Folder Project

```bash
cd car_showroom_app
```

### 3. Install Dependency

```bash
flutter pub get
```

### 4. Jalankan Aplikasi

```bash
flutter run
```

---

## Login Demo

```text
Email    : admin@test.com
Password : Admin123
```

---

## Package yang Digunakan

```yaml
dependencies:
  flutter:
    sdk: flutter
```

---

## Author

Nama  : Ni Komang Tania Puspita Sari  
NIM   : 2401010473  
Kelas : M