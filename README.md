Farrel Arrayyan Adrianshah - 2406406710 - PBP C

# [Tugas 7]
**1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.**

--> *Widget tree* merupakan representasi logis dari susunan keseluruhan *widget* dalam sebuah UI. Setiap *widget* dalam *widget tree* direpresentasikan oleh sebuah *node* yang disusun secara hierarkis. *Widget tree* ini disusun untuk memberikan informasi struktural yang akan digunakan dalam bagian *rendering*.

Hubungan *parent–child* dalam *widget tree*:
- **Parent** “membungkus” child dan memberi aturan seperti *padding, alignment,* dan *constraints*. Misal: *widget* ```Column```
- **Child** “mengisi” ruang sesuai aturan parent dan menggambar UI-nya. Misal: *widget* ```Text``` yang dimasukkan ke dalam ```Column```

Dapat disimpulkan bahwa *parent* mengendalikan tampilan dari *child*.

**2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.**

- **MaterialApp**: *Widget* dasar aplikasi. *Widget* ini mengatur tema, judul, dan halaman awal aplikasi.
- **Themedata, ColorScheme**: Menentukan gaya untuk seluruh apikasi (seperti warna dan tipografi).
- **Scaffold**: Kerangka yang memebrikan struktur dasar halaman, seperti ````AppBar```` (bilah atas) dan ````body```` (isi halaman).
- **AppBar**: Bagian atas layar yang menampilkan judul aplikasi.
- **Text**: *Widget* untuk menampilkan semua teks di aplikasi.
- **Padding**: Memberi jarak di sekeliling ```body``` halaman agar konten tidak menempel di tepi layar.
- **Column**: Menyusun *widget*-*widget* di dalamnya secara vertikal dalam sebuah kolom.
- **Row**: Menyusun *widget*-*widget* di dalamnya secara horizontal dalam sebuah baris.
- **SizedBox**: Membuat kotak kosong dengan ukuran tertentu untuk memberikan jarak antar *widget*.
- **Center**: Menempatkan *widget* anaknya di tengah layar.
- **GridView**: Menampilkan daftar item dalam bentuk grid.
- **Card**: Membuat kotak dengan tampilan seperti kartu yang memiliki bayangan.
- **Container**: Kotak serbaguna yang bisa diatur ukuran, warna, dan jaraknya.
- **Material**: Memberikan properti fisik seperti warna latar belakang dan bentuk (borderRadius).
- **InkWell**: Membuat *widget* anaknya bisa diklik dan menampilkan efek *ripple* saat ditekan.
- **Icon**: Menampilkan ikon, seperti ```Icons.shelves``` (ikon rak) dan ```Icons.person``` (ikon orang).
- **MyApp**: *root* aplikasi yang membungkus ```MaterialApp```
- **MyHomePage**: Widget untuk halaman menu utama aplikasi.
- **InfoCard**: Widget untuk menampilkan kartu info (NPM, Nama, Kelas)
- **ItemCard**: Widget untuk tombol-tombol dalam grid.

**3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.**

--> ```MaterialApp``` adalah widget pembungkus utama untuk aplikasi yang menggunakan gaya Material Design (gaya desain standar dari Google). Fungsi utamanya adalah menyediakan semua layanan dasar yang dibutuhkan aplikasi, seperti navigasi, tema, dan lokalisasi.

Widget ini sering digunakan sebagai widget root karena banyak *widget-widget* lainnya yang membutuhkan fitur dan konteks Material yang disediakan oleh ```MaterialApp```.

**4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?**

--> StatelessWidget (Widget **Statis**)
- Widget yang tidak bisa berubah setelah dibuat (*immutable*). Tampilannya murni bergantung pada data yang diberikan oleh *parent*-nya.
- Digunakan saat tampilan widget tersebut tidak akan pernah berubah karena interaksi pengguna.
- Contoh dalam aplikasi ini: ```MyApp```, ```MyHomePage```, ```InfoCard```, dan ```ItemCard```. Semuanya adalah ```StatelessWidget``` karena mereka hanya menampilkan data (seperti nama, NPM, atau nama item) dan tidak menyimpan *state*.

