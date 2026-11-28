import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

/// Format angka integer menjadi format mata uang Rupiah (contoh: Rp 450.000).
String formatRupiah(int amount) {
  final String digits = amount.toString();
  final StringBuffer buffer = StringBuffer();
  for (int i = 0; i < digits.length; i++) {
    final int remaining = digits.length - i;
    buffer.write(digits[i]);
    if (remaining > 1 && remaining % 3 == 1) {
      buffer.write('.');
    }
  }
  return 'Rp $buffer';
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Palet warna terang tersaturasi tanpa hitam/putih murni
    const Color primaryTeal = Color(0xFF00897B);
    const Color surfaceOffWhite = Color(0xFFF3F7F6);
    const Color cardSurface = Color(0xFFFAFDFC);
    const Color darkSlate = Color(0xFF162624);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PPM Sesi 2 - Product & Profile',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryTeal,
          brightness: Brightness.light,
          surface: cardSurface,
          onSurface: darkSlate,
        ),
        scaffoldBackgroundColor: surfaceOffWhite,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryTeal,
          foregroundColor: Color(0xFFF7FBFA),
          elevation: 0,
          centerTitle: true,
        ),
        cardTheme: CardThemeData(
          color: cardSurface,
          elevation: 2,
          shadowColor: primaryTeal.withValues(alpha: 0.14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      home: const ProductProfilePage(),
    );
  }
}

class ProductProfilePage extends StatelessWidget {
  const ProductProfilePage({super.key});

  static const String _namaMahasiswa = 'Ratu Fawwaz';
  static const String _nimMahasiswa = '20240040288';
  static const String _prodiKelas = 'Teknik Informatika - TI24';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PPM Sesi 2 - $_namaMahasiswa ($_nimMahasiswa)',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              // 1. Kartu Profil Mahasiswa (StatelessWidget)
              StudentProfileCard(
                nama: _namaMahasiswa,
                nim: _nimMahasiswa,
                prodiKelas: _prodiKelas,
              ),
              SizedBox(height: 16),

              // 2. Banner Promo Sederhana (Stack & Positioned)
              PromoBanner(),
              SizedBox(height: 16),

              // 3. Kartu Produk Interaktif (StatefulWidget)
              ProductCard(
                namaProduk: 'Headphone Wireless Studio Pro',
                kategori: 'Elektronik • Audio',
                hargaSatuan: 450000,
                initialLikes: 128,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Kartu Profil Mahasiswa menggunakan StatelessWidget.
class StudentProfileCard extends StatelessWidget {
  const StudentProfileCard({
    super.key,
    required this.nama,
    required this.nim,
    required this.prodiKelas,
  });

  final String nama;
  final String nim;
  final String prodiKelas;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Foto / Ikon Profil
            Container(
              width: 66,
              height: 66,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    const Color(0xFF26A69A),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.28),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Icon(
                Icons.person_rounded,
                size: 36,
                color: Color(0xFFF7FBFA),
              ),
            ),
            const SizedBox(width: 14),

            // Informasi Mahasiswa & 5 Ikon Bintang
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF162624),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.badge_outlined,
                        size: 16,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'NIM: $nim',
                        style: const TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF3A4F4B),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Row(
                    children: [
                      Icon(
                        Icons.school_outlined,
                        size: 16,
                        color: colorScheme.primary,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          prodiKelas,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: Color(0xFF3A4F4B),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // 5 Ikon Bintang
                  Row(
                    children: [
                      ...List.generate(
                        5,
                        (index) => const Padding(
                          padding: EdgeInsets.only(right: 2),
                          child: Icon(
                            Icons.star_rounded,
                            size: 19,
                            color: Color(0xFFF59E0B),
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '5.0',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF162624),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Banner Promo sederhana menggunakan Stack dan Positioned.
class PromoBanner extends StatelessWidget {
  const PromoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 112,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xFF00796B),
            Color(0xFF00A896),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00796B).withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          // Elemen dekoratif di latar belakang kanan atas
          Positioned(
            top: -24,
            right: -18,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF7FBFA).withValues(alpha: 0.14),
              ),
            ),
          ),

          // Elemen dekoratif di latar belakang kanan bawah
          Positioned(
            bottom: -32,
            right: 48,
            child: Container(
              width: 82,
              height: 82,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF7FBFA).withValues(alpha: 0.10),
              ),
            ),
          ),

          // Teks Promo utama
          const Positioned(
            left: 18,
            top: 18,
            right: 110,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Promo Spesial Mahasiswa',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFF7FBFA),
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Gratis ongkir & cashback s/d Rp 50.000 untuk pembelian hari ini.',
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.35,
                    color: Color(0xFFE0F2F1),
                  ),
                ),
              ],
            ),
          ),

          // Badge Diskon di pojok kanan atas
          Positioned(
            top: 14,
            right: 14,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFF59E0B),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.local_offer_rounded,
                    size: 14,
                    color: Color(0xFF162624),
                  ),
                  SizedBox(width: 4),
                  Text(
                    'HEMAT 25%',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF162624),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Ikon Promo di pojok kanan bawah
          const Positioned(
            bottom: 12,
            right: 18,
            child: Icon(
              Icons.shopping_bag_rounded,
              size: 36,
              color: Color(0xFFE0F2F1),
            ),
          ),
        ],
      ),
    );
  }
}

