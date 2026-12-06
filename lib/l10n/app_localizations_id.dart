// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Kasir Mobile';

  @override
  String get products => 'Produk';

  @override
  String get addProduct => 'Tambah produk';

  @override
  String get editProduct => 'Edit produk';

  @override
  String get deleteProduct => 'Hapus produk';

  @override
  String get productName => 'Nama produk';

  @override
  String get price => 'Harga';

  @override
  String get save => 'Simpan';

  @override
  String get cancel => 'Batal';

  @override
  String get success => 'Berhasil';

  @override
  String get failed => 'Gagal';

  @override
  String get productAdded => 'Produk berhasil ditambahkan';

  @override
  String get productUpdated => 'Produk berhasil diperbarui';

  @override
  String get productDeleted => 'Produk berhasil dihapus';

  @override
  String platformError(String code) {
    return 'Kesalahan platform ($code)';
  }

  @override
  String get noInternet =>
      'Tidak ada koneksi internet. Silakan periksa jaringan Anda dan coba lagi.';

  @override
  String get connectionTimeout =>
      'Koneksi melebihi batas waktu. Silakan coba lagi.';

  @override
  String get invalidCredential => 'Email atau kata sandi tidak valid.';

  @override
  String get invalidToken => 'Sesi Anda tidak valid. Silakan masuk kembali.';

  @override
  String get tokenExpired => 'Sesi Anda telah berakhir. Silakan masuk kembali.';

  @override
  String get accountDisabled =>
      'Akun Anda telah dinonaktifkan. Silakan hubungi dukungan.';

  @override
  String get emailAlreadyInUse => 'Alamat email ini sudah digunakan.';

  @override
  String get userNotFound => 'Pengguna tidak ditemukan.';

  @override
  String get userCancelled => 'Proses masuk dibatalkan.';

  @override
  String get emailNotVerified =>
      'Silakan verifikasi alamat email Anda sebelum masuk.';

  @override
  String get weakPassword =>
      'Kata sandi Anda terlalu lemah. Silakan gunakan kata sandi yang lebih kuat.';

  @override
  String get providerDisabled => 'Metode masuk ini sedang tidak tersedia.';

  @override
  String get authenticationFailed => 'Autentikasi gagal. Silakan coba lagi.';

  @override
  String get permissionDenied =>
      'Anda tidak memiliki izin untuk melakukan tindakan ini.';

  @override
  String get cameraPermissionDenied =>
      'Izin kamera diperlukan untuk menggunakan fitur ini.';

  @override
  String get storagePermissionDenied =>
      'Izin penyimpanan diperlukan untuk mengakses file.';

  @override
  String get locationPermissionDenied =>
      'Izin lokasi diperlukan untuk menggunakan fitur ini.';

  @override
  String get duplicateData => 'Data ini sudah ada.';

  @override
  String get dataInUse => 'Data ini sedang digunakan dan tidak dapat dihapus.';

  @override
  String get invalidFormat => 'Format data tidak valid.';

  @override
  String get invalidInput => 'Input yang diberikan tidak valid.';

  @override
  String get invalidData =>
      'Data yang diberikan tidak valid. Mungkin data yang Anda pilih sudah dihapus.';

  @override
  String get cacheNotFound => 'Tidak ada data lokal yang ditemukan.';

  @override
  String get cacheWriteFailed => 'Gagal menyimpan data secara lokal.';

  @override
  String get internalServerError =>
      'Terjadi kesalahan pada server. Silakan coba lagi nanti.';

  @override
  String get serviceUnavailable =>
      'Layanan sedang tidak tersedia. Silakan coba lagi nanti.';

  @override
  String get databaseError =>
      'Permintaan tidak dapat diproses karena terjadi kesalahan pada database.';

  @override
  String get unauthorized =>
      'Anda tidak memiliki wewenang untuk melakukan tindakan ini.';

  @override
  String get fileNotFound => 'File yang diminta tidak ditemukan.';

  @override
  String get fileTooLarge =>
      'Ukuran file yang dipilih melebihi batas maksimum.';

  @override
  String get unsupportedFileType => 'Jenis file yang dipilih tidak didukung.';

  @override
  String get storageError =>
      'Tidak dapat mengakses penyimpanan file. Silakan coba lagi nanti.';

  @override
  String get unknownError => 'Terjadi kesalahan. Silakan coba lagi.';
}
