# PraktikumPemmobDart
repository untuk pengumpulan tugas

Diky Amarulloh (H1D023081) Shift F -> F

Penjelasan kode
Bagian 1 — Import Library
import 'dart:io';

Penjelasan:
Library dart:io digunakan agar program dapat:
Membaca input dari pengguna (stdin.readLineSync()),
Menampilkan output ke layar (stdout.write()),
Cocok untuk aplikasi berbasis console (CLI).

Bagian 2 — Kelas Product
class Product {
    .....
}
Penjelasan:
Kelas Product merepresentasikan produk yang dijual di toko.
Memiliki 3 atribut:
id → Nomor unik produk.
name → Nama produk.
price → Harga produk.
Konstruktor Product(this.id, this.name, this.price) digunakan untuk menginisialisasi data produk.
Method toString() digunakan agar saat objek produk diprint, tampil dalam format yang rapi

Bagian 3 — Kelas Cashier (Kasir)
Kelas ini mengelola logika utama dari sistem kasir:
Menyimpan daftar produk,
Mengatur keranjang belanja,
Menghitung total,
Melakukan checkout.

a. Daftar Produk & Keranjang
final List<Product> _availableProducts = [
  Product(1, 'Gula Pasir', 15000),
  Product(2, 'Minyak Goreng 1L', 20000),
  Product(3, 'Tepung Terigu', 12000),
  Product(4, 'Telur Ayam 1kg', 28000),
  Product(5, 'Beras 5kg', 65000),
];

Map<Product, int> _cart = {}; // Product: Quantity
Penjelasan:
_availableProducts → berisi produk yang tersedia di toko.
_cart → keranjang belanja dengan struktur:
{Product: jumlah_dibeli}
Misal: {Product('Gula Pasir', ...): 2} artinya membeli 2 gula pasir.

b. Menampilkan Produk
void displayProducts() {
  print('\n=======================================');
  print('          DAFTAR PRODUK TOKO');
  print('=======================================');
  _availableProducts.forEach((p) => print(p));
  print('=======================================\n');
}
Penjelasan:
Menampilkan semua produk di layar.
Menggunakan forEach untuk mencetak setiap produk memakai toString() dari kelas Product.

c. Menambah Produk ke Keranjang
void addToCart(int productId, int quantity) {
  try {
    Product product = _availableProducts.firstWhere((p) => p.id == productId);
    _cart[product] = (_cart[product] ?? 0) + quantity;
    print('\n Berhasil menambahkan $quantity x ${product.name} ke keranjang.');
  } catch (e) {
    print('\n Error: Produk dengan ID $productId tidak ditemukan.');
  }
}
Penjelasan:
firstWhere() mencari produk berdasarkan ID.
Jika produk ditemukan:
Ditambahkan ke _cart.
Jika sudah ada sebelumnya, jumlahnya ditambah.
Jika ID tidak ditemukan → menampilkan pesan error.

 d. Menghitung Total Belanja
double calculateTotal() {
  double total = 0.0;
  _cart.forEach((product, quantity) {
    total += product.price * quantity;
  });
  return total;
}
Penjelasan:
Mengalikan harga produk × jumlah beli untuk setiap item di keranjang.
Mengembalikan total keseluruhan belanja.

 e. Menampilkan Isi Keranjang
void displayCart() {
  print('\n=======================================');
  print('             KERANJANG BELANJA');
  print('=======================================');
  if (_cart.isEmpty) {
    print('Keranjang kosong.');
  } else {
    double subtotal = 0.0;
    _cart.forEach((product, quantity) {
      double itemTotal = product.price * quantity;
      subtotal += itemTotal;
      print('${product.name} (${product.price.toStringAsFixed(0)}) x $quantity = Rp${itemTotal.toStringAsFixed(0)}');
    });
    print('---------------------------------------');
    print('TOTAL BELANJA: Rp${subtotal.toStringAsFixed(0)}');
  }
  print('=======================================\n');
}
Penjelasan:
Jika keranjang kosong → tampilkan pesan.
Jika tidak kosong → tampilkan setiap item, jumlah, dan subtotal.
Menghitung total belanja sementara (subtotal).

f. Proses Pembayaran (Checkout)
void checkout() {
  if (_cart.isEmpty) {
    print('\n⚠️ Keranjang kosong. Tidak bisa melakukan pembayaran.');
    return;
  }

  double total = calculateTotal();
  displayCart();

  double cash = 0.0;
  while (cash < total) {
    stdout.write('Masukkan Jumlah Bayar (min: Rp${total.toStringAsFixed(0)}): Rp');
    String? input = stdin.readLineSync();
    try {
      cash = double.parse(input ?? '0');
      if (cash < total) {
        print(' Uang yang dimasukkan kurang. Mohon masukkan jumlah yang cukup.');
      }
    } catch (e) {
      print(' Input tidak valid. Masukkan angka.');
      cash = 0.0;
    }
  }

  double change = cash - total;

  print('\n=======================================');
  print('          STRUK PEMBAYARAN');
  print('=======================================');
  displayCart();
  print('Uang Dibayar: Rp${cash.toStringAsFixed(0)}');
  print('Uang Kembali: Rp${change.toStringAsFixed(0)}');
  print('TERIMA KASIH TELAH BERBELANJA!');
  print('=======================================\n');

  _cart = {};
}
Penjelasan:
Cek apakah keranjang kosong.
Hitung total belanja.
Minta pengguna memasukkan jumlah uang (cash).
Validasi:
Harus angka.
Harus cukup untuk membayar total.
Hitung kembalian (change = cash - total).
Tampilkan struk pembayaran.
Kosongkan keranjang (_cart = {};).

Bagian 4 — Fungsi main() (Program Utama)
void main() {
  Cashier cashier = Cashier();
  bool isRunning = true;

  while (isRunning) {
    print('\n=======================================');
    print('          SISTEM KASIR MINI');
    print('=======================================');
    print('1. Tampilkan Produk');
    print('2. Tambah ke Keranjang');
    print('3. Lihat Keranjang');
    print('4. Bayar (Checkout)');
    print('5. Keluar');
    stdout.write('Pilih opsi (1-5): ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        cashier.displayProducts();
        break;
      case '2':
        cashier.displayProducts();
        stdout.write('Masukkan ID Produk: ');
        int? id = int.tryParse(stdin.readLineSync() ?? '');
        stdout.write('Masukkan Kuantitas: ');
        int? qty = int.tryParse(stdin.readLineSync() ?? '');
        if (id != null && qty != null && qty > 0) {
          cashier.addToCart(id, qty);
        } else {
          print('\n Input ID atau Kuantitas tidak valid.');
        }
        break;
      case '3':
        cashier.displayCart();
        break;
      case '4':
        cashier.checkout();
        break;
      case '5':
        isRunning = false;
        print('\n👋 Sistem Kasir dimatikan. Sampai jumpa!');
        break;
      default:
        print('\n⚠️ Opsi tidak valid. Silakan pilih 1 sampai 5.');
    }
  }
}

Penjelasan:
Membuat objek Cashier untuk menjalankan fitur-fitur kasir.
while (isRunning) membuat program berjalan terus sampai user memilih keluar.
Menu utama:
Lihat produk
Tambah ke keranjang
Lihat keranjang
Bayar
Keluar
switch (choice) menentukan aksi sesuai pilihan user.
stdin.readLineSync() digunakan untuk membaca input dari keyboard.