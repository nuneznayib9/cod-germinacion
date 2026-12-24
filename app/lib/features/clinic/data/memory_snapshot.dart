import '../../appointments/domain/appointment.dart';
import '../../clinical_records/domain/consultation.dart';
import '../../dentistry/domain/dental_chart.dart';
import '../../inventory/domain/inventory.dart';
import '../../owners_pets/domain/records.dart';
import '../../prescriptions/domain/prescription.dart';
import '../../prevention/domain/prevention.dart';
import '../domain/clinic.dart';

class MemorySnapshot {
  const MemorySnapshot({
    required this.clinics,
    required this.staff,
    required this.owners,
    required this.pets,
    required this.weights,
    this.consultations = const [],
    this.prescriptions = const [],
    this.charts = const [],
    this.appointments = const [],
    this.vaccinations = const [],
    this.dewormings = const [],
    this.items = const [],
    this.movements = const [],
    this.nextSeq = 100,
  });

  factory MemorySnapshot.empty() {
    return const MemorySnapshot(
      clinics: [],
      staff: [],
      owners: [],
      pets: [],
      weights: [],
    );
  }

  final List<Clinic> clinics;
  final List<StaffAccount> staff;
  final List<Owner> owners;
  final List<Pet> pets;
  final List<WeightRecord> weights;
  final List<Consultation> consultations;
  final List<PrescriptionItem> prescriptions;
  final List<DentalChart> charts;
  final List<Appointment> appointments;
  final List<Vaccination> vaccinations;
  final List<Deworming> dewormings;
  final List<InventoryItem> items;
  final List<InventoryMovement> movements;
  final int nextSeq;
}