/// Kartu Produk interaktif menggunakan StatefulWidget.
class ProductCard extends StatefulWidget {
  const ProductCard({
    super.key,
    required this.namaProduk,
    required this.kategori,
    required this.hargaSatuan,
    this.initialLikes = 100,
  });

  final String namaProduk;
  final String kategori;
  final int hargaSatuan;
  final int initialLikes;

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _isFavorite = false;
  late int _likeCount;
  int _quantity = 1;

  @override
  void initState() {
    super.initState();
    _likeCount = widget.initialLikes;
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
      if (_isFavorite) {
        _likeCount++;
      } else {
        _likeCount--;
      }
    });
  }

  void _decrementQuantity() {
    if (_quantity > 1) {
      setState(() {
        _quantity--;
      });
    }
  }

  void _incrementQuantity() {
    setState(() {
      _quantity++;
    });
  }

  void _addToCart() {
    final int totalHarga = widget.hargaSatuan * _quantity;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$_quantity x ${widget.namaProduk} (${formatRupiah(totalHarga)}) ditambahkan ke keranjang!',
          style: const TextStyle(
            color: Color(0xFFF7FBFA),
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: const Color(0xFF00796B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final int totalHarga = widget.hargaSatuan * _quantity;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Area Placeholder Gambar Produk + Badge Kategori & Tombol Favorite
          Stack(
            children: [
              Container(
                height: 190,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFD9F2EE),
                      Color(0xFFEBF7F5),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: colorScheme.primary.withValues(alpha: 0.14),
                      ),
                      child: Icon(
                        Icons.headphones_rounded,
                        size: 68,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Active Noise Cancelling • Bluetooth 5.3',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2E5953),
                      ),
                    ),
                  ],
                ),
              ),

              // Badge Kategori Produk di pojok kiri atas
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF162624).withValues(alpha: 0.82),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.category_rounded,
                        size: 13,
                        color: Color(0xFF80CBC4),
                      ),
                      const SizedBox(width: 5),
                      Text(
                        widget.kategori,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFF7FBFA),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Tombol Favorite + Jumlah Like di pojok kanan atas
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.only(right: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAFDFC),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF162624).withValues(alpha: 0.10),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        key: const Key('favorite_button'),
                        onPressed: _toggleFavorite,
                        tooltip: _isFavorite
                            ? 'Hapus dari Favorite'
                            : 'Tambah ke Favorite',
                        icon: Icon(
                          _isFavorite
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          color: _isFavorite
                              ? const Color(0xFFE11D48)
                              : const Color(0xFF526662),
                        ),
                      ),
                      Text(
                        '$_likeCount',
                        key: const Key('like_count_text'),
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                          color: _isFavorite
                              ? const Color(0xFFE11D48)
                              : const Color(0xFF162624),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Detail Produk, Pengatur Jumlah (- / +), Total Harga & Tombol Keranjang
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.namaProduk,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF162624),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      formatRupiah(widget.hargaSatuan),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      '/ pcs',
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF526662),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Baris Pengatur Jumlah (- / +) dan Total Harga
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEFF6F5),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: colorScheme.primary.withValues(alpha: 0.18),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Kontrol Jumlah Produk
                      Row(
                        children: [
                          const Text(
                            'Jumlah',
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF3A4F4B),
                            ),
                          ),
                          const SizedBox(width: 10),
                          IconButton.filledTonal(
                            key: const Key('decrement_button'),
                            onPressed:
                                _quantity > 1 ? _decrementQuantity : null,
                            icon: const Icon(Icons.remove_rounded, size: 18),
                            constraints: const BoxConstraints(
                              minWidth: 34,
                              minHeight: 34,
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              '$_quantity',
                              key: const Key('quantity_text'),
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF162624),
                              ),
                            ),
                          ),
                          IconButton.filled(
                            key: const Key('increment_button'),
                            onPressed: _incrementQuantity,
                            icon: const Icon(Icons.add_rounded, size: 18),
                            constraints: const BoxConstraints(
                              minWidth: 34,
                              minHeight: 34,
                            ),
                            padding: EdgeInsets.zero,
                          ),
                        ],
                      ),

                      // Total Harga
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            'Total Harga',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF526662),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            formatRupiah(totalHarga),
                            key: const Key('total_price_text'),
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w800,
                              color: colorScheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Tombol Tambah ke Keranjang
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    key: const Key('add_to_cart_button'),
                    onPressed: _addToCart,
                    icon: const Icon(Icons.add_shopping_cart_rounded),
                    label: const Text(
                      'Tambah ke Keranjang',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: const Color(0xFFF7FBFA),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
