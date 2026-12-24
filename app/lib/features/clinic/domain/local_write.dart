/// Result of a write. Success is [confirmed] only.
/// [storedInClinicCloud] stays false until a cloud provider acks the row.
class LocalWrite<T> {
  const LocalWrite.confirmed(this.value)
    : confirmed = true,
      storedInClinicCloud = false,
      errorCode = null,
      detail = null;

  const LocalWrite.cloud(this.value)
    : confirmed = true,
      storedInClinicCloud = true,
      errorCode = null,
      detail = null;

  const LocalWrite.rejected(this.errorCode, {this.detail})
    : value = null,
      confirmed = false,
      storedInClinicCloud = false;

  const LocalWrite.blocked(this.value, this.errorCode, {this.detail})
    : confirmed = false,
      storedInClinicCloud = false;

  final T? value;
  final bool confirmed;
  final bool storedInClinicCloud;
  final String? errorCode;
  final String? detail;

  bool get acceptedOnDevice =>
      confirmed && !storedInClinicCloud && errorCode == null;
}
