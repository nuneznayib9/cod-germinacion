import '../../auth/domain/role.dart';

/// Cuentas de desarrollo. La clave se muestra solo en la pantalla de acceso.
class DevAccessAccount {
  const DevAccessAccount(this.name, this.email, this.role);

  final String name;
  final String email;
  final Role role;
}

class DevAccess {
  const DevAccess._();

  static const password = 'Clinica-dev-2026';

  static const accounts = [
    DevAccessAccount('Ada Admin', 'ada.admin@clinica.test', Role.clinicAdmin),
    DevAccessAccount('Vera Vet', 'vera.vet@clinica.test', Role.veterinarian),
    DevAccessAccount(
      'Rita Reception',
      'rita.reception@clinica.test',
      Role.receptionist,
    ),
    DevAccessAccount(
      'Alex Assistant',
      'alex.assistant@clinica.test',
      Role.assistant,
    ),
  ];
}