--> StatefulWidget (Widget **Dinamis**)
- Widget yang bisa berubah tampilannya selama digunakan, memiliki *state* yang bisa diubah (*mutable*).
- Digunakan saat widget perlu bereaksi terhadap input pengguna atau perubahan data internal.
- Contoh: ```Checkbox``` (bisa dicentang/tidak), ```TextField``` (bisa diketik), atau halaman yang menampilkan counter yang bertambah saat tombol ditekan.

**5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?**

--> ```BuildContext``` adalah penunjuk posisi suatu *widget* di dalam *widget tree*. Setiap *widget* memiliki ```build(BuildContext context)```-nya sendiri. Parameter ```context``` adalah yang memberi tahu lokasi widget tersebut di dalam *widget tree* . ```BuildContext``` penting karena ```context``` digunakan untuk mencari widget lain yang berada di atas (*parent*-nya) di dalam pohon.

Di metode ```build(BuildContext context)```, ```context``` digunakan dalam beberapa bagian:
- ```Theme.of(context).colorScheme.primary```: ```context``` memberikan informasi dari *widget tree*, khususnya disini adalah *widget* ```ThemeData``` di ```MaterialApp``` terkait warna primer yang digunakan aplikasi.
- ```ScaffoldMessenger.of(context).showSnackBar(...)```: ```context``` mencari ```ScaffoldMessenger``` terdekat ke atas, dan menggunakannya untuk menampilkan ```SnackBar```.

**6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".**

--> **Hot reload**
- Menyuntikkan perubahan kode baru ke proses yang sedang berjalan.
- *State* UI dipertahankan (nilai counter, posisi scroll, isi form tetap).
- Cepat untuk perubahan tampilan & logika ringan.

--> **Hot restart**
- Menjalankan ulang aplikasi dari ```main()```, menghilangkan semua *state* di memori.
- Cocok saat terdapat perubahan besar atau menyentuh inisialisasi awal, saat *hot reload* tidak berefek, atau saat ingin menguji aplikasi dalam keadaan bersih.
- Lebih lambat dibandingkan *hot reload*.


# [Tugas 8]
**1. Jelaskan perbedaan antara Navigator.push() dan Navigator.pushReplacement() pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop kamu?**

--> ```Navigator.push()```: Menumpuk halaman baru di atas halaman sekarang. Halaman sebelumnya **tidak dihapus** dari stack dapat diakses dengan tombol *back* atau melalui ```Navigator.pop```.

Sebaiknya ini dipakai dalam navigasi halaman baru seperti dari halaman **Home** ke **Form Create Product**. Sehingga, pengguna bisa kembali ke halaman *home* tanpa menyimpan produk jika mau.

--> ```Navigator.pushReplacement()```: Mengganti halaman sekarang dengan halaman baru. Halaman lama **dihapus** dari stack dan tidak bisa dikembalikan dengan tombol *back*.

Sebaiknya ini dipakai saat menyelesaikan suatu aksi, seperti setelah berhasil submit form (jika halaman lihat produk sudah selesai). Hal ini dilakukan sehingga pengguna tidak dapat kembali ke halaman form yang sudah disubmit sebelumnya.

**2. Bagaimana kamu memanfaatkan hierarchy widget seperti Scaffold, AppBar, dan Drawer untuk membangun struktur halaman yang konsisten di seluruh aplikasi?**
- ```Scaffold```: Sebuah widget kerangka dasar yang menyediakan struktur visual standar untuk sebuah halaman. ```Scaffold``` menyediakan *slot* properti untuk elemen umum seperti appBar, body, dan drawer.
- ```AppBar```: Widget yang ditempatkan di properti ```appBar``` milik ```Scaffold```. Ini adalah bilah atas halaman yang umumnya berisi judul halaman (seperti di ```menu.dart``` dan ```productlist_form.dart```) dan tombol untuk membuka Drawer.
- ```Drawer```: Widget yang ditempatkan di properti ```drawer``` milik ```Scaffold```. Ini adalah panel navigasi samping yang bisa dikeluarkan dengan tombol *hamburger menu* di atas kiri layar.

Dalam aplikasi ini, agar struktur halaman konsisten, dibuat satu widget ```LeftDrawer``` yang akan dipanggil dan digunakan kembali di properti ```drawer``` pada ```Scaffold``` di setiap halaman utama (seperti di ```menu.dart``` dan ```productlist_form.dart```). Dengan cara ini, semua halaman memiliki menu navigasi samping yang sama.

**3. Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti Padding, SingleChildScrollView, dan ListView saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.**

