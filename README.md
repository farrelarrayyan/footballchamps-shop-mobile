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