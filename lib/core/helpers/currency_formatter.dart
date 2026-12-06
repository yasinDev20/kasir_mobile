import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CurrencyFormatter {
  static String rupiah(int value) {
    return NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp',
      decimalDigits: 0,
    ).format(value);
  }

  static TextInputFormatter inputRupiah() {
    return TextInputFormatter.withFunction((oldValue, newValue) {
      // Mengambil hanya angka (0-9), menghapus simbol dan karakter lainnya.
      final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

      // Jika tidak ada angka, kosongkan TextField dan pindahkan cursor ke awal.
      if (digits.isEmpty) {
        return const TextEditingValue(
          text: '',
          selection: TextSelection.collapsed(offset: 0),
        );
      }

      // Mengubah kumpulan angka menjadi integer.
      // Jika angka melebihi batas integer, pertahankan nilai sebelumnya.
      final value = int.tryParse(digits);

      if (value == null) return oldValue;

      // Memformat angka menjadi format Rupiah (contoh: Rp1.000.000).
      final formatted = rupiah(value);

      // Mengambil posisi cursor saat ini dan memastikan posisinya
      // tidak melebihi panjang teks yang baru dimasukkan.
      final cursorOffset = newValue.selection.extentOffset.clamp(
        0,
        newValue.text.length,
      );

      // Menghitung jumlah digit sebelum posisi cursor.
      // Karakter selain angka tidak ikut dihitung.
      final digitsBeforeCursor = newValue.text
          .substring(0, cursorOffset)
          .replaceAll(RegExp(r'[^0-9]'), '')
          .length;

      // Menentukan posisi cursor baru setelah teks diformat.
      var newCursor = 0;
      var digitCount = 0;

      // Menelusuri teks Rupiah sampai jumlah digit sebelum cursor
      // sama dengan jumlah digit sebelum cursor pada teks sebelumnya.
      while (newCursor < formatted.length && digitCount < digitsBeforeCursor) {
        // Hanya menghitung karakter angka, bukan simbol atau pemisah.
        if (RegExp(r'[0-9]').hasMatch(formatted[newCursor])) {
          digitCount++;
        }

        newCursor++;
      }

      // Mengembalikan teks yang sudah diformat beserta posisi cursor baru.
      return TextEditingValue(
        text: formatted,
        selection: TextSelection.collapsed(offset: newCursor),
      );
    });
  }

  static int parseRupiah(String value) {
    return int.parse(value.replaceAll(RegExp(r'[^0-9]'), ''));
  }
}