--> **Padding**:
- **Kelebihan**: Memberikan ruang kosong atau jarak di sekeliling *child widget*-nya.
- **Contoh penggunaan**: Di ```productlist_form.dart```, setiap ```TextFormField``` dibungkus dengan ```Padding``` yang mencegah field input saling menempel satu sama lain dan juga memberi jarak dari tepi layar, sehingga antarmuka terlihat lebih rapi dan tidak sempit.

--> **SingleChildScrollView**:
- **Kelebihan**: Membuat *child widget*-nya dapat di-scroll jika ukurannya melebihi layar.
- **Contoh penggunaan**: Di ```productlist_form.dart```, ```SingleChildScrollView``` membungkus ```Column``` yang berisi semua ```TextFormField```. Ini sangat penting untuk mencegah *render overflow error* (contohnya saat keyboard virtual ditampilkan). Pengguna tetap dapat men-scroll ke atas dan ke bawah untuk mengakses semua field dalam form.

--> **ListView**:
- **Kelebihan**: ```ListView``` adalah widget yang secara bawaan menyusun *children*-nya dalam daftar yang bisa di-scroll. Mirip dengan kombinasi widget ```Column``` + ```SingleChildScrollView```.
- **Contoh penggunaan**: Pada ```left_drawer.dart```, ```ListView``` digunakan sebagai child utama dari ```Drawer```. ```ListView``` ini berisi ```DrawerHeader``` dan semua ```ListTile``` (menu "Home" dan "Create Product"). Penggunaan ini memastikan bahwa jika ditambahkan lebih banyak menu di drawer hingga melebihi tinggi layar, daftar menu tersebut dapat di-*scroll* oleh pengguna dan tidak akan menyebabkan overflow error.

**4. Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop memiliki identitas visual yang konsisten dengan brand toko?**
- Pengaturan tema aplikasi dipusatkan di ```main.dart``` dalam widget ```ThemeData```.
- Properti ```colorScheme``` digunakan untuk mendefinisikan palet warna. ```primarySwatch: Colors.orange``` menetapkan warna oranye sebagai warna utama *brand* (sesuai dengan aplikasi web sebelumnya).
- Flutter secara otomatis menggunakan ```primarySwatch``` ini untuk mewarnai berbagai komponen. Inilah sebabnya ```AppBar``` di ```menu.dart``` dan ```DrawerHeader``` di ```left_drawer.dart``` secara otomatis mendapatkan warna oranye dari tema, tanpa perlu mengaturnya secara manual di setiap widget.
- Tema widget ```appBar``` juga diatur menggunakan widget ```AppBarTheme``` tepat setelah properti ```colorScheme```. ```AppBarTheme``` disini merubah tombol *hamburger menu* menjadi berwarna hitam.
- Pengaturan *brightness*: ```Brightness.dark``` dan ```scaffoldBackgroundColor``` di ```ThemeData``` juga memastikan bahwa seluruh aplikasi memiliki tampilan *dark mode* yang seragam.


# [Tugas 9]
**1. Jelaskan mengapa kita perlu membuat model Dart saat mengambil/mengirim data JSON? Apa konsekuensinya jika langsung memetakan Map<String, dynamic> tanpa model (terkait validasi tipe, null-safety, maintainability)?**
- **Validasi Tipe Data**: Model seperti ```ProductEntry``` memaksa data untuk memiliki tipe yang benar. Saat ```ProductEntry.fromJson``` dipanggil, fungsi secara eksplisit mengubah ```json["price"]``` (yang bisa jadi apa saja) menjadi tipe ```int``` (angka). Jika menggunakan ```Map```, data yang didapat (```map['price']```) bisa saja berupa teks "```10000```" dan dapat menimbulkan error dalam aplikasi.
- **Null Safety**: Model mendefinisikan properti apa saja yang wajib ada. Misalnya, jika JSON tidak mengirim data ```name```, ```ProductEntry.fromJson``` akan gagal saat parsing. Jika menggunakan ```Map```, ```map['name']``` akan bernilai ```null``` dan bisa menyebabkan error nanti di bagian tampilan saat dijalankan.
- **Maintainability**: Jika ada perubahan atribut (misalnya, ```is_popular``` diganti menjadi ```is_featured```), perbaikan hanya perlu dilakukan di satu tempat yaitu ```product_entry.dart``` (pada bagian ```fromJson``` dan ```toJson```). Jika menggunakan ```Map```, pencarian dan penggantian teks ```is_popular``` harus dilakukan di setiap file yang menggunakannya.

