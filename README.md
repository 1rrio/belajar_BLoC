# Flutter BLoC Counter App

Aplikasi Flutter sederhana yang dibuat untuk mempelajari konsep **State Management menggunakan BLoC (Business Logic Component)**.

## Deskripsi

Project ini menunjukkan perbedaan antara pengelolaan state menggunakan `setState()` dan menggunakan pola **BLoC**. Selain itu, project ini juga mendemonstrasikan penggunaan:

* BlocBuilder
* BlocListener
* BlocConsumer
* BlocObserver

## Fitur

* Menambah nilai counter
* Mengurangi nilai counter
* Menampilkan perubahan state menggunakan BLoC
* Menampilkan SnackBar saat terjadi perubahan state
* Monitoring event dan state menggunakan BlocObserver

## Dependency

Tambahkan dependency berikut pada file `pubspec.yaml`:

```yaml
dependencies:
  flutter:
    sdk: flutter

  cupertino_icons: ^1.0.8
  flutter_bloc: ^9.1.1
  equatable: ^2.0.8
```

## Persyaratan Sistem

* Flutter 3.35 atau lebih baru
* Dart SDK 3.11 atau lebih baru

## Instalasi

Clone repository:

```bash
git clone <url-repository>
```

Masuk ke folder project:

```bash
cd flutter_post_bloc_ti4ta
```


Install package yang digunakan pada project:

```bash
flutter pub add flutter_bloc
flutter pub add bloc
flutter pub add dio
```

Kemudian jalankan:

```bash
flutter pub get
```

Jalankan aplikasi:

```bash
flutter run
```

## Struktur Project

```text
lib/
│
├── bloc/
│   ├── counter_bloc.dart
│   ├── counter_event.dart
│   ├── counter_state.dart
│   ├── my_observer.dart
│   └── bloc_imports.dart
│
├── screen/
│   ├── home_screen.dart
│   ├── home_screen_blocbuilder.dart
│   ├── home_screen_bloclistener.dart
│   └── home_screen_blocconsumer.dart
│
└── main.dart
```

## Penjelasan Komponen BLoC

### Event

Event digunakan untuk mengirim aksi dari UI ke BLoC.

Contoh:

* CounterIncrementEvent
* CounterDecrementEvent

### State

State digunakan untuk menyimpan kondisi aplikasi saat ini.

Contoh:

* CounterInitial
* IncrementState
* DecrementState

### Bloc

BLoC bertugas menerima event dan menghasilkan state baru.

Contoh alur:

1. Tombol Tambah ditekan.
2. CounterIncrementEvent dikirim ke CounterBloc.
3. CounterBloc memproses event.
4. State baru dikirim ke UI.
5. UI diperbarui secara otomatis.

## Implementasi yang Dipelajari

### 1. StatefulWidget

Menggunakan `setState()` untuk mengubah nilai counter secara langsung.

### 2. BlocBuilder

Digunakan untuk membangun ulang (rebuild) tampilan ketika state berubah.

### 3. BlocListener

Digunakan untuk menjalankan aksi tertentu ketika state berubah, seperti:

* Menampilkan SnackBar
* Navigasi halaman
* Menampilkan Dialog

### 4. BlocConsumer

Gabungan antara BlocBuilder dan BlocListener dalam satu widget.

## Bloc Observer

Project ini menggunakan `MyBlocObserver` untuk memantau:

* Event yang masuk
* Perubahan state
* Transition state
* Error yang terjadi

Fitur ini sangat membantu saat proses debugging.

## Tujuan Pembelajaran

Melalui project ini, mahasiswa dapat memahami:

* Konsep dasar State Management
* Pola arsitektur BLoC
* Alur Event → Bloc → State
* Penggunaan BlocBuilder
* Penggunaan BlocListener
* Penggunaan BlocConsumer
* Teknik debugging menggunakan BlocObserver

## Author

Project latihan Flutter BLoC Dasar.
