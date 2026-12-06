// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:kasir_mobile/core/error/erorr_code.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:equatable/equatable.dart';

class AppException with Equatable implements Exception {
  final String? message;
  final AppErrorCode code; // opsional: HTTP status code, kode lokal

  AppException({this.message, required this.code});

  Failure toFailure() {
    switch (code) {
      // ===========================
      // Network
      // ===========================
      case AppErrorCode.noInternet:
      case AppErrorCode.connectionTimeout:
        return NetworkFailure(code: code);

      // ===========================
      // Authentication
      // ===========================
      case AppErrorCode.invalidCredential:
      case AppErrorCode.invalidToken:
      case AppErrorCode.tokenExpired:
      case AppErrorCode.accountDisabled:
      case AppErrorCode.emailAlreadyInUse:
      case AppErrorCode.userNotFound:
      case AppErrorCode.userCancelled:
      case AppErrorCode.emailNotVerified:
      case AppErrorCode.providerDisabled:
      case AppErrorCode.authenticationFailed:
        return AuthFailure(code: code);

      // Weak password lebih cocok sebagai Validation
      case AppErrorCode.weakPassword:
        return ValidationFailure(code: code);

      // ===========================
      // Permission
      // ===========================
      case AppErrorCode.permissionDenied:
      case AppErrorCode.cameraPermissionDenied:
      case AppErrorCode.storagePermissionDenied:
      case AppErrorCode.locationPermissionDenied:
      case AppErrorCode.unauthorized:
        return PermissionFailure(code: code);

      // ===========================
      // Validation
      // ===========================
      case AppErrorCode.duplicateData:
      case AppErrorCode.dataInUse:
      case AppErrorCode.invalidFormat:
      case AppErrorCode.invalidInput:
      case AppErrorCode.invalidData:
      case AppErrorCode.fileTooLarge:
      case AppErrorCode.unsupportedFileType:
        return ValidationFailure(code: code);

      // ===========================
      // Cache
      // ===========================
      case AppErrorCode.cacheNotFound:
      case AppErrorCode.cacheWriteFailed:
        return CacheFailure(code: code);

      // ===========================
      // Server
      // ===========================
      case AppErrorCode.internalServerError:
      case AppErrorCode.serviceUnavailable:
      case AppErrorCode.databaseError:
      case AppErrorCode.storageError:
      case AppErrorCode.fileNotFound:
        return ServerFailure(code: code);

      // ===========================
      // Unknown
      // ===========================
      case AppErrorCode.unknownError:
        return UnknownFailure(code: code);
    }
  }

  @override
  String toString() => ' $message (code: $code)';

  @override
  List<Object?> get props => [message, code];
}