**2. Apa fungsi package http dan CookieRequest dalam tugas ini? Jelaskan perbedaan peran http vs CookieRequest.**
- **Package http**: Merupakan *package* dasar untuk komunikasi jaringan yang dapat mengirim (POST) dan meminta (GET) data ke sebuah alamat URL. Namun, ```http``` tidak memiliki "ingatan".
- **Package CookieRequest**: Merupakan wrapper dari *package* ```pbp_django_auth``` yang dibangun di atas ```http```. Peran utamanya adalah manajemen sesi (menyimpan cookie, menyediakan fungsi login/register/logout).
- **Perbedaannya**: Saat ```request.login``` di ```login.dart``` dipanggil, ```CookieRequest``` tidak hanya mengirim data login, tetapi juga secara otomatis menyimpan cookie sesi yang dikirim kembali oleh Django saat login berhasil. Nanti, saat ```request.get``` di ```product_entry_list.dart``` dipanggil, ```CookieRequest``` secara otomatis melampirkan cookie yang tersimpan itu. Inilah cara Django mengenali siapa yang meminta data. Jika hanya menggunakan ```http```, setiap permintaan tidak diikuti dengan informasi pengguna.

**3. Jelaskan mengapa instance CookieRequest perlu untuk dibagikan ke semua komponen di aplikasi Flutter.**
- *Cookie* yang didapat setelah login adalah "kunci" yang mengidentifikasi identitas pengguna. Kunci ini harus bisa diakses oleh setiap halaman yang membutuhkan otentikasi.
- ```Provider``` yang ada di ```main.dart``` menciptakan satu *instance* ```CookieRequest``` dan membagikannya ke seluruh aplikasi. Ini memastikan bahwa *instance* yang menyimpan cookie di ```login.dart``` adalah *instance* yang sama persis dengan yang digunakan untuk mengakses halaman lainnya (misalnya di halaman daftar produk, identitas pengguna dipakai untuk *filtering My Products* ).

**4. Jelaskan konfigurasi konektivitas yang diperlukan agar Flutter dapat berkomunikasi dengan Django. Mengapa kita perlu menambahkan 10.0.2.2 pada ALLOWED_HOSTS, mengaktifkan CORS dan pengaturan SameSite/cookie, dan menambahkan izin akses internet di Android? Apa yang akan terjadi jika konfigurasi tersebut tidak dilakukan dengan benar?**

--> ```10.2.2.2``` pada ```ALLOWED HOSTS```:
- Android Emulator berjalan di lingkungan virtualnya sendiri. Dari dalam emulator, alamat localhost atau ```127.0.0.1``` merujuk ke emulator itu sendiri, bukan ke komputer utama tempat server Django berjalan. ```10.0.2.2``` adalah alamat khusus yang disediakan emulator untuk merujuk ke komputer secara lokal.
- Pengaturan ```ALLOWED_HOSTS``` di Django harus berisi ```10.0.2.2``` agar Django mengizinkan permintaan dari alamat tersebut. Jika tidak, Django akan menolak permintaan.

--> **Akses Internet (Android)**:
- Sistem operasi Android mengisolasi aplikasi demi keamanan. Secara default, aplikasi tidak diizinkan mengakses internet. Izin ```android.permission.INTERNET``` di file ```AndroidManifest.xml``` adalah permintaan eksplisit agar OS mengizinkan aplikasi melakukan koneksi jaringan.
- Jika izin ini tidak ada, semua upaya koneksi jaringan akan diblokir oleh sistem operasi sebelum sempat mencapai server Django.

--> **CORS dan pengaturan Cookie**:
- Untuk mengakses server Django dari origin lain (misalnya aplikasi Flutter), Django perlu diizinkan lewat ```CORS```.
- Untuk login, Django mengirim cookie sesi (sessionid). Pengaturan ```SameSite``` dan *flag* ```cookie``` menentukan apakah *cookie* itu akan dikirim balik saat Flutter melakukan request berikutnya.
- Jika konfigurasinya salah, pengguna akan menerima pesan “berhasil login”, tapi karena cookie tidak pernah terkirim, setiap request berikutnya dianggap belum login.

