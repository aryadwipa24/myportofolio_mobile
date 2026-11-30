Nama : Arya Dwipa Wicaksana NPM : 2506623111 Kelas : PBP E

## Setup dan Instalasi

### 1. Prerequisites

Intsall:
- Flutter SDK
- Android SDK
- ADB

### 2. Clone Repository

```bash
git clone <URL_REPOSITORY_FLUTTER>
cd myportofolio_mobile
```

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Generate Model Serialization

Jalankan build_runner untuk menghasilkan file JSON serialization
seperti `project.g.dart` dan `education.g.dart`.

```bash
dart run build_runner build --delete-conflicting-outputs
```

### 5. Menjalankan Aplikasi

#### A. Django Lokal + Emulator Android

Pastikan `10.0.2.2` sudah terdapat dalam `ALLOWED_HOSTS`
pada `portofolio/settings.py`.

Terminal 1 (repository Django):

```bash
python manage.py runserver
```

Terminal 2 (repository Flutter):

```bash
flutter run
```

Secara default, aplikasi menggunakan API_BASE_URL
`http://10.0.2.2:8000`.

#### B. Django Lokal + Chrome / Flutter Web

Terminal 1 (repository Django):

```bash
python manage.py runserver
```

Terminal 2 (repository Flutter):

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

#### C. Django Lokal + Perangkat Android Fisik (via ADB)

Terminal 1 (repository Django):

```bash
python manage.py runserver
```

Terminal 2 (repository Flutter):

```bash
adb reverse tcp:8000 tcp:8000
flutter run --dart-define=API_BASE_URL=http://localhost:8000
```

#### D. Django yang Sudah Di-deploy (PWS / PaaS)

Untuk menjalankan aplikasi menggunakan backend Django
yang sudah di-deploy:

```bash
flutter run --dart-define=API_BASE_URL=https://<domain-django>
```

Untuk menghasilkan APK yang terhubung dengan backend
yang sudah di-deploy:

```bash
flutter build apk --dart-define=API_BASE_URL=https://<domain-django>
```

### API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/v1/projects/` | Mengambil daftar proyek |
| POST | `/api/v1/projects/` | Menambahkan proyek |
| GET | `/api/v1/educations/` | Mengambil daftar pendidikan |
| POST | `/api/v1/educations/` | Menambahkan riwayat pendidikan |
| POST | `/api/v1/auth/token/` | Mendapatkan token autentikasi |
| POST | `/api/v1/auth/logout/` | Logout dan menghapus token |

### Tugas 7
Saya menggunakan Gemini untuk membantu memahami penggunaan widget flutter

1. Widget tree adalah struktur yang menggambarkan bagaimana UI disusun didalam Flutter. Hubungan parent-child berarti suatu widget, yang sebagai parent, dapat memiliki widget lain di dalamnya sebagai child. Biasanya, parent sebagai wadah atau tempat menampung widget di bawahnya dan child berada di dalam wadah parentnya.

2. Widget yang digunakan:
- MaterialApp: Menjadi root yang mengatur theme, title, dan halaman awal aplikasi.
- Scaffold: Menyediakan Struktur dasar halaman Appbar dan Body.
- AppBar: menampilkan bar dibagian atas halaman aplikasi dengan title MyPortofolio.
- Text: Menampilakn text.
- Padding: Memberikan jarak di dalam widget.
- Column: menyusun child widget secara vertikal.
- Row: menyusun child widget secara horizontal.
- InfoCard: Menampilan nama, NPM, dan kelas.
- Card: Menampikan data dalam bentuk kartu.
- Center: Meletakkan widget dibagian tengah.
- ItemCard: Menampilkan tombol tambah, lihat, dan logout.
- InkWell: Membuat area widget dapat merespons saat diklik.
- Icon: Menampilkan icon.
- SnackBar: Menampilkan pesan popup sebentar di bawah layar.

