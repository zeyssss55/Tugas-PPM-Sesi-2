import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ppm_sesi2_product_profile/main.dart';

void main() {
  testWidgets('Halaman Product & Profile menampilkan semua komponen dan interaksi berjalan baik',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Cek AppBar & Kartu Profil Mahasiswa
    expect(find.text('PPM Sesi 2 - Ratu Fawwaz (20240040288)'), findsOneWidget);
    expect(find.text('Ratu Fawwaz'), findsOneWidget);
    expect(find.text('NIM: 20240040288'), findsOneWidget);
    expect(find.text('Teknik Informatika - TI24'), findsOneWidget);
    expect(find.byIcon(Icons.star_rounded), findsNWidgets(5));

    // Cek Banner Promo
    expect(find.text('Promo Spesial Mahasiswa'), findsOneWidget);
    expect(find.text('HEMAT 25%'), findsOneWidget);

    // Cek Kartu Produk & Status Awal
    expect(find.text('Headphone Wireless Studio Pro'), findsOneWidget);
    expect(find.text('128'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.byKey(const Key('total_price_text')), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('total_price_text'))).data,
      'Rp 450.000',
    );

    // Uji tombol Favorite (+1 lalu -1)
    await tester.tap(find.byKey(const Key('favorite_button')));
    await tester.pump();
    expect(find.text('129'), findsOneWidget);
    expect(find.byIcon(Icons.favorite_rounded), findsOneWidget);

    await tester.tap(find.byKey(const Key('favorite_button')));
    await tester.pump();
    expect(find.text('128'), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);

    // Uji tombol + dan - (minimal 1) dan perubahan total harga
    await tester.ensureVisible(find.byKey(const Key('increment_button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('increment_button')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('quantity_text'))).data,
      '2',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('total_price_text'))).data,
      'Rp 900.000',
    );

    await tester.ensureVisible(find.byKey(const Key('decrement_button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('decrement_button')));
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('quantity_text'))).data,
      '1',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('total_price_text'))).data,
      'Rp 450.000',
    );

    // Pastikan tombol - tidak mengurangi di bawah 1 (tombol disabled saat quantity == 1)
    await tester.tap(
      find.byKey(const Key('decrement_button')),
      warnIfMissed: false,
    );
    await tester.pump();
    expect(
      tester.widget<Text>(find.byKey(const Key('quantity_text'))).data,
      '1',
    );

    // Uji tombol Tambah ke Keranjang menampilkan SnackBar
    await tester.ensureVisible(find.byKey(const Key('add_to_cart_button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('add_to_cart_button')));
    await tester.pump();
    expect(find.byType(SnackBar), findsOneWidget);
    expect(
      find.text(
        '1 x Headphone Wireless Studio Pro (Rp 450.000) ditambahkan ke keranjang!',
      ),
      findsOneWidget,
    );
  });
}