**5. Jelaskan mekanisme pengiriman data mulai dari input hingga dapat ditampilkan pada Flutter.**
- **Permintaan**: Saat halaman ```ProductEntryListPage``` dibuka, widget ```FutureBuilder``` langsung dieksekusi dan memanggil fungsi ```fetchProduct```.
- **Proses Asinkron**: Fungsi ```fetchProduct``` menggunakan ```CookieRequest``` (yang membawa cookie login) untuk mengirim permintaan GET ke endpoint ```/json/``` milik Django.
- **Status Menunggu**: Selama menunggu balasan dari Django, FutureBuilder akan menampilkan ```CircularProgressIndicator``` (animasi loading berputar) di layar.
- **Penerimaan & Konversi**: Django membalas dengan data mentah berformat JSON. Fungsi ```fetchProduct``` kemudian menerima JSON ini, menguraikannya, dan melakukan looping. Untuk setiap item di dalam JSON, ```ProductEntry.fromJson``` dipanggil untuk mengubah data mentah menjadi objek ```ProductEntry```.
- **Penampilan**: Setelah semua data diubah menjadi ```List<ProductEntry>```, ```FutureBuilder``` menerima data ini melalui ```snapshot```. ```ListView.builder``` kemudian digunakan untuk membuat daftar widget ```ProductEntryCard```, satu untuk setiap objek ```ProductEntry```.
- **Detail**: Setiap ```ProductEntryCard``` menerima satu objek product dan menampilkan datanya. Saat kartu ini ditekan, aplikasi memicu ```Navigator.push``` untuk pindah ke ```ProductDetailPage```, sambil meneruskan objek product yang relevan untuk ditampilkan secara penuh.

**6. Jelaskan mekanisme autentikasi dari login, register, hingga logout. Mulai dari input data akun pada Flutter ke Django hingga selesainya proses autentikasi oleh Django dan tampilnya menu pada Flutter.**
--> **Registrasi**:
- Di ```register.dart```, data dari controller (```_usernameController```, ```_passwordController```, dll.) diambil.
- Saat tombol "Register" ditekan, ```request.postJson``` mengirim data ini ke endpoint ```/auth/register/``` Django.
- Django menerima JSON, memvalidasinya (misal: apakah username sudah ada, apakah password cocok), lalu membuat pengguna baru di database.
- Django mengirim balasan status (misal: ```{'status': 'success'}```).
- Flutter menerima balasan ini, menampilkan ```SnackBar``` "Successfully registered!", dan mengarahkan pengguna ke ```LoginPage```.

--> **Login**:
- Di ```login.dart```, data username dan password diambil dari controller.
- Metode ```request.login``` dipanggil, mengirim data ini ke endpoint ```/auth/login/``` Django.
- Django memverifikasi kredensial. Jika benar, Django membuat sesi di database dan mengirim balasan sukses bersama dengan header Set-Cookie yang berisi ID sesi.
- Package ```pbp_django_auth``` (melalui ```CookieRequest```) mendeteksi dan menyimpan cookie ini secara internal.
- Di Flutter, ```request.loggedIn``` kini bernilai ```true```. Aplikasi kemudian menampilkan SnackBar "Welcome..." dan menggunakan ```Navigator.pushReplacement``` untuk masuk ke ```MyHomePage``` (```menu.dart```).

--> **Proses Setelah Login (Terotentikasi)**:
- Kini, setiap kali ```CookieRequest``` yang sama digunakan (misalnya di ```product_entry_list.dart```), ia akan secara otomatis melampirkan cookie sesi yang tadi disimpan.
- Saat Django menerima permintaan dengan cookie ini, Django akan mencocokkannya dengan sesi di database dan mengetahui bahwa permintaan ini datang dari pengguna yang sudah terotentikasi.

--> **Logout**:
- Di ```menu.dart```, pengguna menekan card "Logout".
- ```ItemCard``` (dari ```product_card.dart```) mendeteksi ```item.name``` == "Logout" dan menjalankan logika ```onTap```.
- Fungsi ```request.logout``` dipanggil, mengirim permintaan ke endpoint ```/auth/logout/``` Django.
- Fungsi ```request.logout``` ini juga secara otomatis menghapus cookie sesi yang tersimpan di sisi Flutter.
- Django menerima permintaan ini dan mengakhiri sesi terkait di database, lalu mengirim kembali pesan konfirmasi (misal: ```{'status': true, 'message': ...}```).
- Di ```product_card.dart```, kode menerima respons ini, menampilkan ```SnackBar``` pesan logout ("See you again..."), dan memanggil ```Navigator.pushReplacement``` untuk mengarahkan pengguna kembali ke ```LoginPage```.

