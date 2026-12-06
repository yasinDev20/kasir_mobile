// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Cashier Mobile';

  @override
  String get products => 'Products';

  @override
  String get addProduct => 'Add product';

  @override
  String get editProduct => 'Edit product';

  @override
  String get deleteProduct => 'Delete product';

  @override
  String get productName => 'Product name';

  @override
  String get price => 'Price';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get success => 'Success';

  @override
  String get failed => 'Failed';

  @override
  String get productAdded => 'Product added successfully';

  @override
  String get productUpdated => 'Product updated successfully';

  @override
  String get productDeleted => 'Product deleted successfully';

  @override
  String platformError(String code) {
    return 'Platform error ($code)';
  }

  @override
  String get noInternet =>
      'No internet connection. Please check your network and try again.';

  @override
  String get connectionTimeout => 'The connection timed out. Please try again.';

  @override
  String get invalidCredential => 'Invalid email or password.';

  @override
  String get invalidToken => 'Your session is invalid. Please sign in again.';

  @override
  String get tokenExpired => 'Your session has expired. Please sign in again.';

  @override
  String get accountDisabled =>
      'Your account has been disabled. Please contact support.';

  @override
  String get emailAlreadyInUse => 'This email address is already in use.';

  @override
  String get userNotFound => 'User not found.';

  @override
  String get userCancelled => 'Sign in was cancelled.';

  @override
  String get emailNotVerified =>
      'Please verify your email address before signing in.';

  @override
  String get weakPassword =>
      'Your password is too weak. Please choose a stronger password.';

  @override
  String get providerDisabled =>
      'This sign-in method is currently unavailable.';

  @override
  String get authenticationFailed => 'Authentication failed. Please try again.';

  @override
  String get permissionDenied =>
      'You do not have permission to perform this action.';

  @override
  String get cameraPermissionDenied =>
      'Camera permission is required to use this feature.';

  @override
  String get storagePermissionDenied =>
      'Storage permission is required to access files.';

  @override
  String get locationPermissionDenied =>
      'Location permission is required to use this feature.';

  @override
  String get duplicateData => 'This data already exists.';

  @override
  String get dataInUse =>
      'This data is currently in use and cannot be removed.';

  @override
  String get invalidFormat => 'The data format is invalid.';

  @override
  String get invalidInput => 'The input provided is invalid.';

  @override
  String get invalidData =>
      'The provided data is invalid. The selected data may have been deleted.';

  @override
  String get cacheNotFound => 'No local data was found.';

  @override
  String get cacheWriteFailed => 'Failed to save data locally.';

  @override
  String get internalServerError =>
      'An internal server error occurred. Please try again later.';

  @override
  String get serviceUnavailable =>
      'The service is currently unavailable. Please try again later.';

  @override
  String get databaseError =>
      'Unable to complete the request due to a database error.';

  @override
  String get unauthorized => 'You are not authorized to perform this action.';

  @override
  String get fileNotFound => 'The requested file could not be found.';

  @override
  String get fileTooLarge =>
      'The selected file exceeds the maximum allowed size.';

  @override
  String get unsupportedFileType => 'The selected file type is not supported.';

  @override
  String get storageError =>
      'Unable to access file storage. Please try again later.';

  @override
  String get unknownError => 'Something went wrong. Please try again.';
}
