// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Veterinary clinic';

  @override
  String get demoBanner =>
      'Test data on this device. This is not the clinic cloud.';

  @override
  String get loginTitle => 'Staff sign-in';

  @override
  String get loginLocalNotice =>
      'Choose your user. The password is not shown on this screen.';

  @override
  String get passwordLabel => 'Local password';

  @override
  String get emailLabel => 'Email';

  @override
  String get signIn => 'Enter';

  @override
  String get roleClinicAdmin => 'Clinic admin';

  @override
  String get roleVeterinarian => 'Veterinarian';

  @override
  String get roleReceptionist => 'Reception';

  @override
  String get roleAssistant => 'Assistant';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name';
  }

  @override
  String get activeClinic => 'Active clinic';

  @override
  String get pets => 'Pets';

  @override
  String get settings => 'Settings';

  @override
  String get newPatient => 'New owner and pet';

  @override
  String get signOut => 'Sign out';

  @override
  String get language => 'Language';

  @override
  String get spanish => 'Español';

  @override
  String get english => 'English';

  @override
  String get petStatusActive => 'Active';

  @override
  String get petStatusDeceased => 'Deceased';

  @override
  String get petStatusTransferred => 'Transferred';

  @override
  String get petStatusLost => 'Lost';

  @override
  String get speciesDog => 'Dog';

  @override
  String get speciesCat => 'Cat';

  @override
  String get allergyHeader => 'Allergies and chronic conditions';

  @override
  String get noAlerts => 'No alerts on file';

  @override
  String allergyLine(String substance) {
    return 'Allergy: $substance';
  }

  @override
  String chronicLine(String label) {
    return 'Chronic: $label';
  }

  @override
  String get newConsultation => 'New consultation';

  @override
  String get dentistry => 'Dentistry';

  @override
  String get soapSubjective => 'Reason';

  @override
  String get soapObjective => 'Objective notes';

  @override
  String get soapAssessment => 'Analysis';

  @override
  String get soapPlan => 'Plan';

  @override
  String get saveDraft => 'Save draft';

  @override
  String get signAction => 'Sign';

  @override
  String get addendum => 'Addendum';

  @override
  String get addAddendum => 'Add signed addendum';

  @override
  String get signedLocked =>
      'Signed consultation. The SOAP text is not edited.';

  @override
  String get savedOnDevice => 'Saved on this device.';

  @override
  String get noSuccess => 'It was not confirmed.';

  @override
  String get prescription => 'Prescription';

  @override
  String get drugName => 'Drug';

  @override
  String get mgPerKg => 'mg/kg';

  @override
  String get weightKg => 'Weight (kg)';

  @override
  String totalMg(String value) {
    return 'Total: $value mg';
  }

  @override
  String get confirmItem => 'The veterinarian confirms';

  @override
  String get licenseNumber => 'Veterinarian license';

  @override
  String get issuePrescription => 'Issue line';

  @override
  String get notIssued => 'The line was not issued.';

  @override
  String get licenseRequired =>
      'License missing. The prescription is not closed.';

  @override
  String get finding => 'Finding';

  @override
  String get procedure => 'Procedure';

  @override
  String get tartar => 'Tartar';

  @override
  String get gingivitis => 'Gingivitis';

  @override
  String get fracture => 'Fracture';

  @override
  String get missingTooth => 'Missing';

  @override
  String get mobility => 'Mobility';

  @override
  String get cleaning => 'Cleaning';

  @override
  String get extraction => 'Extraction';

  @override
  String get saveFinding => 'Save finding on the consultation';

  @override
  String get saveProcedure => 'Save procedure on the consultation';

  @override
  String toothLabel(int number) {
    return 'Tooth $number';
  }

  @override
  String get photosOptional =>
      'Photos from 4 angles (optional). They do not block the consultation.';

  @override
  String get skipReason => 'Reason if skipped';

  @override
  String get angleFront => 'Front';

  @override
  String get angleLeft => 'Left';

  @override
  String get angleRight => 'Right';

  @override
  String get angleRear => 'Rear';

  @override
  String get kindGeneral => 'General medicine';

  @override
  String get kindDentistry => 'Dentistry';

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusClosedSigned => 'Signed';

  @override
  String get consultationTitle => 'Consultation';

  @override
  String get noConsultations => 'There are no consultations yet.';

  @override
  String get weightHistory => 'Weights';

  @override
  String get addWeight => 'Add weight';

  @override
  String get consultations => 'Consultations';

  @override
  String get ownerName => 'Owner name';

  @override
  String get petName => 'Pet name';

  @override
  String get save => 'Save';

  @override
  String get assessmentLocked => 'This role does not write the assessment.';

  @override
  String get vitals => 'Vital signs';

  @override
  String get temperature => 'Temperature (°C)';

  @override
  String get heartRate => 'Heart rate';

  @override
  String get respiratoryRate => 'Respiratory rate';

  @override
  String outOfRangeNotice(String field) {
    return '$field is outside the reference range. This is not a diagnosis.';
  }

  @override
  String get speciesLabel => 'Species';

  @override
  String get chooseUser => 'Choose a test user';

  @override
  String get patientSaved => 'Owner and pet saved on this device.';

  @override
  String get emptyPets => 'There are no pets in the active clinic.';

  @override
  String get openSign => 'Open signature';

  @override
  String get openPrescription => 'Open prescription';

  @override
  String get signIntro =>
      'Signing closes the consultation and stops further edits.';

  @override
  String get signDone => 'Consultation signed on this device.';

  @override
  String get addendumHint => 'Correction text';

  @override
  String get addendumSaved => 'Addendum saved on this device.';

  @override
  String get selectTooth => 'Choose a tooth that exists for this species.';

  @override
  String get noFindings => 'This consultation has no findings yet.';

  @override
  String get doseNeedsNumbers => 'The dose needs mg/kg and the weight in kg.';

  @override
  String get prescriptionIntro =>
      'Nothing is issued on its own. Confirmation and a license are required.';

  @override
  String get roleCannotSign => 'This role does not sign.';

  @override
  String get roleCannotPrescribe => 'This role does not prescribe.';

  @override
  String get roleCannotAssess => 'This role does not write the assessment.';

  @override
  String get closedSignedError => 'A signed note is not edited.';

  @override
  String get addendumOnlyAfterClosed =>
      'An addendum exists only after signing.';

  @override
  String get itemNotConfirmed =>
      'Without veterinarian confirmation the line is not issued.';

  @override
  String get toothNotInFormula => 'That tooth is not in this species formula.';

  @override
  String get notDentistryConsultation =>
      'The dental chart belongs on a dentistry consultation.';

  @override
  String get badCredentials => 'Wrong local password.';

  @override
  String get requiredField => 'Missing data.';

  @override
  String get notFound => 'Not in the active clinic.';

  @override
  String get wrongClinic => 'That clinic is not in your memberships.';

  @override
  String get markDeceased => 'Mark deceased';

  @override
  String get markTransferred => 'Mark transferred';

  @override
  String get markLost => 'Mark lost';

  @override
  String get markActive => 'Mark active';

  @override
  String get statusUpdated =>
      'Status updated on this device. The pet stays on file.';

  @override
  String get photoRef => 'Reference (optional)';

  @override
  String weightValue(String kg) {
    return '$kg kg';
  }

  @override
  String get findingsTitle => 'Findings on this consultation';

  @override
  String get proceduresTitle => 'Procedures on this consultation';

  @override
  String formulaCount(int count) {
    return '$count teeth in the formula';
  }

  @override
  String get searchHint => 'Search pet, owner, or phone';

  @override
  String get searchEmpty => 'No pet matches the search.';

  @override
  String get draftsTitle => 'Draft consultations';

  @override
  String get noDrafts => 'There are no draft consultations.';

  @override
  String get ownerPhone => 'Owner phone';

  @override
  String get sexLabel => 'Sex';

  @override
  String get sexMale => 'Male';

  @override
  String get sexFemale => 'Female';

  @override
  String get sexUnknown => 'Not recorded';

  @override
  String get allergyFlag => 'Allergy';

  @override
  String get tutorLabel => 'Owner';

  @override
  String get backToFile => 'Back to the file';

  @override
  String get patientsTitle => 'Patients';

  @override
  String get signConfirmTitle => 'Sign this consultation?';

  @override
  String get signConfirmBody =>
      'The consultation will close. After that, only an addendum can be added.';

  @override
  String get confirmAction => 'Confirm';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get addendumReason => 'Addendum reason';

  @override
  String get administrationRoute => 'Route';

  @override
  String get frequency => 'Frequency';

  @override
  String weightUsed(String kg) {
    return 'Weight on file: $kg kg';
  }

  @override
  String get moreVitals => 'More vitals';

  @override
  String get objectiveTitle => 'Objective';

  @override
  String get noReason => 'No reason';

  @override
  String get petData => 'Details';

  @override
  String get saveChart => 'Save on the consultation';

  @override
  String get toothNumber => 'Tooth number';

  @override
  String get toothHelp =>
      'A tooth that does not exist for this species is not saved.';

  @override
  String get issuedSummary => 'Issued prescription';

  @override
  String get chooseSex => 'Choose the sex.';

  @override
  String get quadrantUpperRight => 'Upper right';

  @override
  String get quadrantUpperLeft => 'Upper left';

  @override
  String get quadrantLowerLeft => 'Lower left';

  @override
  String get quadrantLowerRight => 'Lower right';

  @override
  String get statusLabel => 'Status';

  @override
  String get agenda => 'Schedule';

  @override
  String get agendaToday => 'Today\'s appointments';

  @override
  String get agendaEmpty => 'There are no appointments today.';

  @override
  String get appointments => 'Appointments';

  @override
  String get noAppointments => 'This file has no appointments yet.';

  @override
  String get newAppointment => 'New appointment';

  @override
  String get rescheduleAppointment => 'Reschedule';

  @override
  String get appointmentTitle => 'Appointment';

  @override
  String get chooseDate => 'Choose the date.';

  @override
  String get chooseTime => 'Choose the time.';

  @override
  String get durationMinutes => 'Duration (minutes)';

  @override
  String durationValue(int count) {
    return '$count min';
  }

  @override
  String get veterinarian => 'Veterinarian';

  @override
  String get chooseVeterinarian => 'Choose a veterinarian from this clinic.';

  @override
  String get statusScheduled => 'Scheduled';

  @override
  String get statusConfirmed => 'Confirmed';

  @override
  String get statusInProgress => 'In progress';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusNoShow => 'No-show';

  @override
  String get confirmAppointment => 'Confirm appointment';

  @override
  String get markArrival => 'Mark arrival';

  @override
  String get completeAppointment => 'Complete';

  @override
  String get cancelAppointment => 'Cancel appointment';

  @override
  String get markNoShow => 'No-show';

  @override
  String get appointmentUpdated => 'Appointment updated on this device.';

  @override
  String get roleCannotSchedule =>
      'This role does not create or reschedule appointments.';

  @override
  String get roleCannotCancel => 'This role does not cancel appointments.';

  @override
  String get appointmentClosed => 'That appointment no longer changes status.';

  @override
  String get invalidTransition => 'That status change is not allowed.';

  @override
  String get cannotReschedule =>
      'That appointment can no longer be rescheduled.';

  @override
  String get vaccinations => 'Vaccines';

  @override
  String get dewormings => 'Deworming';

  @override
  String get noVaccinations => 'There are no vaccines yet.';

  @override
  String get noDewormings => 'There is no deworming yet.';

  @override
  String get newVaccination => 'New vaccine';

  @override
  String get newDeworming => 'New deworming';

  @override
  String get productName => 'Product';

  @override
  String get manufacturer => 'Manufacturer';

  @override
  String get batchNumber => 'Batch';

  @override
  String get chooseAppliedDate => 'Choose the application date';

  @override
  String get chooseNextDue => 'Choose the next date';

  @override
  String get clearNextDue => 'Clear the next date';

  @override
  String get nextDueHint =>
      'You choose the next date. The app does not calculate it.';

  @override
  String get nextDueShort => 'Next:';

  @override
  String get careBoardTitle => 'Care control';

  @override
  String get careBoardIntro =>
      'Only dates written by the veterinarian appear. The system does not calculate the next dose.';

  @override
  String get careOverdue => 'Overdue';

  @override
  String get careSoon => 'Next 30 days';

  @override
  String get careOverdueEmpty => 'There are no overdue controls.';

  @override
  String get careSoonEmpty => 'There are no controls in the next 30 days.';

  @override
  String get ownerCareSheet => 'Sheet for the owner';

  @override
  String get ownerCareIntro =>
      'Staff shows this sheet. The owner does not have an account.';

  @override
  String get careNoDue => 'No next date written';

  @override
  String get careWeight => 'Weight';

  @override
  String get openCareBoard => 'Care control';

  @override
  String get showOwnerSheet => 'Show sheet to the owner';

  @override
  String get roleLabel => 'Role';

  @override
  String get homeDesk => 'Work desk';

  @override
  String get homePages => 'Other pages';

  @override
  String get themeGallery => 'Theme gallery';

  @override
  String get themeGalleryBody =>
      'This is how clinic text, buttons, fields, and states look.';

  @override
  String get themeFieldError => 'The email is missing.';

  @override
  String get themeLoadError => 'Could not load. Try again.';

  @override
  String get themeGalleryOpen => 'See theme gallery';

  @override
  String get pagePetsBlurb => 'Files, owners, and alerts for each patient.';

  @override
  String get pageCareBlurb =>
      'Vaccines and deworming with the date the veterinarian wrote.';

  @override
  String get pageAgendaBlurb =>
      'Today\'s visits and the follow-up of each appointment.';

  @override
  String get pageStudyBlurb => 'Anatomy, dental, and reproductive plates.';

  @override
  String get pageInventoryBlurb => 'Stock, minimums, and clinic movements.';

  @override
  String get pageClinicBlurb => 'Clinic details and staff.';

  @override
  String get pageNewPatientBlurb => 'Register an owner and their animal.';

  @override
  String get petActions => 'File actions';

  @override
  String careCount(int count) {
    return '$count';
  }

  @override
  String get notes => 'Notes';

  @override
  String get activeIngredient => 'Active ingredient';

  @override
  String get weightAtApplication => 'Weight at application (kg)';

  @override
  String get dose => 'Dose';

  @override
  String get roleCannotRecord =>
      'This role does not record vaccines or deworming.';

  @override
  String get productRequired => 'The product is missing. Nothing was saved.';

  @override
  String get appliedAtRequired =>
      'The application date is missing. Nothing was saved.';

  @override
  String get inventory => 'Inventory';

  @override
  String get inventoryEmpty => 'There are no products in inventory yet.';

  @override
  String get newInventoryItem => 'New product';

  @override
  String get inventoryItem => 'Product';

  @override
  String get unitLabel => 'Unit';

  @override
  String get minStock => 'Minimum stock';

  @override
  String get unitCost => 'Purchase price';

  @override
  String stockLine(int count, String unit) {
    return 'Stock: $count $unit';
  }

  @override
  String stockValue(int value) {
    return 'Value: $value';
  }

  @override
  String unitCostLine(int value) {
    return 'Purchase price: $value';
  }

  @override
  String get lowStock => 'Stock is at or below the minimum.';

  @override
  String get movements => 'Movements';

  @override
  String get noMovements => 'There are no movements yet.';

  @override
  String get recordMovement => 'Record movement';

  @override
  String get registerClinicalUse => 'Record use';

  @override
  String get confirmUse => 'Confirm use';

  @override
  String get movementKind => 'Type';

  @override
  String get kindPurchaseIn => 'Goods in';

  @override
  String get kindClinicalUse => 'Clinical use';

  @override
  String get kindAdjustment => 'Adjustment';

  @override
  String get kindLoss => 'Loss';

  @override
  String get kindExpired => 'Expired';

  @override
  String get quantityLabel => 'Quantity';

  @override
  String get adjustmentDelta => 'Adjustment (non-zero integer)';

  @override
  String get movementReason => 'Reason';

  @override
  String get chooseConsultation => 'Choose the consultation';

  @override
  String get noConsultationsForUse =>
      'There are no consultations to link this use.';

  @override
  String get chooseProduct => 'Choose a product';

  @override
  String recordedBy(String name) {
    return 'Who: $name';
  }

  @override
  String movementConsultation(String name) {
    return 'Consultation: $name';
  }

  @override
  String get noInventoryAccess => 'You do not have access to inventory.';

  @override
  String get roleCannotMoveStock => 'This role does not record that movement.';

  @override
  String get roleCannotCreateItem => 'This role does not add products.';

  @override
  String get nameRequired => 'Without a name the product is not saved.';

  @override
  String get unitRequired => 'The unit is missing. Nothing was saved.';

  @override
  String get consultationRequired =>
      'Choose the consultation. Clinical use was not recorded.';

  @override
  String get adjustmentZero => 'A zero adjustment is not recorded.';

  @override
  String get stockWouldBeNegative =>
      'Stock cannot go negative. The movement was not recorded.';

  @override
  String get reasonRequired =>
      'The reason is missing. The movement was not recorded.';

  @override
  String get quantityRequired => 'The quantity must be greater than zero.';

  @override
  String get movementImmutable =>
      'A movement is not deleted. Record an adjustment.';

  @override
  String get minStockInvalid => 'The minimum stock is not valid.';

  @override
  String get unitCostInvalid => 'The purchase price is not valid.';

  @override
  String get clinicEntry => 'Clinic';

  @override
  String get clinicData => 'Clinic details';

  @override
  String get clinicName => 'Clinic name';

  @override
  String get clinicPhone => 'Phone';

  @override
  String get clinicAddress => 'Address';

  @override
  String get clinicSaved => 'Clinic details saved on this device.';

  @override
  String get clinicNameRequired => 'The clinic name cannot be empty.';

  @override
  String get staffTitle => 'Staff';

  @override
  String get staffEmpty => 'There is no staff yet.';

  @override
  String get newStaff => 'Add staff';

  @override
  String get fullName => 'Full name';

  @override
  String get loginName => 'User';

  @override
  String get staffPassword => 'Password';

  @override
  String get staffRole => 'Role';

  @override
  String get staffActive => 'Active';

  @override
  String get staffInactive => 'Inactive';

  @override
  String get deactivateStaff => 'Deactivate';

  @override
  String get deactivateTitle => 'Deactivate this person?';

  @override
  String get deactivateBody =>
      'Nothing is deleted. An inactive person cannot sign in.';

  @override
  String get staffSaved => 'Person saved on this device.';

  @override
  String get staffDeactivated => 'Person deactivated on this device.';

  @override
  String get staffRequired => 'A name, user and password are required.';

  @override
  String get cannotDeactivateSelf => 'You cannot deactivate yourself.';

  @override
  String get lastClinicAdmin => 'One active administrator has to remain.';

  @override
  String get loginTaken => 'That user already exists.';

  @override
  String get inactiveUser => 'This user is inactive.';

  @override
  String get roleCannotManageClinic => 'This role does not manage the clinic.';

  @override
  String get notPersisted =>
      'It was not written on the device. Nothing was saved.';

  @override
  String get alreadyInactive => 'That person is already inactive.';

  @override
  String get sharePdf => 'Share or save PDF';

  @override
  String get pdfNeedsConfirmation =>
      'The line is not confirmed by the veterinarian or has no license. No PDF was created.';

  @override
  String get pdfNotLegal =>
      'A document on this device. It is not an invoice and has no legal validity.';

  @override
  String get pdfShareFailed => 'The PDF could not be shared.';

  @override
  String get pdfDate => 'Date';

  @override
  String get petLabel => 'Pet';

  @override
  String get cloudBanner => 'Connected to the clinic in the cloud';

  @override
  String get savedInCloud => 'Saved in the clinic.';

  @override
  String get notSavedCloud => 'It was not saved in the clinic.';

  @override
  String get loginCloudHint =>
      'These accounts belong to the clinic in the cloud.';

  @override
  String doseLine(String value) {
    return 'Dose: $value mg';
  }

  @override
  String get studyTitle => 'Study';

  @override
  String get studyIntro =>
      'Schematics for staff. They are not part of the patient record.';

  @override
  String get studyBackIndex => 'Animal index';

  @override
  String studyBackAnimal(String animal) {
    return 'Back to $animal';
  }

  @override
  String studyHeading(String animal, String system) {
    return '$animal · $system';
  }

  @override
  String get studyStructures => 'On this plate';

  @override
  String get studyMissing => 'That material is not in Study.';

  @override
  String get studyMale => 'Male';

  @override
  String get studyFemale => 'Female';

  @override
  String get studyRegionHead => 'Head';

  @override
  String get studyRegionAxial => 'Spine and trunk';

  @override
  String get studyRegionFore => 'Thoracic limb';

  @override
  String get studyRegionHind => 'Pelvic limb';

  @override
  String get studyRegionShell => 'Shell';

  @override
  String get studyRegionTail => 'Tail';

  @override
  String get studyRegionViscera => 'Structures';

  @override
  String get studyRegionMale => 'Male';

  @override
  String get studyRegionFemale => 'Female';

  @override
  String axialFormula(int c, int t, int l) {
    return 'Count: C$c T$t L$l';
  }

  @override
  String axialFormulaSacral(int c, int t, int l, int s) {
    return 'Count: C$c T$t L$l S$s';
  }

  @override
  String get axialUncounted =>
      'No vertebral count: only the regions are named.';

  @override
  String get studyBoneCaption =>
      'Cervical and lumbar vertebrae are drawn one by one when the count is fixed. Ribs show the region, not one line per bone. Caudal vertebrae are not numbered.';

  @override
  String get studyShellCaption =>
      'The trunk sits inside the shell. This plate does not number vertebrae.';

  @override
  String get studyCaimanCaption =>
      'Skull, trunk, tail and osteoderms. This plate does not number vertebrae.';

  @override
  String get studyAnimalHorse => 'Horse';

  @override
  String get studyAnimalDog => 'Dog';

  @override
  String get studyAnimalTurtle => 'Turtle';

  @override
  String get studyAnimalCat => 'Cat';

  @override
  String get studyAnimalRabbit => 'Rabbit';

  @override
  String get studyAnimalCaiman => 'Caiman';

  @override
  String get studyBlurbHorse => 'Long skull and a single digit';

  @override
  String get studyBlurbDog => 'Carnivore, separate radius and ulna';

  @override
  String get studyBlurbTurtle => 'Shell fused to the trunk';

  @override
  String get studyBlurbCat => 'Vestigial clavicle and a long tail';

  @override
  String get studyBlurbRabbit => 'Large tibia and ever-growing incisors';

  @override
  String get studyBlurbCaiman => 'Osteoderms, gastralia and a long tail';

  @override
  String get studySystemSkeletal => 'Skeletal system';

  @override
  String get studySystemMuscular => 'Muscular system';

  @override
  String get studySystemDigestive => 'Digestive system';

  @override
  String get studySystemRespiratory => 'Respiratory system';

  @override
  String get studySystemCirculatory => 'Circulatory system';

  @override
  String get studySystemUrinary => 'Urinary system';

  @override
  String get studySystemNervous => 'Nervous system';

  @override
  String get studySystemReproductive => 'Reproductive system';

  @override
  String get noteHorseSkeletal =>
      'Long skull, no clavicle, radius and ulna partly fused. The fore digit has a cannon bone, fetlock, pastern, short pastern and coffin bone. Hind limb: pelvis, femur, tibia, hock and hind fetlock. The fibula is reduced.';

  @override
  String get noteHorseMuscular =>
      'Regional groups. The fetlock stay apparatus is tendons and ligaments, not a single muscle.';

  @override
  String get noteHorseDigestive =>
      'A small stomach and a large cecum, with a bulky large colon. Not the short gut of a carnivore.';

  @override
  String get noteHorseRespiratory => 'Airway to large lungs and a diaphragm.';

  @override
  String get noteHorseCirculatory =>
      'Four-chamber heart: atria, ventricles, aorta, venae cavae and pulmonary artery.';

  @override
  String get noteHorseUrinary =>
      'Two kidneys, ureters, bladder and urethra. The right kidney is heart-shaped.';

  @override
  String get noteHorseNervous =>
      'Brain (olfactory bulb, hemispheres, cerebellum and brainstem) and spinal cord. No nuclei are marked.';

  @override
  String get noteHorseReproductive =>
      'Male and female on one plate: gonads and tracts. The female has uterine horns.';

  @override
  String get noteDogSkeletal =>
      'Carnivore skull and mandible, separate radius and ulna, os coxae and its own fibula. No clavicle is drawn.';

  @override
  String get noteDogMuscular => 'Neck, back, limbs, abdomen and tail.';

  @override
  String get noteDogDigestive =>
      'Carnivore with a simple stomach and a small cecum.';

  @override
  String get noteDogRespiratory =>
      'Nares, larynx, trachea, bronchi, lungs and diaphragm.';

  @override
  String get noteDogCirculatory => 'Four chambers and the great vessels.';

  @override
  String get noteDogUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteDogNervous =>
      'Brain and spinal cord, no nuclei. The cord runs to a short tail.';

  @override
  String get noteDogReproductive =>
      'Male and female mammal. Uterus with horns.';

  @override
  String get noteCatSkeletal =>
      'Same carnivore base, with a vestigial clavicle (unlike the dog), a more flexible spine and a long tail.';

  @override
  String get noteCatMuscular =>
      'The same carnivore groups. The long tail has its own muscles.';

  @override
  String get noteCatDigestive =>
      'Simple stomach and small cecum, as in a carnivore.';

  @override
  String get noteCatRespiratory => 'Airway, lungs and diaphragm.';

  @override
  String get noteCatCirculatory => 'Four chambers and the great vessels.';

  @override
  String get noteCatUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteCatNervous =>
      'Brain and spinal cord, no nuclei. The cord follows the long tail.';

  @override
  String get noteCatReproductive =>
      'Male and female mammal, with uterine horns.';

  @override
  String get noteRabbitSkeletal =>
      'Light skull. On the head, the incisors grow continuously. Long pelvis, very large tibia, fibula partly fused to the tibia.';

  @override
  String get noteRabbitMuscular =>
      'The pelvic-limb extensors, used in hopping, stand out.';

  @override
  String get noteRabbitDigestive =>
      'The cecum is huge and fills much of the abdomen.';

  @override
  String get noteRabbitRespiratory => 'Mammal airway, lungs and diaphragm.';

  @override
  String get noteRabbitCirculatory => 'Four chambers and the great vessels.';

  @override
  String get noteRabbitUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteRabbitNervous => 'Brain and spinal cord, no nuclei.';

  @override
  String get noteRabbitReproductive =>
      'The female has a duplex uterus, with two cervices. The male shows testis, epididymis, deferent duct and penis.';

  @override
  String get noteTurtleSkeletal =>
      'The shell (carapace and plastron) is the central skeleton and is fused to the ribs and trunk vertebrae. The skull has no temporal fenestrae. The limbs end in digits.';

  @override
  String get noteTurtleMuscular =>
      'Neck retractors and limb muscles. Axial muscle lies under the carapace, not a mammalian abdominal wall.';

  @override
  String get noteTurtleDigestive =>
      'Esophagus, stomach and intestine end at the cloaca.';

  @override
  String get noteTurtleRespiratory =>
      'The lungs sit dorsally, under the carapace. The shell limits the thorax and there is no mammalian diaphragm.';

  @override
  String get noteTurtleCirculatory =>
      'Two atria and one ventricle with an incomplete septum, plus the aortic arches. Not a four-chamber heart.';

  @override
  String get noteTurtleUrinary =>
      'Kidneys, ureters and bladder open toward the cloaca.';

  @override
  String get noteTurtleNervous => 'Brain and spinal cord, no nuclei.';

  @override
  String get noteTurtleReproductive =>
      'Male and female both reach the cloaca. The phallus is marked.';

  @override
  String get noteCaimanSkeletal =>
      'Long skull, dorsal osteoderms, ribs, gastralia and a tail of long vertebrae. The limbs are short and their bones are named.';

  @override
  String get noteCaimanMuscular =>
      'Jaw adductors, epaxial muscles, short limbs and tail muscle.';

  @override
  String get noteCaimanDigestive =>
      'Esophagus, stomach and intestine to the cloaca.';

  @override
  String get noteCaimanRespiratory =>
      'Nares on the snout, trachea, lungs and diaphragmatic muscle.';

  @override
  String get noteCaimanCirculatory =>
      'Four-chamber heart, right aorta, left aorta and the foramen of Panizza.';

  @override
  String get noteCaimanUrinary =>
      'Kidneys and ureters to the cloaca. There is no urinary bladder.';

  @override
  String get noteCaimanNervous =>
      'Brain and spinal cord. The cord continues along the tail. No nuclei.';

  @override
  String get noteCaimanReproductive =>
      'The male has one phallus, not hemipenes. The female has ovary and oviduct. Both use the cloaca.';

  @override
  String get partCervical => 'Cervical vertebrae';

  @override
  String partCervicalN(int count) {
    return 'Cervical vertebrae ($count)';
  }

  @override
  String get partThoracic => 'Thoracic vertebrae';

  @override
  String partThoracicN(int count) {
    return 'Thoracic vertebrae ($count)';
  }

  @override
  String get partLumbar => 'Lumbar vertebrae';

  @override
  String partLumbarN(int count) {
    return 'Lumbar vertebrae ($count)';
  }

  @override
  String get partSacral => 'Sacrum';

  @override
  String partSacralN(int count) {
    return 'Sacrum ($count)';
  }

  @override
  String get partElongatedSkull => 'Elongated skull';

  @override
  String get partMandible => 'Mandible';

  @override
  String get partCaudalVar => 'Caudal vertebrae (variable number)';

  @override
  String get partRibs => 'Ribs';

  @override
  String get partSternum => 'Sternum';

  @override
  String get partNoClavicle => 'No clavicle';

  @override
  String get partScapula => 'Scapula';

  @override
  String get partHumerus => 'Humerus';

  @override
  String get partRadiusUlnaFused => 'Radius and ulna partly fused';

  @override
  String get partCarpus => 'Carpus';

  @override
  String get partCannonMc3 => 'Third metacarpal (cannon bone)';

  @override
  String get partFetlock => 'Fetlock (sesamoid bones)';

  @override
  String get partPastern => 'Long pastern (proximal phalanx)';

  @override
  String get partCoronet => 'Short pastern (middle phalanx)';

  @override
  String get partCoffin => 'Coffin bone (distal phalanx)';

  @override
  String get partPelvis => 'Pelvis';

  @override
  String get partFemur => 'Femur';

  @override
  String get partTibia => 'Tibia';

  @override
  String get partFibulaReduced => 'Reduced fibula';

  @override
  String get partHock => 'Hock';

  @override
  String get partCannonMt3 => 'Third metatarsal (hind cannon)';

  @override
  String get partHindFetlock => 'Hind fetlock';

  @override
  String get partHindDigit => 'Hind pastern and coffin bone';

  @override
  String get partSkull => 'Skull';

  @override
  String get partRadius => 'Radius';

  @override
  String get partUlna => 'Ulna';

  @override
  String get partMetacarpus => 'Metacarpus';

  @override
  String get partPhalanges => 'Phalanges';

  @override
  String get partCoxal => 'Os coxae';

  @override
  String get partFibula => 'Fibula';

  @override
  String get partTarsus => 'Tarsus';

  @override
  String get partMetatarsus => 'Metatarsus';

  @override
  String get partHindPhalanges => 'Hind phalanges';

  @override
  String get partCaudalLong => 'Long tail (caudal vertebrae)';

  @override
  String get partVestigialClavicle => 'Vestigial clavicle';

  @override
  String get partLightSkull => 'Light skull';

  @override
  String get partIncisors => 'Continuously growing incisors';

  @override
  String get partLongPelvis => 'Long pelvis';

  @override
  String get partLargeTibia => 'Very large tibia';

  @override
  String get partFibulaPartial => 'Fibula partly fused to the tibia';

  @override
  String get partAnapsidSkull => 'Anapsid skull (no fenestrae)';

  @override
  String get partCarapace => 'Carapace';

  @override
  String get partPlastron => 'Plastron';

  @override
  String get partFusedRibs => 'Ribs fused to the carapace';

  @override
  String get partFusedTrunkVertebrae => 'Trunk vertebrae fused to the shell';

  @override
  String get partScapulaInside => 'Scapula (inside the shell)';

  @override
  String get partCoracoid => 'Coracoid';

  @override
  String get partManusDigits => 'Manus digits';

  @override
  String get partPelvisInside => 'Pelvis (inside the shell)';

  @override
  String get partPesDigits => 'Pes digits';

  @override
  String get partOsteoderms => 'Osteoderms';

  @override
  String get partGastralia => 'Gastralia';

  @override
  String get partTrunkVertebrae => 'Trunk vertebrae';

  @override
  String get partCaudalVertebrae => 'Caudal vertebrae';

  @override
  String get partOral => 'Oral cavity';

  @override
  String get partEsophagus => 'Esophagus';

  @override
  String get partSmallStomach => 'Small stomach';

  @override
  String get partSmallIntestine => 'Small intestine';

  @override
  String get partLargeCecum => 'Large cecum';

  @override
  String get partLargeColon => 'Large colon';

  @override
  String get partSmallColon => 'Small colon';

  @override
  String get partRectum => 'Rectum';

  @override
  String get partSimpleStomach => 'Simple stomach';

  @override
  String get partSmallCecum => 'Small cecum';

  @override
  String get partColon => 'Colon';

  @override
  String get partStomach => 'Stomach';

  @override
  String get partHugeCecum => 'Huge cecum';

  @override
  String get partProximalColon => 'Proximal colon';

  @override
  String get partIntestine => 'Intestine';

  @override
  String get partCloaca => 'Cloaca';

  @override
  String get partNares => 'Nares';

  @override
  String get partLarynx => 'Larynx';

  @override
  String get partTrachea => 'Trachea';

  @override
  String get partBronchi => 'Bronchi';

  @override
  String get partLungs => 'Lungs';

  @override
  String get partDiaphragm => 'Diaphragm';

  @override
  String get partDorsalLungs => 'Dorsal lungs (under the carapace)';

  @override
  String get partNoDiaphragm => 'No mammalian diaphragm';

  @override
  String get partDiaphragmaticMuscle => 'Diaphragmatic muscle (hepatic piston)';

  @override
  String get partRightAtrium => 'Right atrium';

  @override
  String get partLeftAtrium => 'Left atrium';

  @override
  String get partRightVentricle => 'Right ventricle';

  @override
  String get partLeftVentricle => 'Left ventricle';

  @override
  String get partAorta => 'Aorta';

  @override
  String get partVenaCava => 'Venae cavae';

  @override
  String get partPulmonaryArtery => 'Pulmonary artery';

  @override
  String get partVentricle => 'Ventricle (incomplete septum)';

  @override
  String get partAorticArches => 'Aortic arches';

  @override
  String get partRightAorta => 'Right aorta';

  @override
  String get partLeftAorta => 'Left aorta';

  @override
  String get partPanizza => 'Foramen of Panizza';

  @override
  String get partKidney => 'Kidney';

  @override
  String get partUreter => 'Ureter';

  @override
  String get partBladder => 'Bladder';

  @override
  String get partUrethra => 'Urethra';

  @override
  String get partRightKidneyHeart => 'Right kidney (heart-shaped)';

  @override
  String get partLeftKidney => 'Left kidney';

  @override
  String get partNoBladder => 'No urinary bladder';

  @override
  String get partOlfactoryBulb => 'Olfactory bulb';

  @override
  String get partCerebrum => 'Cerebral hemispheres';

  @override
  String get partCerebellum => 'Cerebellum';

  @override
  String get partBrainstem => 'Brainstem';

  @override
  String get partSpinalCord => 'Spinal cord';

  @override
  String get partSpinalCordTail => 'Spinal cord (continues along the tail)';

  @override
  String get partNeckMuscles => 'Neck muscles';

  @override
  String get partEpaxial => 'Epaxial muscles';

  @override
  String get partThoracicLimbMuscles => 'Thoracic limb muscles';

  @override
  String get partAbdominalWall => 'Abdominal wall';

  @override
  String get partPelvicLimbMuscles => 'Pelvic limb muscles';

  @override
  String get partStayApparatus => 'Fetlock stay apparatus';

  @override
  String get partTailMuscles => 'Tail muscles';

  @override
  String get partPelvicExtensors => 'Pelvic limb extensors';

  @override
  String get partNeckRetractors => 'Neck retractors';

  @override
  String get partAxialUnderShell => 'Axial muscles under the carapace';

  @override
  String get partLimbMuscles => 'Limb muscles';

  @override
  String get partJawAdductors => 'Jaw adductors';

  @override
  String get partTestis => 'Testis';

  @override
  String get partEpididymis => 'Epididymis';

  @override
  String get partDeferens => 'Deferent duct';

  @override
  String get partPenis => 'Penis';

  @override
  String get partOvary => 'Ovary';

  @override
  String get partUterineHorn => 'Uterine horn';

  @override
  String get partUterineBody => 'Uterine body';

  @override
  String get partVagina => 'Vagina';

  @override
  String get partDuplexCervix => 'Two uterine cervices';

  @override
  String get partPhallus => 'Phallus';

  @override
  String get partOviduct => 'Oviduct';

  @override
  String get studyAnimalParrot => 'Parrot';

  @override
  String get studyAnimalDuck => 'Duck';

  @override
  String get studyAnimalTiger => 'Tiger';

  @override
  String get studyBlurbParrot => 'Hooked beak, keel and grasping foot';

  @override
  String get studyBlurbDuck => 'Filter bill and webbed feet';

  @override
  String get studyBlurbTiger => 'Large canines and a leaping limb';

  @override
  String get studyHabitatsTitle => 'Habitats';

  @override
  String get studyHabitatsBlurb => 'Where each atlas animal lives';

  @override
  String get studyHabitatsIntro =>
      'Each group opens the animal, with body, skeleton and organs.';

  @override
  String get studyHabitatTurtleNote =>
      'The tortoise in this atlas is terrestrial. It is not in the wetland: its foot is not webbed.';

  @override
  String get studyHabitatDomestic => 'Domestic';

  @override
  String get studyHabitatWetland => 'Wetland';

  @override
  String get studyHabitatLandWater => 'Land and water';

  @override
  String get studyHabitatJungle => 'Forest';

  @override
  String studyHabitatSentence(String habitat, String anatomy) {
    return 'Habitat: $habitat. $anatomy';
  }

  @override
  String get studyHabitatHorse =>
      'A single hoofed digit carries the weight on firm ground.';

  @override
  String get studyHabitatDog =>
      'Separate radius and ulna let the paw rotate in household work.';

  @override
  String get studyHabitatCat =>
      'The vestigial clavicle lengthens the reach of a short household leap.';

  @override
  String get studyHabitatRabbit =>
      'The long tibia drives the hop and the incisors grow with a plant diet.';

  @override
  String get studyHabitatTurtle =>
      'It is terrestrial: the shell is the bony center and the foot has no swamp web.';

  @override
  String get studyHabitatCaiman =>
      'The long tail and raised snout suit still water.';

  @override
  String get studyHabitatParrot =>
      'The hooked beak opens food and the zygodactyl foot climbs.';

  @override
  String get studyHabitatDuck =>
      'The webbed foot swims and the broad bill filters water.';

  @override
  String get studyHabitatTiger =>
      'The powerful hind limb and large canines serve the leap and the prey.';

  @override
  String get studyPlateBody => 'Body';

  @override
  String get studyPlateSkeleton => 'Skeleton';

  @override
  String get studyPlateOrgans => 'Vital organs';

  @override
  String get studyPlateTeethFront => 'Teeth, front view';

  @override
  String get studyPlateTeethSide => 'Teeth, side view';

  @override
  String get studyPlateGynecoFront => 'Gynecology, front view';

  @override
  String get studyPlateGynecoSide => 'Gynecology, side view';

  @override
  String get studyOpenPlate => 'Open plate and guide';

  @override
  String get studyPlateHint => 'Pinch the plate to enlarge it.';

  @override
  String get studyPlateGuide => 'Guide';

  @override
  String get studyWrittenSystems => 'Systems in text';

  @override
  String get noteParrotSkeletal =>
      'A bird with a hooked beak and no teeth. The column is not numbered: furcula, keel, synsacrum and pygostyle. The wing has humerus, radius, ulna and carpometacarpus. The foot is zygodactyl.';

  @override
  String get noteParrotMuscular =>
      'The pectoral muscle anchors on the keel. Flexors close the grasping foot.';

  @override
  String get noteParrotDigestive =>
      'Crop, proventriculus, gizzard and intestine to the cloaca. The beak has no teeth.';

  @override
  String get noteParrotRespiratory =>
      'Lungs with air sacs and a syrinx. There is no mammal diaphragm.';

  @override
  String get noteParrotCirculatory => 'Four chambers and a right aortic arch.';

  @override
  String get noteParrotUrinary =>
      'Kidneys and ureters to the cloaca. There is no urinary bladder.';

  @override
  String get noteParrotNervous =>
      'Hemispheres, optic lobe and cerebellum. No nuclei.';

  @override
  String get noteParrotReproductive =>
      'The functional ovary is the left one. There is no phallus; both sexes use the cloaca.';

  @override
  String get noteDuckSkeletal =>
      'A broad filter bill and, on the body, a webbed foot. The skeleton shows a long tibiotarsus, furcula, keel, synsacrum and pygostyle. No mammal count.';

  @override
  String get noteDuckMuscular =>
      'Flight pectoral muscle and muscles that move the webbed foot.';

  @override
  String get noteDuckDigestive =>
      'The bill filters. The tract is avian: crop, proventriculus, gizzard and cloaca.';

  @override
  String get noteDuckRespiratory =>
      'Air sacs and bird lungs, without a mammal diaphragm. The nares open on the broad bill.';

  @override
  String get noteDuckCirculatory => 'Four chambers and a right aortic arch.';

  @override
  String get noteDuckUrinary =>
      'The ureters empty into the cloaca. There is no urinary bladder.';

  @override
  String get noteDuckNervous =>
      'An avian brain with an optic lobe. The olfactory bulb is small.';

  @override
  String get noteDuckReproductive =>
      'The male has a phallus. The female has a left ovary and an oviduct to the cloaca.';

  @override
  String get noteTigerSkeletal =>
      'A robust skull and long canines, not the skull of a house cat. C7 T13 L7. Vestigial clavicle. Thick humerus and femur. Retractile claws and a long tail.';

  @override
  String get noteTigerMuscular =>
      'Jaw adductors for the canine bite and hind-limb extensors for the leap.';

  @override
  String get noteTigerDigestive =>
      'A simple stomach and a small cecum in a large carnivore. The canines break the prey.';

  @override
  String get noteTigerRespiratory =>
      'A mammal airway to large lungs and a diaphragm. There are no air sacs.';

  @override
  String get noteTigerCirculatory =>
      'Four chambers, aorta, venae cavae and pulmonary artery, at the size of a leaping felid.';

  @override
  String get noteTigerUrinary =>
      'Two kidneys, ureters, bladder and urethra, in a large felid.';

  @override
  String get noteTigerNervous =>
      'A felid brain. The cord runs along the tail that balances the leap. No nuclei.';

  @override
  String get noteTigerReproductive =>
      'Testis, epididymis, deferent duct and penis. The female has uterine horns. Ovulation does not depend on mating, unlike the domestic cat.';

  @override
  String get partHookedBeak => 'Hooked beak';

  @override
  String get partNoTeeth => 'No teeth';

  @override
  String get partPneumaticBones => 'Pneumatic bones';

  @override
  String get partFurcula => 'Furcula';

  @override
  String get partKeel => 'Keel';

  @override
  String get partSynsacrum => 'Synsacrum';

  @override
  String get partPygostyle => 'Pygostyle';

  @override
  String get partCarpometacarpus => 'Carpometacarpus';

  @override
  String get partTibiotarsus => 'Tibiotarsus';

  @override
  String get partTarsometatarsus => 'Tarsometatarsus';

  @override
  String get partZygodactyl => 'Zygodactyl foot';

  @override
  String get partBroadBeak => 'Broad bill';

  @override
  String get partFilterLamellae => 'Bill lamellae';

  @override
  String get partWebMembrane => 'Interdigital web';

  @override
  String get partRobustSkull => 'Robust skull';

  @override
  String get partLargeCanines => 'Large canines';

  @override
  String get partLargeHumerus => 'Robust humerus';

  @override
  String get partLargeFemur => 'Robust femur';

  @override
  String get partRetractileClaws => 'Retractile claws';

  @override
  String get partHindRetractileClaws => 'Hind retractile claws';

  @override
  String get partCrop => 'Crop';

  @override
  String get partProventriculus => 'Proventriculus';

  @override
  String get partGizzard => 'Gizzard';

  @override
  String get partSyrinx => 'Syrinx';

  @override
  String get partAirSacs => 'Air sacs';

  @override
  String get partNoMammalDiaphragm => 'No mammal diaphragm';

  @override
  String get partRightAorticArch => 'Right aortic arch';

  @override
  String get partOpticLobe => 'Optic lobe';

  @override
  String get partPectoralis => 'Pectoral muscle';

  @override
  String get partWingMuscles => 'Wing muscles';

  @override
  String get partGripFlexors => 'Grasping-foot flexors';

  @override
  String get partPaddleMuscles => 'Webbed-foot muscles';

  @override
  String get partLeapExtensors => 'Leap extensors';

  @override
  String get partLeftOvary => 'Left ovary';

  @override
  String get studyAnimalCow => 'Cow';

  @override
  String get studyAnimalBull => 'Bull';

  @override
  String get studyAnimalSheep => 'Sheep';

  @override
  String get studyAnimalMonkey => 'Monkey';

  @override
  String get studyAnimalPig => 'Pig';

  @override
  String get studyAnimalGoat => 'Goat';

  @override
  String get studyBlurbCow => 'Udder and four stomach compartments';

  @override
  String get studyBlurbBull => 'Farm ruminant without an udder';

  @override
  String get studyBlurbSheep => 'Wool and a ruminant stomach';

  @override
  String get studyBlurbMonkey => 'Tail, clavicle and five digits';

  @override
  String get studyBlurbPig => 'Snout and a simple stomach';

  @override
  String get studyBlurbGoat => 'Goat with an udder and a rumen';

  @override
  String get studyHabitatCow =>
      'An udder and a four-part stomach in a farm ruminant.';

  @override
  String get studyHabitatBull =>
      'It ruminates like the cow and has no udder. It lives on the farm.';

  @override
  String get studyHabitatSheep => 'Wool covers a two-toed ruminant in the pen.';

  @override
  String get studyHabitatMonkey =>
      'A tail, a real clavicle and five digits in the forest. It is not a human.';

  @override
  String get studyHabitatPig =>
      'A snout for rooting and a simple stomach, on the farm.';

  @override
  String get studyHabitatGoat =>
      'A farm goat: hair, an udder and a ruminant stomach.';

  @override
  String get noteCowSkeletal =>
      'C7 T13 L6 S5. There is no clavicle. Metacarpus and metatarsus serve two digits.';

  @override
  String get noteCowMuscular =>
      'Neck, back, abdominal wall, limbs and tail of a grazing cow.';

  @override
  String get noteCowDigestive =>
      'The stomach splits into rumen, reticulum, omasum and abomasum.';

  @override
  String get noteCowRespiratory =>
      'Nares, larynx, trachea, bronchi, lungs and a diaphragm.';

  @override
  String get noteCowCirculatory =>
      'Four chambers, aorta, venae cavae and pulmonary artery.';

  @override
  String get noteCowUrinary => 'Two kidneys, ureters, bladder and urethra.';

  @override
  String get noteCowNervous => 'A bovine brain and spinal cord. No nuclei.';

  @override
  String get noteCowReproductive =>
      'The female has an udder, uterine horns and a vagina. The male has testis, epididymis, deferent duct and penis.';

  @override
  String get noteBullSkeletal =>
      'The same formula as the cow: C7 T13 L6 S5. No clavicle. Two digits. The udder is not part of the skeleton.';

  @override
  String get noteBullMuscular =>
      'The same bovine muscle as the cow, with a heavier neck.';

  @override
  String get noteBullDigestive =>
      'Rumen, reticulum, omasum and abomasum. The bull ruminates as the cow does.';

  @override
  String get noteBullRespiratory =>
      'A mammal airway to the lungs and a diaphragm.';

  @override
  String get noteBullCirculatory =>
      'A four-chamber heart, aorta and pulmonary artery.';

  @override
  String get noteBullUrinary =>
      'Kidneys, ureters, bladder and urethra of a bovine.';

  @override
  String get noteBullNervous => 'The bull brain and cord. No nuclei.';

  @override
  String get noteBullReproductive =>
      'Testis, epididymis, deferent duct and penis. This atlas does not put an udder on the bull.';

  @override
  String get noteSheepSkeletal =>
      'A sheep with wool on the body. No clavicle. Metacarpus and metatarsus of two digits.';

  @override
  String get noteSheepMuscular =>
      'Neck, back, abdomen, limbs and tail under the wool.';

  @override
  String get noteSheepDigestive =>
      'A ruminant: rumen, reticulum, omasum and abomasum.';

  @override
  String get noteSheepRespiratory =>
      'Mammal lungs separated from the abdomen by the diaphragm.';

  @override
  String get noteSheepCirculatory =>
      'Four chambers, aorta, venae cavae and pulmonary artery.';

  @override
  String get noteSheepUrinary => 'Two kidneys, ureters, bladder and urethra.';

  @override
  String get noteSheepNervous => 'A sheep brain and spinal cord. No nuclei.';

  @override
  String get noteSheepReproductive =>
      'The female has an udder, uterine horns and a vagina. The male has testis and penis.';

  @override
  String get noteMonkeySkeletal =>
      'A primate with a tail. A real clavicle, not a vestige. Five digits on hand and foot. It is not a human.';

  @override
  String get noteMonkeyMuscular =>
      'Neck, back, limbs with a clavicle, and a long tail.';

  @override
  String get noteMonkeyDigestive =>
      'A one-chamber simple stomach. The monkey does not ruminate.';

  @override
  String get noteMonkeyRespiratory => 'Mammal lungs and a diaphragm.';

  @override
  String get noteMonkeyCirculatory =>
      'A four-chamber heart, aorta and pulmonary artery.';

  @override
  String get noteMonkeyUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteMonkeyNervous =>
      'A primate brain and a cord that runs along the tail. No nuclei.';

  @override
  String get noteMonkeyReproductive =>
      'Testis, epididymis, deferent duct and penis. The female has uterine horns, not the cow udder.';

  @override
  String get notePigSkeletal =>
      'A snout in front. No clavicle. Four legs with separate radius and ulna.';

  @override
  String get notePigMuscular =>
      'Neck, back, abdomen, four legs and a short tail.';

  @override
  String get notePigDigestive =>
      'A one-chamber simple stomach. There is no rumen, reticulum, omasum or abomasum.';

  @override
  String get notePigRespiratory =>
      'Mammal lungs and a diaphragm. Air enters through the snout.';

  @override
  String get notePigCirculatory =>
      'Four chambers, aorta, venae cavae and pulmonary artery.';

  @override
  String get notePigUrinary => 'Two kidneys, ureters, bladder and urethra.';

  @override
  String get notePigNervous => 'A pig brain and spinal cord. No nuclei.';

  @override
  String get notePigReproductive =>
      'Testis, epididymis, deferent duct and penis. The female has uterine horns, not a ruminant udder.';

  @override
  String get noteGoatSkeletal =>
      'A goat, not a sheep: hair instead of wool. No clavicle. Two digits on metacarpus and metatarsus.';

  @override
  String get noteGoatMuscular => 'Limbs and trunk of a farm goat, with a tail.';

  @override
  String get noteGoatDigestive =>
      'A ruminant stomach: rumen, reticulum, omasum and abomasum.';

  @override
  String get noteGoatRespiratory =>
      'A mammal diaphragm between lungs and abdomen.';

  @override
  String get noteGoatCirculatory => 'A four-chamber heart and an aorta.';

  @override
  String get noteGoatUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteGoatNervous => 'A goat brain and cord. No nuclei.';

  @override
  String get noteGoatReproductive =>
      'The female has a goat udder. The male has testis, epididymis, deferent duct and penis.';

  @override
  String get partTwoDigitMetacarpus => 'Metacarpus (two digits)';

  @override
  String get partTwoDigitMetatarsus => 'Metatarsus (two digits)';

  @override
  String get partRumen => 'Rumen';

  @override
  String get partReticulum => 'Reticulum';

  @override
  String get partOmasum => 'Omasum';

  @override
  String get partAbomasum => 'Abomasum';

  @override
  String get partUdder => 'Udder';

  @override
  String get partSnout => 'Snout';

  @override
  String get partClavicle => 'Clavicle';

  @override
  String get partFiveDigits => 'Five digits';

  @override
  String get partHindFiveDigits => 'Five hind digits';

  @override
  String get partCompartment1 => 'Compartment 1';

  @override
  String get partCompartment2 => 'Compartment 2';

  @override
  String get partCompartment3 => 'Compartment 3';

  @override
  String get studyAnimalHen => 'Hen';

  @override
  String get studyAnimalGuineaPig => 'Guinea pig';

  @override
  String get studyAnimalLlama => 'Llama';

  @override
  String get studyAnimalIguana => 'Iguana';

  @override
  String get studyAnimalHamster => 'Hamster';

  @override
  String get studyBlurbHen => 'Crop, gizzard and toes';

  @override
  String get studyBlurbGuineaPig => 'Huge cecum and no long tail';

  @override
  String get studyBlurbLlama => 'Three compartments, not four';

  @override
  String get studyBlurbIguana => 'Long tail and no shell';

  @override
  String get studyBlurbHamster => 'Cheek pouches and a simple stomach';

  @override
  String get studyHabitatHen =>
      'A farm bird with a crop and two unwebbed feet.';

  @override
  String get studyHabitatGuineaPig =>
      'A house or farm rodent with a huge cecum.';

  @override
  String get studyHabitatLlama =>
      'A long-necked camelid. The stomach has three compartments.';

  @override
  String get studyHabitatIguana =>
      'A forest reptile with a crest and a long tail. It has no shell.';

  @override
  String get studyHabitatHamster => 'A small house rodent with cheek pouches.';

  @override
  String get noteHenSkeletal =>
      'Furcula, keel, synsacrum and pygostyle. The beak is short, not hooked and not a duck bill. Two toes-feet, no web.';

  @override
  String get noteHenMuscular =>
      'Flight pectoral muscle, wing muscles and neck.';

  @override
  String get noteHenDigestive =>
      'Crop, proventriculus, gizzard and cloaca. The hen does have a crop.';

  @override
  String get noteHenRespiratory =>
      'Air sacs and bird lungs. There is no mammal diaphragm.';

  @override
  String get noteHenCirculatory => 'Four chambers and a right aortic arch.';

  @override
  String get noteHenUrinary =>
      'The ureters empty into the cloaca. There is no urinary bladder.';

  @override
  String get noteHenNervous => 'A bird brain with an optic lobe. No nuclei.';

  @override
  String get noteHenReproductive =>
      'The male has a phallus. The female has a left ovary and an oviduct to the cloaca.';

  @override
  String get noteGuineaPigSkeletal =>
      'Rodent incisors and a clavicle. A short skull. No long tail.';

  @override
  String get noteGuineaPigMuscular =>
      'Neck, back, abdomen and four short legs.';

  @override
  String get noteGuineaPigDigestive =>
      'A simple stomach and a huge cecum, where fiber ferments.';

  @override
  String get noteGuineaPigRespiratory => 'Mammal lungs and a diaphragm.';

  @override
  String get noteGuineaPigCirculatory =>
      'Four chambers, an aorta and a pulmonary artery.';

  @override
  String get noteGuineaPigUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteGuineaPigNervous => 'A rodent brain and cord. No nuclei.';

  @override
  String get noteGuineaPigReproductive =>
      'Testis and penis. The female has uterine horns and two cervices.';

  @override
  String get noteLlamaSkeletal =>
      'A long neck and no clavicle. C7 T12 L7 S5. Two digits with a nail and a pad.';

  @override
  String get noteLlamaMuscular =>
      'A long neck, a trunk and four legs of a camelid.';

  @override
  String get noteLlamaDigestive =>
      'Three compartments. Rumen, reticulum, omasum and abomasum are not separate.';

  @override
  String get noteLlamaRespiratory => 'Mammal lungs and a diaphragm.';

  @override
  String get noteLlamaCirculatory =>
      'Four chambers, an aorta and a pulmonary artery.';

  @override
  String get noteLlamaUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteLlamaNervous => 'A camelid brain and cord. No nuclei.';

  @override
  String get noteLlamaReproductive =>
      'The female has an udder. The male has testis, epididymis, deferent duct and penis.';

  @override
  String get noteIguanaSkeletal =>
      'A reptile skull, ribs and a long tail. Four legs. No shell.';

  @override
  String get noteIguanaMuscular =>
      'Muscles of the back, the four legs and the tail.';

  @override
  String get noteIguanaDigestive => 'A large herbivore colon and a cloaca.';

  @override
  String get noteIguanaRespiratory =>
      'Lungs in the trunk. There is no mammal diaphragm.';

  @override
  String get noteIguanaCirculatory =>
      'A three-chamber heart, not the four chambers of a caiman.';

  @override
  String get noteIguanaUrinary => 'Kidneys, ureters, a bladder and a cloaca.';

  @override
  String get noteIguanaNervous =>
      'A reptile brain and a cord that runs along the tail. No nuclei.';

  @override
  String get noteIguanaReproductive =>
      'The male has a phallus. The female has an ovary and an oviduct to the cloaca.';

  @override
  String get noteHamsterSkeletal =>
      'A small skull, incisors and a clavicle. A very short tail. The cheek pouches are not bone.';

  @override
  String get noteHamsterMuscular => 'Neck, back, abdomen and four small legs.';

  @override
  String get noteHamsterDigestive =>
      'Cheek pouches and a one-chamber simple stomach.';

  @override
  String get noteHamsterRespiratory => 'Mammal lungs and a diaphragm.';

  @override
  String get noteHamsterCirculatory =>
      'Four chambers, an aorta and a pulmonary artery.';

  @override
  String get noteHamsterUrinary => 'Kidneys, ureters, bladder and urethra.';

  @override
  String get noteHamsterNervous => 'A small rodent brain and cord. No nuclei.';

  @override
  String get noteHamsterReproductive =>
      'Testis and penis. The female has uterine horns.';
}