**7. Jelaskan bagaimana cara kamu mengimplementasikan checklist di atas secara step-by-step! (bukan hanya sekadar mengikuti tutorial).**
- Membuat app Django bernama ```authentication``` pada project Django FootballChamps Shop.
- Menginstal ```django-cors-headers``` ke venv Python dan menambahkannya ke ```requirements.txt```.
- Menambahkan authentication dan corsheaders ke ```INSTALLED_APPS``` di settings.py
- menambahkan middleware ```corsheaders.middleware.CorsMiddleware``` serta mengonfigurasi variabel ```CORS_ALLOW_ALL_ORIGINS```, ```CORS_ALLOW_CREDENTIALS```, ```CSRF_COOKIE_SECURE```, ```SESSION_COOKIE_SECURE```, ```CSRF_COOKIE_SAMESITE```, dan ```SESSION_COOKIE_SAMESITE``` di settings.py
- Menambahkan 10.0.2.2 ke ```ALLOWED_HOSTS``` agar dapat tersambung dengan emulator Android
- Menambahkan fungsi login, register, dan logout ke ```views.py``` app Django authentication
- Menambahkan URL untuk fungsi-fungsi views tersebut ke ```urls.py``` app dan menambahkan path URL app ke ```urls.py``` project.
- Menginstal package ```provider``` dan ```pbp_django_auth``` di project flutter.
- Buat root widget menyediakan CookieRequest ke semua child widget dengan membungkus method build di ```main.dart``` dengan ```Provider```.
- Mengimport package provider dan ```pbp_django_auth``` di ```main.dar```t.
- Membuat halaman login dan register dengan membuat file ```login.dart``` dan ```register.dart``` di direktori screens.
- Mengubah home dalam ```main.dart``` menjadi ```LoginPage```.
- Menggunakan web Quicktype untuk membuat model kustom untuk ```Product``` dengan menggunakan output JSON dari web app FootballChamps Shop.
- Menambahkan package http ke proyek Flutter dan menambahkan permisi internet ke aplikasi Android dengan menambahkan kode ```<uses-permission android:name="android.permission.INTERNET" />``` di ```AndroidManifest.xml```
- Menambahkan fungsi ```proxy_image``` di ```views.py``` app main projek Django dan menambahkan path ke ```urls.py```
- Membuat ```product_entry_card.dart``` dan ```product_entry_list.dart``` untuk keperluan menampilkan produk produk yang dikembalikan oleh endpoint JSON web app di aplikasi Flutter.
- Membuat routing untuk tombol "All Products" ke ```ProductEntryListPage```
- Membuat ```product_detail.dart``` untuk halaman detail produk yang disesuaikan dengan atribut yang dimiliki oleh model ```Product```.
- Menambahkan navigasi ke halaman detail produk (```product_detail.dart```) di halaman list produk (```product_entry_list.dart```).
- Membuat fungsi view ```create_product_flutter``` di ```views.py``` app main pada projek Django untuk menghubungkan form flutter dengan pembuatan produk di Django.
- Membuat ```productlist_form.dart``` yang berisi form untuk pembuatan produk.
- Mengimplementasi fitur logout di Flutter dengan menambahkan tombol Logout di ```product_card.dart``` dan mengubah perintah onTap pada widget Inkwell untuk menambahkan logika logout.
- Menyesuaikan tampilan agar serasi dengan desain web sebelumnya. ```Colors.orange``` diubah menjadi ```Colors.orange[700]``` yang lebih dekat dengan warna pada web app.
- Membuat logika filtering pada ```product_entry_list.dart``` untuk memfilter produk yang dimiliki user yang login saja.
- Membuat parameter opsional di ```ProductEntryListPage``` agar tombol "My Products" bisa langsung menampilkan list yang terfilter.
- Menambahkan logika pada ```productlist_form.dart``` untuk mengirimkan form ke endpoint ```create-flutter``` di Django untuk membuat produk baru.



