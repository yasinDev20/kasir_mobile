import 'dart:async';
import 'dart:io';

import 'package:kasir_mobile/core/error/erorr_code.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';

// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:supabase_flutter/supabase_flutter.dart' hide ErrorCode;
import '../error/failure.dart';
import '../error/exception.dart';

//if datasource throw exception
//runCatching check Exception and return it
Future<Either<Failure, T>> runCatching<T>(Future<T> Function() fn) async {
  try {
    final result = await fn();
    return right(result);
  } on AppException catch (e, st) {
    debugPrint('App exception: $e\n$st');
    return left(e.toFailure());
  } on SocketException catch (e, st) {
    debugPrint('Socket exception: $e\n$st');

    return left(const NetworkFailure(code: AppErrorCode.noInternet));
  } on TimeoutException catch (e, st) {
    debugPrint('Timeout exception: $e\n$st');

    return left(const NetworkFailure(code: AppErrorCode.connectionTimeout));
  } on FormatException catch (e, st) {
    debugPrint('Format exception: $e\n$st');

    return left(const ValidationFailure(code: AppErrorCode.invalidFormat));
  } catch (e, st) {
    debugPrint('Unknown exception: $e\n$st');

    return left(const UnknownFailure(code: AppErrorCode.unknownError));
  }
  // } on GoogleSignInException catch (e, st) {
  //   debugPrint('Google Sign-In exception: $e\n$st');

  // return left(e.toFailure());
  // } on PostgrestException catch (e, st) {
  //   debugPrint('Postgrest exception: $e\n$st');

  //   return left(e.toFailure());
  // } on StorageException catch (e, st) {
  //   debugPrint('Storage exception: $e\n$st');

  //   return left(e.toFailure());
  // } on AuthApiException catch (e, st) {
  //   debugPrint('Auth api exception: $e\n$st');

  //   return left(e.toFailure());
}

// extension PostgrestExceptionMapper on PostgrestException {
//   Failure toFailure() {
//     switch (code) {
//       //  Invalid reference
//       case 'P0001': //  Invalid reference
//         return const ValidationFailure(code: AppErrorCode.invalidData);
//       // Integrity Constraints
//       case '23505': // unique_violation
//         return const ValidationFailure(code: AppErrorCode.duplicateData);

//       case '23503': // foreign_key_violation
//         return const ValidationFailure(code: AppErrorCode.dataInUse);

//       case '23502': // not_null_violation
//       case '23514': // check_violation
//       case '22P02': // invalid_text_representation
//       case '22001': // string_data_right_truncation
//         return const ValidationFailure(code: AppErrorCode.invalidData);

//       // Permission
//       case '42501': // insufficient_privilege (RLS / permission)
//         return const PermissionFailure(code: AppErrorCode.permissionDenied);

//       // Table / Column
//       case '42P01': // undefined_table
//       case '42703': // undefined_column
//         return const ServerFailure(code: AppErrorCode.databaseError);

//       default:
//         return const ServerFailure(code: AppErrorCode.databaseError);
//     }
//   }
// }

// extension AuthApiExceptionMapper on AuthApiException {
//   Failure toFailure() {
//     switch (code) {
//       case 'invalid_credentials':
//         return const AuthFailure(code: AppErrorCode.invalidCredential);

//       case 'email_exists':
//       case 'user_already_exists':
//         return const AuthFailure(code: AppErrorCode.emailAlreadyInUse);

//       case 'email_not_confirmed':
//         return const AuthFailure(code: AppErrorCode.emailNotVerified);

//       case 'weak_password':
//         return const ValidationFailure(code: AppErrorCode.weakPassword);

//       case 'user_not_found':
//         return const AuthFailure(code: AppErrorCode.userNotFound);

//       case 'session_not_found':
//       case 'refresh_token_not_found':
//         return const AuthFailure(code: AppErrorCode.invalidToken);

//       case 'refresh_token_expired':
//         return const AuthFailure(code: AppErrorCode.tokenExpired);

//       case 'email_address_invalid':
//       case 'validation_failed':
//         return const ValidationFailure(code: AppErrorCode.invalidData);

//       case 'anonymous_provider_disabled':
//       case 'provider_disabled':
//         return const AuthFailure(code: AppErrorCode.providerDisabled);

//       default:
//         return const AuthFailure(code: AppErrorCode.authenticationFailed);
//     }
//   }
// }

// extension StorageExceptionMapper on StorageException {
//   Failure toFailure() {
//     switch (statusCode) {
//       case '400':
//         return const ValidationFailure(code: AppErrorCode.invalidData);

//       case '401':
//         return const AuthFailure(code: AppErrorCode.unauthorized);

//       case '403':
//         return const PermissionFailure(code: AppErrorCode.permissionDenied);

//       case '404':
//         return const ServerFailure(code: AppErrorCode.fileNotFound);

//       case '409':
//         return const ValidationFailure(code: AppErrorCode.duplicateData);

//       case '413':
//         return const ValidationFailure(code: AppErrorCode.fileTooLarge);

//       case '415':
//         return const ValidationFailure(code: AppErrorCode.unsupportedFileType);

//       default:
//         return const ServerFailure(code: AppErrorCode.storageError);
//     }
//   }
// }

// extension GoogleSignInExceptionMapper on GoogleSignInException {
//   Failure toFailure() {
//     switch (code) {
//       // User membatalkan proses login.
//       case GoogleSignInExceptionCode.canceled:
//         return const AuthFailure(code: AppErrorCode.userCancelled);

//       // Operasi terinterupsi (misalnya ada proses lain mengambil alih).
//       case GoogleSignInExceptionCode.interrupted:
//         return const AuthFailure(code: AppErrorCode.invalidCredential);

//       // Aplikasi salah konfigurasi
//       // (SHA-1, Client ID, serverClientId, dsb).
//       case GoogleSignInExceptionCode.clientConfigurationError:
//         return const ServerFailure(code: AppErrorCode.internalServerError);

//       // SDK Google Play Services / provider bermasalah
//       // atau belum tersedia.
//       case GoogleSignInExceptionCode.providerConfigurationError:
//         return const ServerFailure(code: AppErrorCode.serviceUnavailable);

//       // Tidak dapat menampilkan UI login.
//       case GoogleSignInExceptionCode.uiUnavailable:
//         return const ServerFailure(code: AppErrorCode.serviceUnavailable);

//       // Operasi dilakukan pada user yang berbeda.
//       case GoogleSignInExceptionCode.userMismatch:
//         return const AuthFailure(code: AppErrorCode.invalidCredential);

//       // Catch-all dari package.
//       case GoogleSignInExceptionCode.unknownError:
//         return const UnknownFailure(code: AppErrorCode.unknownError);
//     }
//   }

// }
