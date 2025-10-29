import 'dart:io';

// --- 1. Kelas Produk ---
class Product {
  String name;
  double price;
  int id;

  Product(this.id, this.name, this.price);

  // Getter untuk menampilkan produk dalam format string
  @override
  String toString() {
    return 'ID: $id | Nama: $name | Harga: Rp${price.toStringAsFixed(0)}';
  }
}

// --- 2. Kelas Kasir ---
class Cashier {
  // Daftar produk yang tersedia di toko
  final List<Product> _availableProducts = [
    Product(1, 'Gula Pasir', 15000),
    Product(2, 'Minyak Goreng 1L', 20000),
    Product(3, 'Tepung Terigu', 12000),
    Product(4, 'Telur Ayam 1kg', 28000),
    Product(5, 'Beras 5kg', 65000),
  ];

  // Keranjang untuk menyimpan produk yang dibeli
  Map<Product, int> _cart = {}; // Product: Quantity

  // Menampilkan semua produk yang tersedia
  void displayProducts() {
    print('\n=======================================');
    print('          DAFTAR PRODUK TOKO');
    print('=======================================');
    _availableProducts.forEach((p) => print(p));
    print('=======================================\n');
  }

  // Menambahkan produk ke keranjang
  void addToCart(int productId, int quantity) {
    try {
      // Cari produk berdasarkan ID
      Product product = _availableProducts.firstWhere((p) => p.id == productId);

      // Tambahkan/Update kuantitas di keranjang
      _cart[product] = (_cart[product] ?? 0) + quantity;

      print('\n Berhasil menambahkan $quantity x ${product.name} ke keranjang.');
    } catch (e) {
      print('\n Error: Produk dengan ID $productId tidak ditemukan.');
    }
  }

  // Menghitung total belanja
  double calculateTotal() {
    double total = 0.0;
    _cart.forEach((product, quantity) {
      total += product.price * quantity;
    });
    return total;
  }

  // Menampilkan isi keranjang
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

  // Proses pembayaran
  void checkout() {
    if (_cart.isEmpty) {
      print('\n Keranjang kosong. Tidak bisa melakukan pembayaran.');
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
        cash = 0.0; // Reset cash untuk mengulangi loop
      }
    }

    double change = cash - total;

    print('\n=======================================');
    print('          STRUK PEMBAYARAN');
    print('=======================================');
    displayCart(); // Tampilkan detail item lagi
    print('Uang Dibayar: Rp${cash.toStringAsFixed(0)}');
    print('Uang Kembali: Rp${change.toStringAsFixed(0)}');
    print('TERIMA KASIH TELAH BERBELANJA!');
    print('=======================================\n');

    // Kosongkan keranjang setelah pembayaran
    _cart = {};
  }
}

// --- 3. Fungsi Utama (Main Loop) ---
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
        cashier.displayProducts(); // Tampilkan produk agar user tahu ID
        stdout.write('Masukkan ID Produk: ');
        int? id = int.tryParse(stdin.readLineSync() ?? '');

        stdout.write('Masukkan Kuantitas: ');
        int? qty = int.tryParse(stdin.readLineSync() ?? '');

        if (id != null && qty != null && qty > 0) {
          cashier.addToCart(id, qty);
        } else {
          print('\n❌ Input ID atau Kuantitas tidak valid.');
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
        print('\n Sistem Kasir dimatikan. Sampai jumpa!');
        break;
      default:
        print('\n Opsi tidak valid. Silakan pilih 1 sampai 5.');
    }
  }
}