/// Ilustraciones de las páginas de la clínica.
abstract final class ClinicArt {
  static const home = 'assets/ui/clinic_home.jpg';
  static const login = 'assets/ui/clinic_login.jpg';
  static const pets = 'assets/ui/page_pets.jpg';
  static const care = 'assets/ui/page_care.jpg';
  static const agenda = 'assets/ui/page_agenda.jpg';
  static const study = 'assets/ui/page_study.jpg';
  static const inventory = 'assets/ui/page_inventory.jpg';
  static const clinic = 'assets/ui/page_clinic.jpg';

  static String studyAnimal(String slug) => 'assets/estudio/${slug}_cuerpo.png';
}
