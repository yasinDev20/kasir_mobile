// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:kasir_mobile/core/error/erorr_code.dart';
import 'package:kasir_mobile/l10n/app_localizations.dart';
import 'package:equatable/equatable.dart';

// Failure is an object used to communicate errors to the UI.
abstract class Failure extends Equatable {
  final AppErrorCode code;

  const Failure({required this.code});

  String message(AppLocalizations l10n) {
    switch (code) {
      // Network
      case AppErrorCode.noInternet:
        return l10n.noInternet;

      case AppErrorCode.connectionTimeout:
        return l10n.connectionTimeout;

      // Authentication
      case AppErrorCode.invalidCredential:
        return l10n.invalidCredential;

      case AppErrorCode.invalidToken:
        return l10n.invalidToken;

      case AppErrorCode.tokenExpired:
        return l10n.tokenExpired;

      case AppErrorCode.accountDisabled:
        return l10n.accountDisabled;

      case AppErrorCode.emailAlreadyInUse:
        return l10n.emailAlreadyInUse;

      case AppErrorCode.userNotFound:
        return l10n.userNotFound;

      case AppErrorCode.userCancelled:
        return l10n.userCancelled;

      case AppErrorCode.emailNotVerified:
        return l10n.emailNotVerified;

      case AppErrorCode.weakPassword:
        return l10n.weakPassword;

      case AppErrorCode.providerDisabled:
        return l10n.providerDisabled;

      case AppErrorCode.authenticationFailed:
        return l10n.authenticationFailed;

      // Permission
      case AppErrorCode.permissionDenied:
        return l10n.permissionDenied;

      case AppErrorCode.cameraPermissionDenied:
        return l10n.cameraPermissionDenied;

      case AppErrorCode.storagePermissionDenied:
        return l10n.storagePermissionDenied;

      case AppErrorCode.locationPermissionDenied:
        return l10n.locationPermissionDenied;

      // Validation
      case AppErrorCode.duplicateData:
        return l10n.duplicateData;

      case AppErrorCode.dataInUse:
        return l10n.dataInUse;

      case AppErrorCode.invalidFormat:
        return l10n.invalidFormat;

      case AppErrorCode.invalidInput:
        return l10n.invalidInput;

      case AppErrorCode.invalidData:
        return l10n.invalidData;

      // Cache
      case AppErrorCode.cacheNotFound:
        return l10n.cacheNotFound;

      case AppErrorCode.cacheWriteFailed:
        return l10n.cacheWriteFailed;

      // Server
      case AppErrorCode.internalServerError:
        return l10n.internalServerError;

      case AppErrorCode.serviceUnavailable:
        return l10n.serviceUnavailable;

      case AppErrorCode.databaseError:
        return l10n.databaseError;

      // Storage
      case AppErrorCode.unauthorized:
        return l10n.unauthorized;

      case AppErrorCode.fileNotFound:
        return l10n.fileNotFound;

      case AppErrorCode.fileTooLarge:
        return l10n.fileTooLarge;

      case AppErrorCode.unsupportedFileType:
        return l10n.unsupportedFileType;

      case AppErrorCode.storageError:
        return l10n.storageError;

      // Unknown
      case AppErrorCode.unknownError:
        return l10n.unknownError;
    }
  }

  @override
  @override
  String toString() => '$runtimeType(code: $code)';

  @override
  List<Object> get props => [code];
}

class ServerFailure extends Failure {
  const ServerFailure({required super.code});
}

class NetworkFailure extends Failure {
  const NetworkFailure({required super.code});
}

class AuthFailure extends Failure {
  const AuthFailure({required super.code});
}

class ValidationFailure extends Failure {
  const ValidationFailure({required super.code});
}

class CacheFailure extends Failure {
  const CacheFailure({required super.code});
}

class PermissionFailure extends Failure {
  const PermissionFailure({required super.code});
}

class UnknownFailure extends Failure {
  const UnknownFailure({required super.code});
}