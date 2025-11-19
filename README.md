Nama : Furqon Hakiki
NIM / Kelas : 231080200005 / 5B1
Mata Kuliah : Pemrograman Mobile

---

UTS

Anda diminta membuat ancangan aplikasi Flutter bernama “MyShop Mini”.
Aplikasi memiliki fitur dasar :

1. Halaman Homee berisi daftar kategori (misal : Makanan; Minuman; Elektronik).
2. Ketika kategori ditekan, aplikasi berpindah ke halaman ProductList, menampilkan daftar produk dalam bentuk Grid.
3. Ketika salah satu produk diklik, aplikasi berpindah ke ProductDetail yang hanya menampilkan ikon produk, nama, dan harganya.
4. Tulis widget yang digunakan dalam membangun project tersebut beserta fungsinya!

Jawab

4.

### Widget Layout & Struktur

| Nama Widget               | Fungsi                                                       |
| ------------------------- | ------------------------------------------------------------ |
| **Scaffold**              | Widget dasar struktur halaman Material Design                |
| **Container**             | Widget serbaguna untuk layout, padding, margin, dan dekorasi |
| **Column**                | Menyusun widget secara vertikal (atas ke bawah)              |
| **Row**                   | Menyusun widget secara horizontal (kiri ke kanan)            |
| **Expanded**              | Mengisi ruang tersisa dalam Row/Column                       |
| **Padding**               | Menambahkan ruang kosong di sekitar widget                   |
| **SizedBox**              | Menambahkan ruang kosong dengan ukuran tetap                 |
| **SafeArea**              | Memastikan konten tidak tertutup area sistem                 |
| **Spacer**                | Mengisi ruang untuk mendorong widget lain                    |
| **SingleChildScrollView** | Membuat konten dapat di-scroll                               |
| **Center**                | Memusatkan child widget di tengah parent                     |

### Widget Material Design

| Nama Widget           | Fungsi                                       |
| --------------------- | -------------------------------------------- |
| **MaterialApp**       | Widget root aplikasi dengan tema dan routing |
| **ThemeData**         | Mengatur tema global aplikasi                |
| **ColorScheme**       | Menentukan skema warna aplikasi              |
| **TextTheme**         | Mengatur style teks default                  |
| **CardTheme**         | Mengatur style default untuk Card            |
| **AppBarTheme**       | Mengatur style default untuk AppBar          |
| **Material**          | Widget Material Design dengan efek Material  |
| **InkWell**           | Widget dengan efek ripple saat di-tap        |
| **SnackBar**          | Menampilkan pesan notifikasi singkat         |
| **ScaffoldMessenger** | Mengelola dan menampilkan SnackBar           |

### Widget Animasi

| Nama Widget                        | Fungsi                                       |
| ---------------------------------- | -------------------------------------------- |
| **AnimationController**            | Mengontrol animasi dengan durasi dan nilai   |
| **SingleTickerProviderStateMixin** | Menyediakan Ticker untuk AnimationController |
| **Animation**                      | Menyimpan nilai animasi yang berubah         |
| **CurvedAnimation**                | Menerapkan kurva timing pada animasi         |
| **Tween**                          | Menentukan range nilai animasi (begin-end)   |
| **FadeTransition**                 | Animasi fade (menghilang/muncul)             |
| **ScaleTransition**                | Animasi scale (membesar/mengecil)            |
| **SlideTransition**                | Animasi slide (geser)                        |
| **TweenAnimationBuilder**          | Membangun animasi secara deklaratif          |
| **Transform.scale**                | Mengubah ukuran widget dengan scaling        |
| **Opacity**                        | Mengatur transparansi widget                 |
| **AnimatedBuilder**                | Membangun ulang widget saat animasi berubah  |
| **Interval**                       | Mengatur bagian animasi yang digunakan       |

### Widget Input & Interaksi

| Nama Widget                | Fungsi                                     |
| -------------------------- | ------------------------------------------ |
| **TextField**              | Widget input teks untuk user               |
| **TextEditingController**  | Controller untuk mengelola state TextField |
| **InputDecoration**        | Mengatur tampilan dan styling TextField    |
| **GestureDetector**        | Mendeteksi gesture (tap, drag, dll)        |
| **IconButton**             | Tombol dengan icon yang dapat di-tap       |
| **ValueListenableBuilder** | Membangun ulang widget saat nilai berubah  |

### Widget Navigasi

| Nama Widget          | Fungsi                                       |
| -------------------- | -------------------------------------------- |
| **Navigator**        | Mengelola stack navigasi aplikasi            |
| **PageRouteBuilder** | Membuat custom route dengan animasi transisi |

### Widget Styling & Dekorasi

| Nama Widget                | Fungsi                                        |
| -------------------------- | --------------------------------------------- |
| **BoxDecoration**          | Mengatur dekorasi visual untuk Container      |
| **LinearGradient**         | Membuat gradient linear dengan beberapa warna |
| **BoxShadow**              | Menambahkan shadow (bayangan) pada widget     |
| **BorderRadius**           | Mengatur sudut melengkung pada widget         |
| **RoundedRectangleBorder** | Membuat border dengan sudut melengkung        |

### Widget Utility

| Nama Widget                                   | Fungsi                                         |
| --------------------------------------------- | ---------------------------------------------- |
| **Text**                                      | Menampilkan teks pada layar                    |
| **Icon**                                      | Menampilkan icon Material Design               |
| **GridView.builder**                          | Menampilkan grid layout dengan lazy loading    |
| **SliverGridDelegateWithFixedCrossAxisCount** | Mengatur layout grid dengan kolom tetap        |
| **BouncingScrollPhysics**                     | Memberikan efek bouncing saat scroll           |
| **Flexible**                                  | Membuat widget fleksibel dalam Row/Column      |
| **SystemChrome**                              | Mengatur tampilan sistem UI                    |
| **SystemUiOverlayStyle**                      | Mengatur style status bar dan navigation bar   |
| **Timer**                                     | Menjalankan fungsi setelah delay tertentu      |
| **Curves**                                    | Menentukan kurva timing untuk animasi          |
| **Offset**                                    | Menentukan posisi 2D (x, y)                    |
| **EdgeInsets**                                | Menentukan padding dan margin                  |
| **Alignment**                                 | Menentukan posisi alignment widget             |
| **MainAxisAlignment**                         | Mengatur alignment utama dalam Row/Column      |
| **CrossAxisAlignment**                        | Mengatur alignment cross-axis                  |
| **TextAlign**                                 | Mengatur alignment teks                        |
| **TextOverflow**                              | Mengatur penanganan teks yang terlalu panjang  |
| **TextStyle**                                 | Mengatur style teks (font, size, color)        |
| **FontWeight**                                | Mengatur ketebalan font                        |
| **Color**                                     | Menentukan warna untuk widget                  |
| **BoxShape**                                  | Menentukan bentuk Container (circle/rectangle) |