3. MaterialApp berfungsi sebagai widget utama yang mengatur konfigurasi dasar Flutter, seperti title dan theme. Widget ini biasa digunakan sebagai root widget karena menjadi dasar dari struktur widget tree. Dengan MaterialApp menjadi root, widget-widget lainnya bisa mewarisi apa yang sudah ada di root.

4. StatelessWidget adalah widget yang tidak dapat diubah sehingga setelah di render, isi widget tidak akan berubah. Jika ingin menampilkan atau mengubah sesuatu, harus diganti dengan widget baru. Sedangkan, StatefulWidget adalah widget yang dapat diubah isi atau tampilannya secara dinamis tanpa harus mengganti dengan widget baru. 

StatelessWidget sebaiknya dipakai jiga tampilan widget ingin tetap dan tidak berubah, seperti untuk menampilkan nama, npm, atau hal lainnya yang tetap. Sedangkan StatefullWidget digunakan saat ingin isi atau tampilan widget dapat berubah secara dinamis jika ada interaksi atau ketentuan tertentu, seperti tampilan awal menampilkan 0 dan tombol tambah yang mana saat tombol tambah dipencet angka akan increment dan tampilan di layar mengikuti angka terbaru.

5. BuildContext adalah sebuah objek yang merpresentasikan lokasi suatu widget di dalam widget tree. BuildContext penting karena memungkinkan sebuah widget mengakses data-data yang disediakan oleh widget di atasnya. Penggunaannya seperti dapat mengakses warna yang sudah di sediakan di root seperti backgroundColor: Theme.of(context).colorScheme.primary yang ada di menu.dart MyHomePage fungsi build.

6. Hot reload adalah fitur Flutter untuk merefresh aplikasi untuk melihat perubahan yang sudah diimplementasikan di code tanpa harus menjalankan ulang aplikasi sepenuhnya, sedangkan hot restart akan menjalankan ulang aplikasi dari awal. Hot restart dipakai saat melakukan perubahan pada fungsi main() dan Full restart digunakan saat mengubah kode atau konfigurasi native Android/iOS, atau konfigurasi aplikasi web yang membutuhkan proses kompilasi ulang.

### Tugas 8
Saya Menggunakan Gemini AI untuk pengerjaan tugas ini di bagian bagaimana implementasi showDatePicker() dan logout.

1. Navigator.push menambahkan suatu route ke bagian paling atas dari stack route sehingga route yang baru saja ditambahkan akan ditampilkan ke user, Navigator.pushReplacement mirip seperti push tetapi dia juga menghapus route paling atas di stacknya dan menggantinya dengan route baru tanpa mengubah kondisi elemen stack yang berada di bawahnya, sedangkan Navigator.pop menghapus atau mengeluarkan route yang paling atas yang ditampilkan ke user dari stack route. 

Metode yang digunakan untuk membuka formulir adalah Navigator.push jika dari menu. Sedangkan, untuk ke Home menggunakan Navigator.pushReplacement yang menggantikan halaman sekarang ke Home melalui left drawer.

2. Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten karena mereka saling berkaitan, Scaffold berfungsi sebagai kerangka utama yang menyediakan tmpat untuk AppBar adn Drawer, AppBar Digunakan untuk menampilkan judul halaman dan mempertahankan navigasi bagian atas, sedangkan drawer membantu untuk berpindah halaman melalui menu. Contohnya, pada EducationForm saya menggunakan warna Colors.indigo untuk background AppBar dan Colors.white untuk foreground

3. Widget yang digunakan untuk mengatur formulir adalah column untuk menyusun input secara vertikal. Widget yang berfungsi mengatur jarak adalah Padding yang memberikan jarak di sekitar setiap input sehingga field tidak terlalu berdekatan dengan elemen lain. Widget penggulir ketika ruang layar terbatas adalah SsingleChildScrollView yang membuat layar bisa di scroll secara vertikal jika elemen tidak muat di layar.

