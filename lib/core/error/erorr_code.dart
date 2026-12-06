enum AppErrorCode {
  // Network
  noInternet,
  connectionTimeout,

  // Authentication
  invalidCredential,
  invalidToken,
  tokenExpired,
  accountDisabled,
  emailAlreadyInUse,
  userNotFound,
  userCancelled,
  emailNotVerified,
  weakPassword,
  providerDisabled,
  authenticationFailed,

  // Permission
  permissionDenied,
  cameraPermissionDenied,
  storagePermissionDenied,
  locationPermissionDenied,

  // Validation
  duplicateData,
  dataInUse,
  invalidFormat,
  invalidInput,
  invalidData,

  // Cache
  cacheNotFound,
  cacheWriteFailed,

  // Server
  internalServerError,
  serviceUnavailable,
  databaseError,

  //Storage
  unauthorized,
  fileNotFound,
  fileTooLarge,
  unsupportedFileType,
  storageError,


  // Unknown
  unknownError,
}