4. GlobalKey<FormState> digunakan untuk mengakses dan mengelola state dari widget Form, seperti menjalankan validasi dan mereset form. Validator digunakan untuk memvalidasi input. Jika invalid, validator akan mengembalikan pesan kesalahan. Jika valid, validator akan mengembalikan null. Validate() digunankan untuk menjalankan validator yang terdapan di dalam Form. Method ini akan mengembalikan true jika valid atau false jika tidak.

Salah satu contohnya ada di validator untuk mengecek waktu mulai pendidikan yang valid, jika belum mamasukkan akan memberikan pesan wajib dimasukkan atau jika tanggal yang dimasukkan tidak valid seperti memasukkan tanggal di masa depan akan memberikan pesan bahwa harus tanggal hari ini atau sebelumnya, tidak bisa tanggal besok.

Validasi penting karena jika hanya mengandalkan jenis input atau papan ketik saja tidak menjamin data tersebut sesuai, valid, dan dapat diterima.

### Tugas 9
Saya Menggunakan Gemini AI untuk pengerjaan tugas ini di bagian cara untuk mengambil file gambar dari galeri dan mengirimkannya ke REST API agar dibuatkan education baru.

1. @JsonSerializable(fieldRename: FieldRename.snake) digunakan agar proses serialisasi dan deserialisasi JSON dapat dilakukan secara otomatis, sekaligus menyesuaikan penamaan atribut Dart yang menggunakan camelCase dengan Django REST Framework yang menggunakan snake_case. Sedangkan, @JsonKey(includeToJson: false) digunakan agar atribut tertentu tetap dapat diterima dari backend melalui fromJson(), tetapi tidak ikut dikirimkan ke backend melalui toJson(). Map tidak digunakan karena untuk mengurangi kesalahan penamaan fieldnya. Contoh bugnya adalah misalkan tidak memakai @JsonSerializable(fieldRename: FieldRename.snake), bisa saja field data yang dikirimkan adalah techStack padahal di Django mengenalnya tech_stack.

2. Future diinisialisasi di initstate() karena jika ditaruh di build maka setiap kali rebuild dapat menghasilkan Future baru dan mengirimkkan ulang HTTP request ke backend. Sedangkan initState() hanya dijalankan sekali untuk setiap instance State, HTTP request tidak dikirim ulang setiap kali terjadi rebuild. ApiException lebih baik daripada null karena dapat membedakan antara berhasil dan gagalnya HTTP request, sekaligus menyimpan informasi mengenai penyebab gagalnya. Sedangkan null tidak memberi tahu info sama sekali.

3. myportfolio_mobile menggunakan TokenAuthentication karena mobile app hanya mengakses backend melalui REST API dan tidak bergantung pada mekanisme cookie dan session browser. Ketika pengguna berhasil login, Django mengembalikan token yang kemudian disimpan dalam AuthState. Token tersebut disertakan pada header setiap request yang membutuhkan autentikasi. SessionAuthentication tetap diaktifkan pada backend agar web tetap dapat menggunakan authentication session.

4. Job build bertujuan untuk memastikan code dapat berjalan dengan benar sebelum aplikasi dikompilasi menjadi APK. Pemeriksaan yang dijalankan oleh very_good_workflows adalah build_runner untuk menghasilkan kode secara otomatis, dart format untuk memeriksa format penulisan kode, flutter analyze untuk melakukan analisis statis, flutter test untuk menjalankan pengujian, serta coverage check untuk memeriksa cakupan pengujian terhadap batas minimum yang ditentukan. Sedangkan, job build_apk untuk menghasilkan aplikasi Android dalam bentuk APK release yang dapat diunduh dan diinstal. Job ini hanya dijalankan apabila job build berhasil karena menggunakan needs: build. *.g.dart dimasukkan ke .gitignore karena untuk menghindari duplikat dan kemungkinan merge conflict pada saat dibuat otomatis melalui CI/CD.