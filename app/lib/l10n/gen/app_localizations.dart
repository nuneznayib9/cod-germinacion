import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Clínica veterinaria'**
  String get appTitle;

  /// No description provided for @demoBanner.
  ///
  /// In es, this message translates to:
  /// **'Datos de prueba en este dispositivo. No es la nube de la clínica.'**
  String get demoBanner;

  /// No description provided for @loginTitle.
  ///
  /// In es, this message translates to:
  /// **'Acceso del personal'**
  String get loginTitle;

  /// No description provided for @loginLocalNotice.
  ///
  /// In es, this message translates to:
  /// **'Elige tu usuario. La clave no se muestra en esta pantalla.'**
  String get loginLocalNotice;

  /// No description provided for @passwordLabel.
  ///
  /// In es, this message translates to:
  /// **'Clave local'**
  String get passwordLabel;

  /// No description provided for @emailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo'**
  String get emailLabel;

  /// No description provided for @signIn.
  ///
  /// In es, this message translates to:
  /// **'Entrar'**
  String get signIn;

  /// No description provided for @roleClinicAdmin.
  ///
  /// In es, this message translates to:
  /// **'Administración de la clínica'**
  String get roleClinicAdmin;

  /// No description provided for @roleVeterinarian.
  ///
  /// In es, this message translates to:
  /// **'Veterinario'**
  String get roleVeterinarian;

  /// No description provided for @roleReceptionist.
  ///
  /// In es, this message translates to:
  /// **'Recepción'**
  String get roleReceptionist;

  /// No description provided for @roleAssistant.
  ///
  /// In es, this message translates to:
  /// **'Asistente'**
  String get roleAssistant;

  /// No description provided for @homeGreeting.
  ///
  /// In es, this message translates to:
  /// **'Hola, {name}'**
  String homeGreeting(String name);

  /// No description provided for @activeClinic.
  ///
  /// In es, this message translates to:
  /// **'Clínica activa'**
  String get activeClinic;

  /// No description provided for @pets.
  ///
  /// In es, this message translates to:
  /// **'Mascotas'**
  String get pets;

  /// No description provided for @settings.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get settings;

  /// No description provided for @newPatient.
  ///
  /// In es, this message translates to:
  /// **'Nuevo tutor y mascota'**
  String get newPatient;

  /// No description provided for @signOut.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get signOut;

  /// No description provided for @language.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// No description provided for @spanish.
  ///
  /// In es, this message translates to:
  /// **'Español'**
  String get spanish;

  /// No description provided for @english.
  ///
  /// In es, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @petStatusActive.
  ///
  /// In es, this message translates to:
  /// **'Activa'**
  String get petStatusActive;

  /// No description provided for @petStatusDeceased.
  ///
  /// In es, this message translates to:
  /// **'Fallecida'**
  String get petStatusDeceased;

  /// No description provided for @petStatusTransferred.
  ///
  /// In es, this message translates to:
  /// **'Transferida'**
  String get petStatusTransferred;

  /// No description provided for @petStatusLost.
  ///
  /// In es, this message translates to:
  /// **'Extraviada'**
  String get petStatusLost;

  /// No description provided for @speciesDog.
  ///
  /// In es, this message translates to:
  /// **'Perro'**
  String get speciesDog;

  /// No description provided for @speciesCat.
  ///
  /// In es, this message translates to:
  /// **'Gato'**
  String get speciesCat;

  /// No description provided for @allergyHeader.
  ///
  /// In es, this message translates to:
  /// **'Alergias y crónicos'**
  String get allergyHeader;

  /// No description provided for @noAlerts.
  ///
  /// In es, this message translates to:
  /// **'Sin alertas registradas'**
  String get noAlerts;

  /// No description provided for @allergyLine.
  ///
  /// In es, this message translates to:
  /// **'Alergia: {substance}'**
  String allergyLine(String substance);

  /// No description provided for @chronicLine.
  ///
  /// In es, this message translates to:
  /// **'Crónico: {label}'**
  String chronicLine(String label);

  /// No description provided for @newConsultation.
  ///
  /// In es, this message translates to:
  /// **'Nueva consulta'**
  String get newConsultation;

  /// No description provided for @dentistry.
  ///
  /// In es, this message translates to:
  /// **'Odontología'**
  String get dentistry;

  /// No description provided for @soapSubjective.
  ///
  /// In es, this message translates to:
  /// **'Motivo'**
  String get soapSubjective;

  /// No description provided for @soapObjective.
  ///
  /// In es, this message translates to:
  /// **'Notas objetivas'**
  String get soapObjective;

  /// No description provided for @soapAssessment.
  ///
  /// In es, this message translates to:
  /// **'Análisis'**
  String get soapAssessment;

  /// No description provided for @soapPlan.
  ///
  /// In es, this message translates to:
  /// **'Plan'**
  String get soapPlan;

  /// No description provided for @saveDraft.
  ///
  /// In es, this message translates to:
  /// **'Guardar borrador'**
  String get saveDraft;

  /// No description provided for @signAction.
  ///
  /// In es, this message translates to:
  /// **'Firmar'**
  String get signAction;

  /// No description provided for @addendum.
  ///
  /// In es, this message translates to:
  /// **'Addendum'**
  String get addendum;

  /// No description provided for @addAddendum.
  ///
  /// In es, this message translates to:
  /// **'Añadir addendum firmado'**
  String get addAddendum;

  /// No description provided for @signedLocked.
  ///
  /// In es, this message translates to:
  /// **'Consulta firmada. El texto SOAP no se edita.'**
  String get signedLocked;

  /// No description provided for @savedOnDevice.
  ///
  /// In es, this message translates to:
  /// **'Guardado en este dispositivo.'**
  String get savedOnDevice;

  /// No description provided for @noSuccess.
  ///
  /// In es, this message translates to:
  /// **'No quedó confirmado.'**
  String get noSuccess;

  /// No description provided for @prescription.
  ///
  /// In es, this message translates to:
  /// **'Receta'**
  String get prescription;

  /// No description provided for @drugName.
  ///
  /// In es, this message translates to:
  /// **'Fármaco'**
  String get drugName;

  /// No description provided for @mgPerKg.
  ///
  /// In es, this message translates to:
  /// **'mg/kg'**
  String get mgPerKg;

  /// No description provided for @weightKg.
  ///
  /// In es, this message translates to:
  /// **'Peso (kg)'**
  String get weightKg;

  /// No description provided for @totalMg.
  ///
  /// In es, this message translates to:
  /// **'Total: {value} mg'**
  String totalMg(String value);

  /// No description provided for @confirmItem.
  ///
  /// In es, this message translates to:
  /// **'El veterinario confirma'**
  String get confirmItem;

  /// No description provided for @licenseNumber.
  ///
  /// In es, this message translates to:
  /// **'Licencia del veterinario'**
  String get licenseNumber;

  /// No description provided for @issuePrescription.
  ///
  /// In es, this message translates to:
  /// **'Emitir línea'**
  String get issuePrescription;

  /// No description provided for @notIssued.
  ///
  /// In es, this message translates to:
  /// **'La línea no quedó emitida.'**
  String get notIssued;

  /// No description provided for @licenseRequired.
  ///
  /// In es, this message translates to:
  /// **'Falta la licencia. La receta no se cierra.'**
  String get licenseRequired;

  /// No description provided for @finding.
  ///
  /// In es, this message translates to:
  /// **'Hallazgo'**
  String get finding;

  /// No description provided for @procedure.
  ///
  /// In es, this message translates to:
  /// **'Procedimiento'**
  String get procedure;

  /// No description provided for @tartar.
  ///
  /// In es, this message translates to:
  /// **'Sarro'**
  String get tartar;

  /// No description provided for @gingivitis.
  ///
  /// In es, this message translates to:
  /// **'Gingivitis'**
  String get gingivitis;

  /// No description provided for @fracture.
  ///
  /// In es, this message translates to:
  /// **'Fractura'**
  String get fracture;

  /// No description provided for @missingTooth.
  ///
  /// In es, this message translates to:
  /// **'Ausencia'**
  String get missingTooth;

  /// No description provided for @mobility.
  ///
  /// In es, this message translates to:
  /// **'Movilidad'**
  String get mobility;

  /// No description provided for @cleaning.
  ///
  /// In es, this message translates to:
  /// **'Limpieza'**
  String get cleaning;

  /// No description provided for @extraction.
  ///
  /// In es, this message translates to:
  /// **'Extracción'**
  String get extraction;

  /// No description provided for @saveFinding.
  ///
  /// In es, this message translates to:
  /// **'Guardar hallazgo en la consulta'**
  String get saveFinding;

  /// No description provided for @saveProcedure.
  ///
  /// In es, this message translates to:
  /// **'Guardar procedimiento en la consulta'**
  String get saveProcedure;

  /// No description provided for @toothLabel.
  ///
  /// In es, this message translates to:
  /// **'Pieza {number}'**
  String toothLabel(int number);

  /// No description provided for @photosOptional.
  ///
  /// In es, this message translates to:
  /// **'Fotos de 4 ángulos (opcionales). No bloquean la consulta.'**
  String get photosOptional;

  /// No description provided for @skipReason.
  ///
  /// In es, this message translates to:
  /// **'Motivo si se omite'**
  String get skipReason;

  /// No description provided for @angleFront.
  ///
  /// In es, this message translates to:
  /// **'Frente'**
  String get angleFront;

  /// No description provided for @angleLeft.
  ///
  /// In es, this message translates to:
  /// **'Izquierda'**
  String get angleLeft;

  /// No description provided for @angleRight.
  ///
  /// In es, this message translates to:
  /// **'Derecha'**
  String get angleRight;

  /// No description provided for @angleRear.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get angleRear;

  /// No description provided for @kindGeneral.
  ///
  /// In es, this message translates to:
  /// **'Medicina general'**
  String get kindGeneral;

  /// No description provided for @kindDentistry.
  ///
  /// In es, this message translates to:
  /// **'Odontología'**
  String get kindDentistry;

  /// No description provided for @statusDraft.
  ///
  /// In es, this message translates to:
  /// **'Borrador'**
  String get statusDraft;

  /// No description provided for @statusClosedSigned.
  ///
  /// In es, this message translates to:
  /// **'Firmada'**
  String get statusClosedSigned;

  /// No description provided for @consultationTitle.
  ///
  /// In es, this message translates to:
  /// **'Consulta'**
  String get consultationTitle;

  /// No description provided for @noConsultations.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay consultas.'**
  String get noConsultations;

  /// No description provided for @weightHistory.
  ///
  /// In es, this message translates to:
  /// **'Pesos'**
  String get weightHistory;

  /// No description provided for @addWeight.
  ///
  /// In es, this message translates to:
  /// **'Añadir peso'**
  String get addWeight;

  /// No description provided for @consultations.
  ///
  /// In es, this message translates to:
  /// **'Consultas'**
  String get consultations;

  /// No description provided for @ownerName.
  ///
  /// In es, this message translates to:
  /// **'Nombre del tutor'**
  String get ownerName;

  /// No description provided for @petName.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la mascota'**
  String get petName;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @assessmentLocked.
  ///
  /// In es, this message translates to:
  /// **'Este rol no escribe la evaluación.'**
  String get assessmentLocked;

  /// No description provided for @vitals.
  ///
  /// In es, this message translates to:
  /// **'Signos vitales'**
  String get vitals;

  /// No description provided for @temperature.
  ///
  /// In es, this message translates to:
  /// **'Temperatura (°C)'**
  String get temperature;

  /// No description provided for @heartRate.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia cardíaca'**
  String get heartRate;

  /// No description provided for @respiratoryRate.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia respiratoria'**
  String get respiratoryRate;

  /// No description provided for @outOfRangeNotice.
  ///
  /// In es, this message translates to:
  /// **'{field} está fuera del rango de referencia. No es un diagnóstico.'**
  String outOfRangeNotice(String field);

  /// No description provided for @speciesLabel.
  ///
  /// In es, this message translates to:
  /// **'Especie'**
  String get speciesLabel;

  /// No description provided for @chooseUser.
  ///
  /// In es, this message translates to:
  /// **'Elige un usuario de prueba'**
  String get chooseUser;

  /// No description provided for @patientSaved.
  ///
  /// In es, this message translates to:
  /// **'Tutor y mascota guardados en este dispositivo.'**
  String get patientSaved;

  /// No description provided for @emptyPets.
  ///
  /// In es, this message translates to:
  /// **'No hay mascotas en la clínica activa.'**
  String get emptyPets;

  /// No description provided for @openSign.
  ///
  /// In es, this message translates to:
  /// **'Abrir firma'**
  String get openSign;

  /// No description provided for @openPrescription.
  ///
  /// In es, this message translates to:
  /// **'Abrir receta'**
  String get openPrescription;

  /// No description provided for @signIntro.
  ///
  /// In es, this message translates to:
  /// **'Al firmar, la consulta pasa a cerrada y deja de editarse.'**
  String get signIntro;

  /// No description provided for @signDone.
  ///
  /// In es, this message translates to:
  /// **'Consulta firmada en este dispositivo.'**
  String get signDone;

  /// No description provided for @addendumHint.
  ///
  /// In es, this message translates to:
  /// **'Texto de la corrección'**
  String get addendumHint;

  /// No description provided for @addendumSaved.
  ///
  /// In es, this message translates to:
  /// **'Addendum guardado en este dispositivo.'**
  String get addendumSaved;

  /// No description provided for @selectTooth.
  ///
  /// In es, this message translates to:
  /// **'Elige una pieza de esta especie.'**
  String get selectTooth;

  /// No description provided for @noFindings.
  ///
  /// In es, this message translates to:
  /// **'Esta consulta todavía no tiene hallazgos.'**
  String get noFindings;

  /// No description provided for @doseNeedsNumbers.
  ///
  /// In es, this message translates to:
  /// **'La dosis necesita mg/kg y el peso en kg.'**
  String get doseNeedsNumbers;

  /// No description provided for @prescriptionIntro.
  ///
  /// In es, this message translates to:
  /// **'Nada se emite solo. Hace falta confirmación y licencia.'**
  String get prescriptionIntro;

  /// No description provided for @roleCannotSign.
  ///
  /// In es, this message translates to:
  /// **'Este rol no firma.'**
  String get roleCannotSign;

  /// No description provided for @roleCannotPrescribe.
  ///
  /// In es, this message translates to:
  /// **'Este rol no prescribe.'**
  String get roleCannotPrescribe;

  /// No description provided for @roleCannotAssess.
  ///
  /// In es, this message translates to:
  /// **'Este rol no escribe la evaluación.'**
  String get roleCannotAssess;

  /// No description provided for @closedSignedError.
  ///
  /// In es, this message translates to:
  /// **'La nota firmada no se edita.'**
  String get closedSignedError;

  /// No description provided for @addendumOnlyAfterClosed.
  ///
  /// In es, this message translates to:
  /// **'El addendum solo existe después de firmar.'**
  String get addendumOnlyAfterClosed;

  /// No description provided for @itemNotConfirmed.
  ///
  /// In es, this message translates to:
  /// **'Sin confirmación del veterinario la línea no se emite.'**
  String get itemNotConfirmed;

  /// No description provided for @toothNotInFormula.
  ///
  /// In es, this message translates to:
  /// **'Esa pieza no existe en la fórmula de esta especie.'**
  String get toothNotInFormula;

  /// No description provided for @notDentistryConsultation.
  ///
  /// In es, this message translates to:
  /// **'El odontograma va en una consulta de odontología.'**
  String get notDentistryConsultation;

  /// No description provided for @badCredentials.
  ///
  /// In es, this message translates to:
  /// **'Clave local incorrecta.'**
  String get badCredentials;

  /// No description provided for @requiredField.
  ///
  /// In es, this message translates to:
  /// **'Faltan datos.'**
  String get requiredField;

  /// No description provided for @notFound.
  ///
  /// In es, this message translates to:
  /// **'No está en la clínica activa.'**
  String get notFound;

  /// No description provided for @wrongClinic.
  ///
  /// In es, this message translates to:
  /// **'Esa clínica no está en tus membresías.'**
  String get wrongClinic;

  /// No description provided for @markDeceased.
  ///
  /// In es, this message translates to:
  /// **'Marcar fallecida'**
  String get markDeceased;

  /// No description provided for @markTransferred.
  ///
  /// In es, this message translates to:
  /// **'Marcar transferida'**
  String get markTransferred;

  /// No description provided for @markLost.
  ///
  /// In es, this message translates to:
  /// **'Marcar extraviada'**
  String get markLost;

  /// No description provided for @markActive.
  ///
  /// In es, this message translates to:
  /// **'Marcar activa'**
  String get markActive;

  /// No description provided for @statusUpdated.
  ///
  /// In es, this message translates to:
  /// **'Estado actualizado en este dispositivo. La mascota sigue en la ficha.'**
  String get statusUpdated;

  /// No description provided for @photoRef.
  ///
  /// In es, this message translates to:
  /// **'Referencia (opcional)'**
  String get photoRef;

  /// No description provided for @weightValue.
  ///
  /// In es, this message translates to:
  /// **'{kg} kg'**
  String weightValue(String kg);

  /// No description provided for @findingsTitle.
  ///
  /// In es, this message translates to:
  /// **'Hallazgos de esta consulta'**
  String get findingsTitle;

  /// No description provided for @proceduresTitle.
  ///
  /// In es, this message translates to:
  /// **'Procedimientos de esta consulta'**
  String get proceduresTitle;

  /// No description provided for @formulaCount.
  ///
  /// In es, this message translates to:
  /// **'{count} piezas en la fórmula'**
  String formulaCount(int count);

  /// No description provided for @searchHint.
  ///
  /// In es, this message translates to:
  /// **'Buscar mascota, tutor o teléfono'**
  String get searchHint;

  /// No description provided for @searchEmpty.
  ///
  /// In es, this message translates to:
  /// **'Ninguna mascota coincide con la búsqueda.'**
  String get searchEmpty;

  /// No description provided for @draftsTitle.
  ///
  /// In es, this message translates to:
  /// **'Consultas en borrador'**
  String get draftsTitle;

  /// No description provided for @noDrafts.
  ///
  /// In es, this message translates to:
  /// **'No hay consultas en borrador.'**
  String get noDrafts;

  /// No description provided for @ownerPhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono del tutor'**
  String get ownerPhone;

  /// No description provided for @sexLabel.
  ///
  /// In es, this message translates to:
  /// **'Sexo'**
  String get sexLabel;

  /// No description provided for @sexMale.
  ///
  /// In es, this message translates to:
  /// **'Macho'**
  String get sexMale;

  /// No description provided for @sexFemale.
  ///
  /// In es, this message translates to:
  /// **'Hembra'**
  String get sexFemale;

  /// No description provided for @sexUnknown.
  ///
  /// In es, this message translates to:
  /// **'Sin registrar'**
  String get sexUnknown;

  /// No description provided for @allergyFlag.
  ///
  /// In es, this message translates to:
  /// **'Alergia'**
  String get allergyFlag;

  /// No description provided for @tutorLabel.
  ///
  /// In es, this message translates to:
  /// **'Tutor'**
  String get tutorLabel;

  /// No description provided for @backToFile.
  ///
  /// In es, this message translates to:
  /// **'Volver a la ficha'**
  String get backToFile;

  /// No description provided for @patientsTitle.
  ///
  /// In es, this message translates to:
  /// **'Pacientes'**
  String get patientsTitle;

  /// No description provided for @signConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Firmar esta consulta?'**
  String get signConfirmTitle;

  /// No description provided for @signConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'La consulta quedará cerrada. Después solo se añade una addenda.'**
  String get signConfirmBody;

  /// No description provided for @confirmAction.
  ///
  /// In es, this message translates to:
  /// **'Confirmar'**
  String get confirmAction;

  /// No description provided for @cancelAction.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelAction;

  /// No description provided for @addendumReason.
  ///
  /// In es, this message translates to:
  /// **'Motivo de la addenda'**
  String get addendumReason;

  /// No description provided for @administrationRoute.
  ///
  /// In es, this message translates to:
  /// **'Vía'**
  String get administrationRoute;

  /// No description provided for @frequency.
  ///
  /// In es, this message translates to:
  /// **'Frecuencia'**
  String get frequency;

  /// No description provided for @weightUsed.
  ///
  /// In es, this message translates to:
  /// **'Peso de la ficha: {kg} kg'**
  String weightUsed(String kg);

  /// No description provided for @moreVitals.
  ///
  /// In es, this message translates to:
  /// **'Más signos'**
  String get moreVitals;

  /// No description provided for @objectiveTitle.
  ///
  /// In es, this message translates to:
  /// **'Objetivo'**
  String get objectiveTitle;

  /// No description provided for @noReason.
  ///
  /// In es, this message translates to:
  /// **'Sin motivo'**
  String get noReason;

  /// No description provided for @petData.
  ///
  /// In es, this message translates to:
  /// **'Datos'**
  String get petData;

  /// No description provided for @saveChart.
  ///
  /// In es, this message translates to:
  /// **'Guardar en la consulta'**
  String get saveChart;

  /// No description provided for @toothNumber.
  ///
  /// In es, this message translates to:
  /// **'Número de pieza'**
  String get toothNumber;

  /// No description provided for @toothHelp.
  ///
  /// In es, this message translates to:
  /// **'Si la pieza no existe en esta especie, no se guarda.'**
  String get toothHelp;

  /// No description provided for @issuedSummary.
  ///
  /// In es, this message translates to:
  /// **'Receta emitida'**
  String get issuedSummary;

  /// No description provided for @chooseSex.
  ///
  /// In es, this message translates to:
  /// **'Elige el sexo.'**
  String get chooseSex;

  /// No description provided for @quadrantUpperRight.
  ///
  /// In es, this message translates to:
  /// **'Superior derecho'**
  String get quadrantUpperRight;

  /// No description provided for @quadrantUpperLeft.
  ///
  /// In es, this message translates to:
  /// **'Superior izquierdo'**
  String get quadrantUpperLeft;

  /// No description provided for @quadrantLowerLeft.
  ///
  /// In es, this message translates to:
  /// **'Inferior izquierdo'**
  String get quadrantLowerLeft;

  /// No description provided for @quadrantLowerRight.
  ///
  /// In es, this message translates to:
  /// **'Inferior derecho'**
  String get quadrantLowerRight;

  /// No description provided for @statusLabel.
  ///
  /// In es, this message translates to:
  /// **'Estado'**
  String get statusLabel;

  /// No description provided for @agenda.
  ///
  /// In es, this message translates to:
  /// **'Agenda'**
  String get agenda;

  /// No description provided for @agendaToday.
  ///
  /// In es, this message translates to:
  /// **'Citas de hoy'**
  String get agendaToday;

  /// No description provided for @agendaEmpty.
  ///
  /// In es, this message translates to:
  /// **'Hoy no hay citas.'**
  String get agendaEmpty;

  /// No description provided for @appointments.
  ///
  /// In es, this message translates to:
  /// **'Citas'**
  String get appointments;

  /// No description provided for @noAppointments.
  ///
  /// In es, this message translates to:
  /// **'Esta ficha todavía no tiene citas.'**
  String get noAppointments;

  /// No description provided for @newAppointment.
  ///
  /// In es, this message translates to:
  /// **'Nueva cita'**
  String get newAppointment;

  /// No description provided for @rescheduleAppointment.
  ///
  /// In es, this message translates to:
  /// **'Reprogramar'**
  String get rescheduleAppointment;

  /// No description provided for @appointmentTitle.
  ///
  /// In es, this message translates to:
  /// **'Cita'**
  String get appointmentTitle;

  /// No description provided for @chooseDate.
  ///
  /// In es, this message translates to:
  /// **'Elige la fecha.'**
  String get chooseDate;

  /// No description provided for @chooseTime.
  ///
  /// In es, this message translates to:
  /// **'Elige la hora.'**
  String get chooseTime;

  /// No description provided for @durationMinutes.
  ///
  /// In es, this message translates to:
  /// **'Duración (minutos)'**
  String get durationMinutes;

  /// No description provided for @durationValue.
  ///
  /// In es, this message translates to:
  /// **'{count} min'**
  String durationValue(int count);

  /// No description provided for @veterinarian.
  ///
  /// In es, this message translates to:
  /// **'Veterinario'**
  String get veterinarian;

  /// No description provided for @chooseVeterinarian.
  ///
  /// In es, this message translates to:
  /// **'Elige un veterinario de esta clínica.'**
  String get chooseVeterinarian;

  /// No description provided for @statusScheduled.
  ///
  /// In es, this message translates to:
  /// **'Programada'**
  String get statusScheduled;

  /// No description provided for @statusConfirmed.
  ///
  /// In es, this message translates to:
  /// **'Confirmada'**
  String get statusConfirmed;

  /// No description provided for @statusInProgress.
  ///
  /// In es, this message translates to:
  /// **'En consulta'**
  String get statusInProgress;

  /// No description provided for @statusCompleted.
  ///
  /// In es, this message translates to:
  /// **'Completada'**
  String get statusCompleted;

  /// No description provided for @statusCancelled.
  ///
  /// In es, this message translates to:
  /// **'Cancelada'**
  String get statusCancelled;

  /// No description provided for @statusNoShow.
  ///
  /// In es, this message translates to:
  /// **'No asistió'**
  String get statusNoShow;

  /// No description provided for @confirmAppointment.
  ///
  /// In es, this message translates to:
  /// **'Confirmar cita'**
  String get confirmAppointment;

  /// No description provided for @markArrival.
  ///
  /// In es, this message translates to:
  /// **'Marcar llegada'**
  String get markArrival;

  /// No description provided for @completeAppointment.
  ///
  /// In es, this message translates to:
  /// **'Completar'**
  String get completeAppointment;

  /// No description provided for @cancelAppointment.
  ///
  /// In es, this message translates to:
  /// **'Cancelar cita'**
  String get cancelAppointment;

  /// No description provided for @markNoShow.
  ///
  /// In es, this message translates to:
  /// **'No asistió'**
  String get markNoShow;

  /// No description provided for @appointmentUpdated.
  ///
  /// In es, this message translates to:
  /// **'Cita actualizada en este dispositivo.'**
  String get appointmentUpdated;

  /// No description provided for @roleCannotSchedule.
  ///
  /// In es, this message translates to:
  /// **'Este rol no crea ni reprograma citas.'**
  String get roleCannotSchedule;

  /// No description provided for @roleCannotCancel.
  ///
  /// In es, this message translates to:
  /// **'Este rol no cancela citas.'**
  String get roleCannotCancel;

  /// No description provided for @appointmentClosed.
  ///
  /// In es, this message translates to:
  /// **'Esa cita ya no cambia de estado.'**
  String get appointmentClosed;

  /// No description provided for @invalidTransition.
  ///
  /// In es, this message translates to:
  /// **'Ese cambio de estado no está permitido.'**
  String get invalidTransition;

  /// No description provided for @cannotReschedule.
  ///
  /// In es, this message translates to:
  /// **'Esa cita ya no se reprograma.'**
  String get cannotReschedule;

  /// No description provided for @vaccinations.
  ///
  /// In es, this message translates to:
  /// **'Vacunas'**
  String get vaccinations;

  /// No description provided for @dewormings.
  ///
  /// In es, this message translates to:
  /// **'Desparasitaciones'**
  String get dewormings;

  /// No description provided for @noVaccinations.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay vacunas.'**
  String get noVaccinations;

  /// No description provided for @noDewormings.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay desparasitaciones.'**
  String get noDewormings;

  /// No description provided for @newVaccination.
  ///
  /// In es, this message translates to:
  /// **'Nueva vacuna'**
  String get newVaccination;

  /// No description provided for @newDeworming.
  ///
  /// In es, this message translates to:
  /// **'Nueva desparasitación'**
  String get newDeworming;

  /// No description provided for @productName.
  ///
  /// In es, this message translates to:
  /// **'Producto'**
  String get productName;

  /// No description provided for @manufacturer.
  ///
  /// In es, this message translates to:
  /// **'Laboratorio'**
  String get manufacturer;

  /// No description provided for @batchNumber.
  ///
  /// In es, this message translates to:
  /// **'Lote'**
  String get batchNumber;

  /// No description provided for @chooseAppliedDate.
  ///
  /// In es, this message translates to:
  /// **'Elegir fecha de aplicación'**
  String get chooseAppliedDate;

  /// No description provided for @chooseNextDue.
  ///
  /// In es, this message translates to:
  /// **'Elegir próxima fecha'**
  String get chooseNextDue;

  /// No description provided for @clearNextDue.
  ///
  /// In es, this message translates to:
  /// **'Quitar próxima fecha'**
  String get clearNextDue;

  /// No description provided for @nextDueHint.
  ///
  /// In es, this message translates to:
  /// **'La próxima fecha la eliges tú. La app no la calcula.'**
  String get nextDueHint;

  /// No description provided for @nextDueShort.
  ///
  /// In es, this message translates to:
  /// **'Próxima:'**
  String get nextDueShort;

  /// No description provided for @careBoardTitle.
  ///
  /// In es, this message translates to:
  /// **'Control de cuidado'**
  String get careBoardTitle;

  /// No description provided for @careBoardIntro.
  ///
  /// In es, this message translates to:
  /// **'Solo aparecen las fechas que escribió el veterinario. El sistema no calcula la próxima dosis.'**
  String get careBoardIntro;

  /// No description provided for @careOverdue.
  ///
  /// In es, this message translates to:
  /// **'Vencido'**
  String get careOverdue;

  /// No description provided for @careSoon.
  ///
  /// In es, this message translates to:
  /// **'Próximos 30 días'**
  String get careSoon;

  /// No description provided for @careOverdueEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay controles vencidos.'**
  String get careOverdueEmpty;

  /// No description provided for @careSoonEmpty.
  ///
  /// In es, this message translates to:
  /// **'No hay controles en los próximos 30 días.'**
  String get careSoonEmpty;

  /// No description provided for @ownerCareSheet.
  ///
  /// In es, this message translates to:
  /// **'Ficha para el tutor'**
  String get ownerCareSheet;

  /// No description provided for @ownerCareIntro.
  ///
  /// In es, this message translates to:
  /// **'Esta ficha la muestra el personal. El tutor no tiene cuenta.'**
  String get ownerCareIntro;

  /// No description provided for @careNoDue.
  ///
  /// In es, this message translates to:
  /// **'Sin próxima fecha escrita'**
  String get careNoDue;

  /// No description provided for @careWeight.
  ///
  /// In es, this message translates to:
  /// **'Peso'**
  String get careWeight;

  /// No description provided for @openCareBoard.
  ///
  /// In es, this message translates to:
  /// **'Control de cuidado'**
  String get openCareBoard;

  /// No description provided for @showOwnerSheet.
  ///
  /// In es, this message translates to:
  /// **'Mostrar ficha al tutor'**
  String get showOwnerSheet;

  /// No description provided for @roleLabel.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get roleLabel;

  /// No description provided for @homeDesk.
  ///
  /// In es, this message translates to:
  /// **'Mesa de trabajo'**
  String get homeDesk;

  /// No description provided for @homePages.
  ///
  /// In es, this message translates to:
  /// **'Otras páginas'**
  String get homePages;

  /// No description provided for @themeGallery.
  ///
  /// In es, this message translates to:
  /// **'Galería del tema'**
  String get themeGallery;

  /// No description provided for @themeGalleryBody.
  ///
  /// In es, this message translates to:
  /// **'Así se ven el texto, los botones, los campos y los estados de la clínica.'**
  String get themeGalleryBody;

  /// No description provided for @themeFieldError.
  ///
  /// In es, this message translates to:
  /// **'Falta el correo.'**
  String get themeFieldError;

  /// No description provided for @themeLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo cargar. Inténtalo de nuevo.'**
  String get themeLoadError;

  /// No description provided for @themeGalleryOpen.
  ///
  /// In es, this message translates to:
  /// **'Ver galería del tema'**
  String get themeGalleryOpen;

  /// No description provided for @pagePetsBlurb.
  ///
  /// In es, this message translates to:
  /// **'Fichas, tutores y alertas de cada paciente.'**
  String get pagePetsBlurb;

  /// No description provided for @pageCareBlurb.
  ///
  /// In es, this message translates to:
  /// **'Vacunas y desparasitaciones con la fecha que escribió el veterinario.'**
  String get pageCareBlurb;

  /// No description provided for @pageAgendaBlurb.
  ///
  /// In es, this message translates to:
  /// **'Citas del día y el seguimiento de cada visita.'**
  String get pageAgendaBlurb;

  /// No description provided for @pageStudyBlurb.
  ///
  /// In es, this message translates to:
  /// **'Láminas de anatomía, dientes y reproducción.'**
  String get pageStudyBlurb;

  /// No description provided for @pageInventoryBlurb.
  ///
  /// In es, this message translates to:
  /// **'Existencias, mínimos y movimientos de la clínica.'**
  String get pageInventoryBlurb;

  /// No description provided for @pageClinicBlurb.
  ///
  /// In es, this message translates to:
  /// **'Datos de la clínica y del personal.'**
  String get pageClinicBlurb;

  /// No description provided for @pageNewPatientBlurb.
  ///
  /// In es, this message translates to:
  /// **'Alta de un tutor y de su animal.'**
  String get pageNewPatientBlurb;

  /// No description provided for @petActions.
  ///
  /// In es, this message translates to:
  /// **'Acciones de la ficha'**
  String get petActions;

  /// No description provided for @careCount.
  ///
  /// In es, this message translates to:
  /// **'{count}'**
  String careCount(int count);

  /// No description provided for @notes.
  ///
  /// In es, this message translates to:
  /// **'Notas'**
  String get notes;

  /// No description provided for @activeIngredient.
  ///
  /// In es, this message translates to:
  /// **'Principio activo'**
  String get activeIngredient;

  /// No description provided for @weightAtApplication.
  ///
  /// In es, this message translates to:
  /// **'Peso al aplicar (kg)'**
  String get weightAtApplication;

  /// No description provided for @dose.
  ///
  /// In es, this message translates to:
  /// **'Dosis'**
  String get dose;

  /// No description provided for @roleCannotRecord.
  ///
  /// In es, this message translates to:
  /// **'Este rol no registra vacunas ni desparasitación.'**
  String get roleCannotRecord;

  /// No description provided for @productRequired.
  ///
  /// In es, this message translates to:
  /// **'Falta el producto. No se guardó.'**
  String get productRequired;

  /// No description provided for @appliedAtRequired.
  ///
  /// In es, this message translates to:
  /// **'Falta la fecha de aplicación. No se guardó.'**
  String get appliedAtRequired;

  /// No description provided for @inventory.
  ///
  /// In es, this message translates to:
  /// **'Inventario'**
  String get inventory;

  /// No description provided for @inventoryEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay productos en el inventario.'**
  String get inventoryEmpty;

  /// No description provided for @newInventoryItem.
  ///
  /// In es, this message translates to:
  /// **'Nuevo producto'**
  String get newInventoryItem;

  /// No description provided for @inventoryItem.
  ///
  /// In es, this message translates to:
  /// **'Producto'**
  String get inventoryItem;

  /// No description provided for @unitLabel.
  ///
  /// In es, this message translates to:
  /// **'Unidad'**
  String get unitLabel;

  /// No description provided for @minStock.
  ///
  /// In es, this message translates to:
  /// **'Stock mínimo'**
  String get minStock;

  /// No description provided for @unitCost.
  ///
  /// In es, this message translates to:
  /// **'Precio de compra'**
  String get unitCost;

  /// No description provided for @stockLine.
  ///
  /// In es, this message translates to:
  /// **'Stock: {count} {unit}'**
  String stockLine(int count, String unit);

  /// No description provided for @stockValue.
  ///
  /// In es, this message translates to:
  /// **'Valor: {value}'**
  String stockValue(int value);

  /// No description provided for @unitCostLine.
  ///
  /// In es, this message translates to:
  /// **'Precio de compra: {value}'**
  String unitCostLine(int value);

  /// No description provided for @lowStock.
  ///
  /// In es, this message translates to:
  /// **'Stock en el mínimo o por debajo.'**
  String get lowStock;

  /// No description provided for @movements.
  ///
  /// In es, this message translates to:
  /// **'Movimientos'**
  String get movements;

  /// No description provided for @noMovements.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay movimientos.'**
  String get noMovements;

  /// No description provided for @recordMovement.
  ///
  /// In es, this message translates to:
  /// **'Registrar movimiento'**
  String get recordMovement;

  /// No description provided for @registerClinicalUse.
  ///
  /// In es, this message translates to:
  /// **'Registrar uso'**
  String get registerClinicalUse;

  /// No description provided for @confirmUse.
  ///
  /// In es, this message translates to:
  /// **'Confirmar uso'**
  String get confirmUse;

  /// No description provided for @movementKind.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get movementKind;

  /// No description provided for @kindPurchaseIn.
  ///
  /// In es, this message translates to:
  /// **'Entrada'**
  String get kindPurchaseIn;

  /// No description provided for @kindClinicalUse.
  ///
  /// In es, this message translates to:
  /// **'Uso clínico'**
  String get kindClinicalUse;

  /// No description provided for @kindAdjustment.
  ///
  /// In es, this message translates to:
  /// **'Ajuste'**
  String get kindAdjustment;

  /// No description provided for @kindLoss.
  ///
  /// In es, this message translates to:
  /// **'Pérdida'**
  String get kindLoss;

  /// No description provided for @kindExpired.
  ///
  /// In es, this message translates to:
  /// **'Vencido'**
  String get kindExpired;

  /// No description provided for @quantityLabel.
  ///
  /// In es, this message translates to:
  /// **'Cantidad'**
  String get quantityLabel;

  /// No description provided for @adjustmentDelta.
  ///
  /// In es, this message translates to:
  /// **'Ajuste (entero distinto de cero)'**
  String get adjustmentDelta;

  /// No description provided for @movementReason.
  ///
  /// In es, this message translates to:
  /// **'Motivo'**
  String get movementReason;

  /// No description provided for @chooseConsultation.
  ///
  /// In es, this message translates to:
  /// **'Elige la consulta'**
  String get chooseConsultation;

  /// No description provided for @noConsultationsForUse.
  ///
  /// In es, this message translates to:
  /// **'No hay consultas para ligar el uso.'**
  String get noConsultationsForUse;

  /// No description provided for @chooseProduct.
  ///
  /// In es, this message translates to:
  /// **'Elige un producto'**
  String get chooseProduct;

  /// No description provided for @recordedBy.
  ///
  /// In es, this message translates to:
  /// **'Quién: {name}'**
  String recordedBy(String name);

  /// No description provided for @movementConsultation.
  ///
  /// In es, this message translates to:
  /// **'Consulta: {name}'**
  String movementConsultation(String name);

  /// No description provided for @noInventoryAccess.
  ///
  /// In es, this message translates to:
  /// **'No tienes acceso al inventario.'**
  String get noInventoryAccess;

  /// No description provided for @roleCannotMoveStock.
  ///
  /// In es, this message translates to:
  /// **'Este rol no registra ese movimiento.'**
  String get roleCannotMoveStock;

  /// No description provided for @roleCannotCreateItem.
  ///
  /// In es, this message translates to:
  /// **'Este rol no da de alta productos.'**
  String get roleCannotCreateItem;

  /// No description provided for @nameRequired.
  ///
  /// In es, this message translates to:
  /// **'Sin nombre no se guarda el producto.'**
  String get nameRequired;

  /// No description provided for @unitRequired.
  ///
  /// In es, this message translates to:
  /// **'Falta la unidad. No se guardó.'**
  String get unitRequired;

  /// No description provided for @consultationRequired.
  ///
  /// In es, this message translates to:
  /// **'Elige la consulta. El uso clínico no se registró.'**
  String get consultationRequired;

  /// No description provided for @adjustmentZero.
  ///
  /// In es, this message translates to:
  /// **'Un ajuste en cero no se registra.'**
  String get adjustmentZero;

  /// No description provided for @stockWouldBeNegative.
  ///
  /// In es, this message translates to:
  /// **'El stock no puede quedar negativo. No se registró el movimiento.'**
  String get stockWouldBeNegative;

  /// No description provided for @reasonRequired.
  ///
  /// In es, this message translates to:
  /// **'Falta el motivo. No se registró el movimiento.'**
  String get reasonRequired;

  /// No description provided for @quantityRequired.
  ///
  /// In es, this message translates to:
  /// **'La cantidad tiene que ser mayor que cero.'**
  String get quantityRequired;

  /// No description provided for @movementImmutable.
  ///
  /// In es, this message translates to:
  /// **'No se borra un movimiento. Registra un ajuste.'**
  String get movementImmutable;

  /// No description provided for @minStockInvalid.
  ///
  /// In es, this message translates to:
  /// **'El stock mínimo no es válido.'**
  String get minStockInvalid;

  /// No description provided for @unitCostInvalid.
  ///
  /// In es, this message translates to:
  /// **'El precio de compra no es válido.'**
  String get unitCostInvalid;

  /// No description provided for @clinicEntry.
  ///
  /// In es, this message translates to:
  /// **'Clínica'**
  String get clinicEntry;

  /// No description provided for @clinicData.
  ///
  /// In es, this message translates to:
  /// **'Datos de la clínica'**
  String get clinicData;

  /// No description provided for @clinicName.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la clínica'**
  String get clinicName;

  /// No description provided for @clinicPhone.
  ///
  /// In es, this message translates to:
  /// **'Teléfono'**
  String get clinicPhone;

  /// No description provided for @clinicAddress.
  ///
  /// In es, this message translates to:
  /// **'Dirección'**
  String get clinicAddress;

  /// No description provided for @clinicSaved.
  ///
  /// In es, this message translates to:
  /// **'Datos de la clínica guardados en este dispositivo.'**
  String get clinicSaved;

  /// No description provided for @clinicNameRequired.
  ///
  /// In es, this message translates to:
  /// **'El nombre de la clínica no puede quedar vacío.'**
  String get clinicNameRequired;

  /// No description provided for @staffTitle.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get staffTitle;

  /// No description provided for @staffEmpty.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay personal.'**
  String get staffEmpty;

  /// No description provided for @newStaff.
  ///
  /// In es, this message translates to:
  /// **'Alta de personal'**
  String get newStaff;

  /// No description provided for @fullName.
  ///
  /// In es, this message translates to:
  /// **'Nombre completo'**
  String get fullName;

  /// No description provided for @loginName.
  ///
  /// In es, this message translates to:
  /// **'Usuario'**
  String get loginName;

  /// No description provided for @staffPassword.
  ///
  /// In es, this message translates to:
  /// **'Clave'**
  String get staffPassword;

  /// No description provided for @staffRole.
  ///
  /// In es, this message translates to:
  /// **'Rol'**
  String get staffRole;

  /// No description provided for @staffActive.
  ///
  /// In es, this message translates to:
  /// **'Activo'**
  String get staffActive;

  /// No description provided for @staffInactive.
  ///
  /// In es, this message translates to:
  /// **'Inactivo'**
  String get staffInactive;

  /// No description provided for @deactivateStaff.
  ///
  /// In es, this message translates to:
  /// **'Desactivar'**
  String get deactivateStaff;

  /// No description provided for @deactivateTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Desactivar a esta persona?'**
  String get deactivateTitle;

  /// No description provided for @deactivateBody.
  ///
  /// In es, this message translates to:
  /// **'No se borra. Una persona inactiva no puede entrar.'**
  String get deactivateBody;

  /// No description provided for @staffSaved.
  ///
  /// In es, this message translates to:
  /// **'Persona guardada en este dispositivo.'**
  String get staffSaved;

  /// No description provided for @staffDeactivated.
  ///
  /// In es, this message translates to:
  /// **'Persona desactivada en este dispositivo.'**
  String get staffDeactivated;

  /// No description provided for @staffRequired.
  ///
  /// In es, this message translates to:
  /// **'Sin nombre, usuario o clave no se guarda.'**
  String get staffRequired;

  /// No description provided for @cannotDeactivateSelf.
  ///
  /// In es, this message translates to:
  /// **'No puedes desactivarte.'**
  String get cannotDeactivateSelf;

  /// No description provided for @lastClinicAdmin.
  ///
  /// In es, this message translates to:
  /// **'Tiene que quedar un administrador activo.'**
  String get lastClinicAdmin;

  /// No description provided for @loginTaken.
  ///
  /// In es, this message translates to:
  /// **'Ese usuario ya existe.'**
  String get loginTaken;

  /// No description provided for @inactiveUser.
  ///
  /// In es, this message translates to:
  /// **'Este usuario está inactivo.'**
  String get inactiveUser;

  /// No description provided for @roleCannotManageClinic.
  ///
  /// In es, this message translates to:
  /// **'Este rol no administra la clínica.'**
  String get roleCannotManageClinic;

  /// No description provided for @notPersisted.
  ///
  /// In es, this message translates to:
  /// **'No se escribió en el dispositivo. No quedó guardado.'**
  String get notPersisted;

  /// No description provided for @alreadyInactive.
  ///
  /// In es, this message translates to:
  /// **'Esa persona ya está inactiva.'**
  String get alreadyInactive;

  /// No description provided for @sharePdf.
  ///
  /// In es, this message translates to:
  /// **'Compartir o guardar PDF'**
  String get sharePdf;

  /// No description provided for @pdfNeedsConfirmation.
  ///
  /// In es, this message translates to:
  /// **'La línea no está confirmada por el veterinario o no tiene licencia. No se generó el PDF.'**
  String get pdfNeedsConfirmation;

  /// No description provided for @pdfNotLegal.
  ///
  /// In es, this message translates to:
  /// **'Documento de este dispositivo. No es una factura ni tiene validez legal.'**
  String get pdfNotLegal;

  /// No description provided for @pdfShareFailed.
  ///
  /// In es, this message translates to:
  /// **'No se pudo compartir el PDF.'**
  String get pdfShareFailed;

  /// No description provided for @pdfDate.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get pdfDate;

  /// No description provided for @petLabel.
  ///
  /// In es, this message translates to:
  /// **'Mascota'**
  String get petLabel;

  /// No description provided for @cloudBanner.
  ///
  /// In es, this message translates to:
  /// **'Conectado a la clínica en la nube'**
  String get cloudBanner;

  /// No description provided for @savedInCloud.
  ///
  /// In es, this message translates to:
  /// **'Guardado en la clínica.'**
  String get savedInCloud;

  /// No description provided for @notSavedCloud.
  ///
  /// In es, this message translates to:
  /// **'No se guardó en la clínica.'**
  String get notSavedCloud;

  /// No description provided for @loginCloudHint.
  ///
  /// In es, this message translates to:
  /// **'Estas cuentas son de la clínica en la nube.'**
  String get loginCloudHint;

  /// No description provided for @doseLine.
  ///
  /// In es, this message translates to:
  /// **'Dosis: {value} mg'**
  String doseLine(String value);

  /// No description provided for @studyTitle.
  ///
  /// In es, this message translates to:
  /// **'Estudio'**
  String get studyTitle;

  /// No description provided for @studyIntro.
  ///
  /// In es, this message translates to:
  /// **'Esquemas para el personal. No forman parte de la ficha del paciente.'**
  String get studyIntro;

  /// No description provided for @studyBackIndex.
  ///
  /// In es, this message translates to:
  /// **'Índice de animales'**
  String get studyBackIndex;

  /// No description provided for @studyBackAnimal.
  ///
  /// In es, this message translates to:
  /// **'Volver a {animal}'**
  String studyBackAnimal(String animal);

  /// No description provided for @studyHeading.
  ///
  /// In es, this message translates to:
  /// **'{animal} · {system}'**
  String studyHeading(String animal, String system);

  /// No description provided for @studyStructures.
  ///
  /// In es, this message translates to:
  /// **'En esta lámina'**
  String get studyStructures;

  /// No description provided for @studyMissing.
  ///
  /// In es, this message translates to:
  /// **'Ese material no está en Estudio.'**
  String get studyMissing;

  /// No description provided for @studyMale.
  ///
  /// In es, this message translates to:
  /// **'Macho'**
  String get studyMale;

  /// No description provided for @studyFemale.
  ///
  /// In es, this message translates to:
  /// **'Hembra'**
  String get studyFemale;

  /// No description provided for @studyRegionHead.
  ///
  /// In es, this message translates to:
  /// **'Cabeza'**
  String get studyRegionHead;

  /// No description provided for @studyRegionAxial.
  ///
  /// In es, this message translates to:
  /// **'Columna y tronco'**
  String get studyRegionAxial;

  /// No description provided for @studyRegionFore.
  ///
  /// In es, this message translates to:
  /// **'Miembro torácico'**
  String get studyRegionFore;

  /// No description provided for @studyRegionHind.
  ///
  /// In es, this message translates to:
  /// **'Miembro pelviano'**
  String get studyRegionHind;

  /// No description provided for @studyRegionShell.
  ///
  /// In es, this message translates to:
  /// **'Caparazón'**
  String get studyRegionShell;

  /// No description provided for @studyRegionTail.
  ///
  /// In es, this message translates to:
  /// **'Cola'**
  String get studyRegionTail;

  /// No description provided for @studyRegionViscera.
  ///
  /// In es, this message translates to:
  /// **'Estructuras'**
  String get studyRegionViscera;

  /// No description provided for @studyRegionMale.
  ///
  /// In es, this message translates to:
  /// **'Macho'**
  String get studyRegionMale;

  /// No description provided for @studyRegionFemale.
  ///
  /// In es, this message translates to:
  /// **'Hembra'**
  String get studyRegionFemale;

  /// No description provided for @axialFormula.
  ///
  /// In es, this message translates to:
  /// **'Conteo: C{c} T{t} L{l}'**
  String axialFormula(int c, int t, int l);

  /// No description provided for @axialFormulaSacral.
  ///
  /// In es, this message translates to:
  /// **'Conteo: C{c} T{t} L{l} S{s}'**
  String axialFormulaSacral(int c, int t, int l, int s);

  /// No description provided for @axialUncounted.
  ///
  /// In es, this message translates to:
  /// **'Sin conteo vertebral: solo se nombran las regiones.'**
  String get axialUncounted;

  /// No description provided for @studyBoneCaption.
  ///
  /// In es, this message translates to:
  /// **'Las cervicales y las lumbares se dibujan una a una cuando el conteo es fijo. Las costillas muestran la región, no una línea por hueso. Las caudales no se numeran.'**
  String get studyBoneCaption;

  /// No description provided for @studyShellCaption.
  ///
  /// In es, this message translates to:
  /// **'El tronco va dentro del caparazón. Esta lámina no numera vértebras.'**
  String get studyShellCaption;

  /// No description provided for @studyCaimanCaption.
  ///
  /// In es, this message translates to:
  /// **'Cráneo, tronco, cola y osteodermos. Esta lámina no numera vértebras.'**
  String get studyCaimanCaption;

  /// No description provided for @studyAnimalHorse.
  ///
  /// In es, this message translates to:
  /// **'Caballo'**
  String get studyAnimalHorse;

  /// No description provided for @studyAnimalDog.
  ///
  /// In es, this message translates to:
  /// **'Perro'**
  String get studyAnimalDog;

  /// No description provided for @studyAnimalTurtle.
  ///
  /// In es, this message translates to:
  /// **'Tortuga'**
  String get studyAnimalTurtle;

  /// No description provided for @studyAnimalCat.
  ///
  /// In es, this message translates to:
  /// **'Gato'**
  String get studyAnimalCat;

  /// No description provided for @studyAnimalRabbit.
  ///
  /// In es, this message translates to:
  /// **'Conejo'**
  String get studyAnimalRabbit;

  /// No description provided for @studyAnimalCaiman.
  ///
  /// In es, this message translates to:
  /// **'Caimán'**
  String get studyAnimalCaiman;

  /// No description provided for @studyBlurbHorse.
  ///
  /// In es, this message translates to:
  /// **'Cráneo largo y un dedo con casco'**
  String get studyBlurbHorse;

  /// No description provided for @studyBlurbDog.
  ///
  /// In es, this message translates to:
  /// **'Carnívoro, radio y ulna separados'**
  String get studyBlurbDog;

  /// No description provided for @studyBlurbTurtle.
  ///
  /// In es, this message translates to:
  /// **'Caparazón fusionado al tronco'**
  String get studyBlurbTurtle;

  /// No description provided for @studyBlurbCat.
  ///
  /// In es, this message translates to:
  /// **'Clavícula vestigial y cola larga'**
  String get studyBlurbCat;

  /// No description provided for @studyBlurbRabbit.
  ///
  /// In es, this message translates to:
  /// **'Tibia grande e incisivos continuos'**
  String get studyBlurbRabbit;

  /// No description provided for @studyBlurbCaiman.
  ///
  /// In es, this message translates to:
  /// **'Osteodermos, gastralia y cola larga'**
  String get studyBlurbCaiman;

  /// No description provided for @studySystemSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Sistema óseo'**
  String get studySystemSkeletal;

  /// No description provided for @studySystemMuscular.
  ///
  /// In es, this message translates to:
  /// **'Sistema muscular'**
  String get studySystemMuscular;

  /// No description provided for @studySystemDigestive.
  ///
  /// In es, this message translates to:
  /// **'Sistema digestivo'**
  String get studySystemDigestive;

  /// No description provided for @studySystemRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Sistema respiratorio'**
  String get studySystemRespiratory;

  /// No description provided for @studySystemCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Sistema circulatorio'**
  String get studySystemCirculatory;

  /// No description provided for @studySystemUrinary.
  ///
  /// In es, this message translates to:
  /// **'Sistema urinario'**
  String get studySystemUrinary;

  /// No description provided for @studySystemNervous.
  ///
  /// In es, this message translates to:
  /// **'Sistema nervioso'**
  String get studySystemNervous;

  /// No description provided for @studySystemReproductive.
  ///
  /// In es, this message translates to:
  /// **'Sistema reproductor'**
  String get studySystemReproductive;

  /// No description provided for @noteHorseSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cráneo alargado, sin clavícula, radio y ulna fusionados en parte. El dedo anterior lleva hueso cañón, menudillo, cuartilla, corona y tejuelo. Atrás: pelvis, fémur, tibia, corvejón y menudillo posterior. La fíbula es reducida.'**
  String get noteHorseSkeletal;

  /// No description provided for @noteHorseMuscular.
  ///
  /// In es, this message translates to:
  /// **'Grupos regionales. En el menudillo se marca el aparato de sostén, hecho de tendones y ligamentos, no de un solo músculo.'**
  String get noteHorseMuscular;

  /// No description provided for @noteHorseDigestive.
  ///
  /// In es, this message translates to:
  /// **'Estómago pequeño y ciego grande, con colon mayor voluminoso. No es el tubo corto del carnívoro.'**
  String get noteHorseDigestive;

  /// No description provided for @noteHorseRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Vía aérea hasta pulmones amplios y diafragma.'**
  String get noteHorseRespiratory;

  /// No description provided for @noteHorseCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Corazón de cuatro cámaras: aurículas, ventrículos, aorta, venas cavas y arteria pulmonar.'**
  String get noteHorseCirculatory;

  /// No description provided for @noteHorseUrinary.
  ///
  /// In es, this message translates to:
  /// **'Dos riñones, uréteres, vejiga y uretra. El riñón derecho tiene forma de corazón.'**
  String get noteHorseUrinary;

  /// No description provided for @noteHorseNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo (bulbo olfatorio, hemisferios, cerebelo y tronco) y médula. No se marcan núcleos.'**
  String get noteHorseNervous;

  /// No description provided for @noteHorseReproductive.
  ///
  /// In es, this message translates to:
  /// **'Macho y hembra en el mismo esquema: gónadas y vías. La hembra tiene cuernos uterinos.'**
  String get noteHorseReproductive;

  /// No description provided for @noteDogSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cráneo y mandíbula de carnívoro, radio y ulna separados, coxal y fíbula propia. Aquí no se dibuja clavícula.'**
  String get noteDogSkeletal;

  /// No description provided for @noteDogMuscular.
  ///
  /// In es, this message translates to:
  /// **'Cuello, dorso, miembros, abdomen y cola.'**
  String get noteDogMuscular;

  /// No description provided for @noteDogDigestive.
  ///
  /// In es, this message translates to:
  /// **'Carnívoro de estómago simple y ciego pequeño.'**
  String get noteDogDigestive;

  /// No description provided for @noteDogRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Narinas, laringe, tráquea, bronquios, pulmones y diafragma.'**
  String get noteDogRespiratory;

  /// No description provided for @noteDogCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras y grandes vasos.'**
  String get noteDogCirculatory;

  /// No description provided for @noteDogUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteDogUrinary;

  /// No description provided for @noteDogNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo y médula, sin núcleos. La médula recorre el canal hasta una cola corta.'**
  String get noteDogNervous;

  /// No description provided for @noteDogReproductive.
  ///
  /// In es, this message translates to:
  /// **'Macho y hembra de mamífero. Útero con cuernos.'**
  String get noteDogReproductive;

  /// No description provided for @noteCatSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Base de carnívoro, con clavícula vestigial (a diferencia del perro), columna más flexible y cola larga.'**
  String get noteCatSkeletal;

  /// No description provided for @noteCatMuscular.
  ///
  /// In es, this message translates to:
  /// **'Los mismos grupos del carnívoro. La cola larga lleva su musculatura.'**
  String get noteCatMuscular;

  /// No description provided for @noteCatDigestive.
  ///
  /// In es, this message translates to:
  /// **'Estómago simple y ciego pequeño, como carnívoro.'**
  String get noteCatDigestive;

  /// No description provided for @noteCatRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Vía aérea, pulmones y diafragma.'**
  String get noteCatRespiratory;

  /// No description provided for @noteCatCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras y grandes vasos.'**
  String get noteCatCirculatory;

  /// No description provided for @noteCatUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteCatUrinary;

  /// No description provided for @noteCatNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo y médula, sin núcleos. La médula acompaña la cola larga.'**
  String get noteCatNervous;

  /// No description provided for @noteCatReproductive.
  ///
  /// In es, this message translates to:
  /// **'Macho y hembra de mamífero, con cuernos uterinos.'**
  String get noteCatReproductive;

  /// No description provided for @noteRabbitSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cráneo ligero. En la cabeza, los incisivos crecen de continuo. Pelvis larga, tibia muy desarrollada y fíbula fusionada en parte a la tibia.'**
  String get noteRabbitSkeletal;

  /// No description provided for @noteRabbitMuscular.
  ///
  /// In es, this message translates to:
  /// **'Destacan los extensores del miembro pelviano, los del salto.'**
  String get noteRabbitMuscular;

  /// No description provided for @noteRabbitDigestive.
  ///
  /// In es, this message translates to:
  /// **'El ciego es enorme y ocupa gran parte del abdomen.'**
  String get noteRabbitDigestive;

  /// No description provided for @noteRabbitRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Vía aérea, pulmones y diafragma de mamífero.'**
  String get noteRabbitRespiratory;

  /// No description provided for @noteRabbitCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras y grandes vasos.'**
  String get noteRabbitCirculatory;

  /// No description provided for @noteRabbitUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteRabbitUrinary;

  /// No description provided for @noteRabbitNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo y médula, sin núcleos.'**
  String get noteRabbitNervous;

  /// No description provided for @noteRabbitReproductive.
  ///
  /// In es, this message translates to:
  /// **'La hembra tiene útero dúplex, con dos cuellos. El macho muestra testículo, epidídimo, deferente y pene.'**
  String get noteRabbitReproductive;

  /// No description provided for @noteTurtleSkeletal.
  ///
  /// In es, this message translates to:
  /// **'El caparazón (espaldar y plastrón) es el centro óseo y está fusionado a las costillas y a las vértebras del tronco. El cráneo no tiene fenestras temporales. Las extremidades terminan en dedos.'**
  String get noteTurtleSkeletal;

  /// No description provided for @noteTurtleMuscular.
  ///
  /// In es, this message translates to:
  /// **'Retractores del cuello y músculos de los miembros. Bajo el espaldar hay musculatura axial, no una pared abdominal de mamífero.'**
  String get noteTurtleMuscular;

  /// No description provided for @noteTurtleDigestive.
  ///
  /// In es, this message translates to:
  /// **'Esófago, estómago e intestino terminan en la cloaca.'**
  String get noteTurtleDigestive;

  /// No description provided for @noteTurtleRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Los pulmones quedan dorsales, bajo el espaldar. El caparazón limita el tórax y no hay diafragma de mamífero.'**
  String get noteTurtleRespiratory;

  /// No description provided for @noteTurtleCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Dos aurículas y un ventrículo con tabique incompleto, más los cayados aórticos. No es un corazón de cuatro cámaras.'**
  String get noteTurtleCirculatory;

  /// No description provided for @noteTurtleUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres y vejiga abren hacia la cloaca.'**
  String get noteTurtleUrinary;

  /// No description provided for @noteTurtleNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo y médula, sin núcleos.'**
  String get noteTurtleNervous;

  /// No description provided for @noteTurtleReproductive.
  ///
  /// In es, this message translates to:
  /// **'Macho y hembra desembocan en la cloaca. Se marca el falo.'**
  String get noteTurtleReproductive;

  /// No description provided for @noteCaimanSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cráneo alargado, osteodermos en el dorso, costillas, gastralia y cola con vértebras largas. Las extremidades son cortas y llevan sus huesos.'**
  String get noteCaimanSkeletal;

  /// No description provided for @noteCaimanMuscular.
  ///
  /// In es, this message translates to:
  /// **'Aductores de la mandíbula, epaxiales, miembros cortos y musculatura de la cola.'**
  String get noteCaimanMuscular;

  /// No description provided for @noteCaimanDigestive.
  ///
  /// In es, this message translates to:
  /// **'Esófago, estómago e intestino hasta la cloaca.'**
  String get noteCaimanDigestive;

  /// No description provided for @noteCaimanRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Narinas en el hocico, tráquea, pulmones y músculo diafragmático.'**
  String get noteCaimanRespiratory;

  /// No description provided for @noteCaimanCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Corazón de cuatro cámaras, aorta derecha, aorta izquierda y foramen de Panizza.'**
  String get noteCaimanCirculatory;

  /// No description provided for @noteCaimanUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones y uréteres hacia la cloaca. No hay vejiga urinaria.'**
  String get noteCaimanUrinary;

  /// No description provided for @noteCaimanNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo y médula. La médula sigue por la cola. Sin núcleos.'**
  String get noteCaimanNervous;

  /// No description provided for @noteCaimanReproductive.
  ///
  /// In es, this message translates to:
  /// **'El macho tiene un falo, no hemipenes. La hembra tiene ovario y oviducto. Los dos usan la cloaca.'**
  String get noteCaimanReproductive;

  /// No description provided for @partCervical.
  ///
  /// In es, this message translates to:
  /// **'Vértebras cervicales'**
  String get partCervical;

  /// No description provided for @partCervicalN.
  ///
  /// In es, this message translates to:
  /// **'Vértebras cervicales ({count})'**
  String partCervicalN(int count);

  /// No description provided for @partThoracic.
  ///
  /// In es, this message translates to:
  /// **'Vértebras torácicas'**
  String get partThoracic;

  /// No description provided for @partThoracicN.
  ///
  /// In es, this message translates to:
  /// **'Vértebras torácicas ({count})'**
  String partThoracicN(int count);

  /// No description provided for @partLumbar.
  ///
  /// In es, this message translates to:
  /// **'Vértebras lumbares'**
  String get partLumbar;

  /// No description provided for @partLumbarN.
  ///
  /// In es, this message translates to:
  /// **'Vértebras lumbares ({count})'**
  String partLumbarN(int count);

  /// No description provided for @partSacral.
  ///
  /// In es, this message translates to:
  /// **'Sacro'**
  String get partSacral;

  /// No description provided for @partSacralN.
  ///
  /// In es, this message translates to:
  /// **'Sacro ({count})'**
  String partSacralN(int count);

  /// No description provided for @partElongatedSkull.
  ///
  /// In es, this message translates to:
  /// **'Cráneo alargado'**
  String get partElongatedSkull;

  /// No description provided for @partMandible.
  ///
  /// In es, this message translates to:
  /// **'Mandíbula'**
  String get partMandible;

  /// No description provided for @partCaudalVar.
  ///
  /// In es, this message translates to:
  /// **'Vértebras caudales (número variable)'**
  String get partCaudalVar;

  /// No description provided for @partRibs.
  ///
  /// In es, this message translates to:
  /// **'Costillas'**
  String get partRibs;

  /// No description provided for @partSternum.
  ///
  /// In es, this message translates to:
  /// **'Esternón'**
  String get partSternum;

  /// No description provided for @partNoClavicle.
  ///
  /// In es, this message translates to:
  /// **'No hay clavícula'**
  String get partNoClavicle;

  /// No description provided for @partScapula.
  ///
  /// In es, this message translates to:
  /// **'Escápula'**
  String get partScapula;

  /// No description provided for @partHumerus.
  ///
  /// In es, this message translates to:
  /// **'Húmero'**
  String get partHumerus;

  /// No description provided for @partRadiusUlnaFused.
  ///
  /// In es, this message translates to:
  /// **'Radio y ulna fusionados en parte'**
  String get partRadiusUlnaFused;

  /// No description provided for @partCarpus.
  ///
  /// In es, this message translates to:
  /// **'Carpo'**
  String get partCarpus;

  /// No description provided for @partCannonMc3.
  ///
  /// In es, this message translates to:
  /// **'Tercer metacarpiano (hueso cañón)'**
  String get partCannonMc3;

  /// No description provided for @partFetlock.
  ///
  /// In es, this message translates to:
  /// **'Menudillo (sesamoideos)'**
  String get partFetlock;

  /// No description provided for @partPastern.
  ///
  /// In es, this message translates to:
  /// **'Cuartilla (falange proximal)'**
  String get partPastern;

  /// No description provided for @partCoronet.
  ///
  /// In es, this message translates to:
  /// **'Corona (falange media)'**
  String get partCoronet;

  /// No description provided for @partCoffin.
  ///
  /// In es, this message translates to:
  /// **'Tejuelo (falange distal)'**
  String get partCoffin;

  /// No description provided for @partPelvis.
  ///
  /// In es, this message translates to:
  /// **'Pelvis'**
  String get partPelvis;

  /// No description provided for @partFemur.
  ///
  /// In es, this message translates to:
  /// **'Fémur'**
  String get partFemur;

  /// No description provided for @partTibia.
  ///
  /// In es, this message translates to:
  /// **'Tibia'**
  String get partTibia;

  /// No description provided for @partFibulaReduced.
  ///
  /// In es, this message translates to:
  /// **'Fíbula reducida'**
  String get partFibulaReduced;

  /// No description provided for @partHock.
  ///
  /// In es, this message translates to:
  /// **'Corvejón'**
  String get partHock;

  /// No description provided for @partCannonMt3.
  ///
  /// In es, this message translates to:
  /// **'Tercer metatarsiano (cañón posterior)'**
  String get partCannonMt3;

  /// No description provided for @partHindFetlock.
  ///
  /// In es, this message translates to:
  /// **'Menudillo posterior'**
  String get partHindFetlock;

  /// No description provided for @partHindDigit.
  ///
  /// In es, this message translates to:
  /// **'Cuartilla y tejuelo posteriores'**
  String get partHindDigit;

  /// No description provided for @partSkull.
  ///
  /// In es, this message translates to:
  /// **'Cráneo'**
  String get partSkull;

  /// No description provided for @partRadius.
  ///
  /// In es, this message translates to:
  /// **'Radio'**
  String get partRadius;

  /// No description provided for @partUlna.
  ///
  /// In es, this message translates to:
  /// **'Ulna'**
  String get partUlna;

  /// No description provided for @partMetacarpus.
  ///
  /// In es, this message translates to:
  /// **'Metacarpo'**
  String get partMetacarpus;

  /// No description provided for @partPhalanges.
  ///
  /// In es, this message translates to:
  /// **'Falanges'**
  String get partPhalanges;

  /// No description provided for @partCoxal.
  ///
  /// In es, this message translates to:
  /// **'Coxal'**
  String get partCoxal;

  /// No description provided for @partFibula.
  ///
  /// In es, this message translates to:
  /// **'Fíbula'**
  String get partFibula;

  /// No description provided for @partTarsus.
  ///
  /// In es, this message translates to:
  /// **'Tarso'**
  String get partTarsus;

  /// No description provided for @partMetatarsus.
  ///
  /// In es, this message translates to:
  /// **'Metatarso'**
  String get partMetatarsus;

  /// No description provided for @partHindPhalanges.
  ///
  /// In es, this message translates to:
  /// **'Falanges posteriores'**
  String get partHindPhalanges;

  /// No description provided for @partCaudalLong.
  ///
  /// In es, this message translates to:
  /// **'Cola larga (vértebras caudales)'**
  String get partCaudalLong;

  /// No description provided for @partVestigialClavicle.
  ///
  /// In es, this message translates to:
  /// **'Clavícula vestigial'**
  String get partVestigialClavicle;

  /// No description provided for @partLightSkull.
  ///
  /// In es, this message translates to:
  /// **'Cráneo ligero'**
  String get partLightSkull;

  /// No description provided for @partIncisors.
  ///
  /// In es, this message translates to:
  /// **'Incisivos de crecimiento continuo'**
  String get partIncisors;

  /// No description provided for @partLongPelvis.
  ///
  /// In es, this message translates to:
  /// **'Pelvis larga'**
  String get partLongPelvis;

  /// No description provided for @partLargeTibia.
  ///
  /// In es, this message translates to:
  /// **'Tibia muy desarrollada'**
  String get partLargeTibia;

  /// No description provided for @partFibulaPartial.
  ///
  /// In es, this message translates to:
  /// **'Fíbula fusionada en parte a la tibia'**
  String get partFibulaPartial;

  /// No description provided for @partAnapsidSkull.
  ///
  /// In es, this message translates to:
  /// **'Cráneo anápsido (sin fenestras)'**
  String get partAnapsidSkull;

  /// No description provided for @partCarapace.
  ///
  /// In es, this message translates to:
  /// **'Espaldar'**
  String get partCarapace;

  /// No description provided for @partPlastron.
  ///
  /// In es, this message translates to:
  /// **'Plastrón'**
  String get partPlastron;

  /// No description provided for @partFusedRibs.
  ///
  /// In es, this message translates to:
  /// **'Costillas fusionadas al espaldar'**
  String get partFusedRibs;

  /// No description provided for @partFusedTrunkVertebrae.
  ///
  /// In es, this message translates to:
  /// **'Vértebras del tronco fusionadas al caparazón'**
  String get partFusedTrunkVertebrae;

  /// No description provided for @partScapulaInside.
  ///
  /// In es, this message translates to:
  /// **'Escápula (dentro del caparazón)'**
  String get partScapulaInside;

  /// No description provided for @partCoracoid.
  ///
  /// In es, this message translates to:
  /// **'Coracoides'**
  String get partCoracoid;

  /// No description provided for @partManusDigits.
  ///
  /// In es, this message translates to:
  /// **'Dedos de la mano'**
  String get partManusDigits;

  /// No description provided for @partPelvisInside.
  ///
  /// In es, this message translates to:
  /// **'Pelvis (dentro del caparazón)'**
  String get partPelvisInside;

  /// No description provided for @partPesDigits.
  ///
  /// In es, this message translates to:
  /// **'Dedos del pie'**
  String get partPesDigits;

  /// No description provided for @partOsteoderms.
  ///
  /// In es, this message translates to:
  /// **'Osteodermos'**
  String get partOsteoderms;

  /// No description provided for @partGastralia.
  ///
  /// In es, this message translates to:
  /// **'Gastralia'**
  String get partGastralia;

  /// No description provided for @partTrunkVertebrae.
  ///
  /// In es, this message translates to:
  /// **'Vértebras del tronco'**
  String get partTrunkVertebrae;

  /// No description provided for @partCaudalVertebrae.
  ///
  /// In es, this message translates to:
  /// **'Vértebras caudales'**
  String get partCaudalVertebrae;

  /// No description provided for @partOral.
  ///
  /// In es, this message translates to:
  /// **'Cavidad oral'**
  String get partOral;

  /// No description provided for @partEsophagus.
  ///
  /// In es, this message translates to:
  /// **'Esófago'**
  String get partEsophagus;

  /// No description provided for @partSmallStomach.
  ///
  /// In es, this message translates to:
  /// **'Estómago pequeño'**
  String get partSmallStomach;

  /// No description provided for @partSmallIntestine.
  ///
  /// In es, this message translates to:
  /// **'Intestino delgado'**
  String get partSmallIntestine;

  /// No description provided for @partLargeCecum.
  ///
  /// In es, this message translates to:
  /// **'Ciego grande'**
  String get partLargeCecum;

  /// No description provided for @partLargeColon.
  ///
  /// In es, this message translates to:
  /// **'Colon mayor'**
  String get partLargeColon;

  /// No description provided for @partSmallColon.
  ///
  /// In es, this message translates to:
  /// **'Colon menor'**
  String get partSmallColon;

  /// No description provided for @partRectum.
  ///
  /// In es, this message translates to:
  /// **'Recto'**
  String get partRectum;

  /// No description provided for @partSimpleStomach.
  ///
  /// In es, this message translates to:
  /// **'Estómago simple'**
  String get partSimpleStomach;

  /// No description provided for @partSmallCecum.
  ///
  /// In es, this message translates to:
  /// **'Ciego pequeño'**
  String get partSmallCecum;

  /// No description provided for @partColon.
  ///
  /// In es, this message translates to:
  /// **'Colon'**
  String get partColon;

  /// No description provided for @partStomach.
  ///
  /// In es, this message translates to:
  /// **'Estómago'**
  String get partStomach;

  /// No description provided for @partHugeCecum.
  ///
  /// In es, this message translates to:
  /// **'Ciego enorme'**
  String get partHugeCecum;

  /// No description provided for @partProximalColon.
  ///
  /// In es, this message translates to:
  /// **'Colon proximal'**
  String get partProximalColon;

  /// No description provided for @partIntestine.
  ///
  /// In es, this message translates to:
  /// **'Intestino'**
  String get partIntestine;

  /// No description provided for @partCloaca.
  ///
  /// In es, this message translates to:
  /// **'Cloaca'**
  String get partCloaca;

  /// No description provided for @partNares.
  ///
  /// In es, this message translates to:
  /// **'Narinas'**
  String get partNares;

  /// No description provided for @partLarynx.
  ///
  /// In es, this message translates to:
  /// **'Laringe'**
  String get partLarynx;

  /// No description provided for @partTrachea.
  ///
  /// In es, this message translates to:
  /// **'Tráquea'**
  String get partTrachea;

  /// No description provided for @partBronchi.
  ///
  /// In es, this message translates to:
  /// **'Bronquios'**
  String get partBronchi;

  /// No description provided for @partLungs.
  ///
  /// In es, this message translates to:
  /// **'Pulmones'**
  String get partLungs;

  /// No description provided for @partDiaphragm.
  ///
  /// In es, this message translates to:
  /// **'Diafragma'**
  String get partDiaphragm;

  /// No description provided for @partDorsalLungs.
  ///
  /// In es, this message translates to:
  /// **'Pulmones dorsales (bajo el espaldar)'**
  String get partDorsalLungs;

  /// No description provided for @partNoDiaphragm.
  ///
  /// In es, this message translates to:
  /// **'Sin diafragma de mamífero'**
  String get partNoDiaphragm;

  /// No description provided for @partDiaphragmaticMuscle.
  ///
  /// In es, this message translates to:
  /// **'Músculo diafragmático (pistón hepático)'**
  String get partDiaphragmaticMuscle;

  /// No description provided for @partRightAtrium.
  ///
  /// In es, this message translates to:
  /// **'Aurícula derecha'**
  String get partRightAtrium;

  /// No description provided for @partLeftAtrium.
  ///
  /// In es, this message translates to:
  /// **'Aurícula izquierda'**
  String get partLeftAtrium;

  /// No description provided for @partRightVentricle.
  ///
  /// In es, this message translates to:
  /// **'Ventrículo derecho'**
  String get partRightVentricle;

  /// No description provided for @partLeftVentricle.
  ///
  /// In es, this message translates to:
  /// **'Ventrículo izquierdo'**
  String get partLeftVentricle;

  /// No description provided for @partAorta.
  ///
  /// In es, this message translates to:
  /// **'Aorta'**
  String get partAorta;

  /// No description provided for @partVenaCava.
  ///
  /// In es, this message translates to:
  /// **'Venas cavas'**
  String get partVenaCava;

  /// No description provided for @partPulmonaryArtery.
  ///
  /// In es, this message translates to:
  /// **'Arteria pulmonar'**
  String get partPulmonaryArtery;

  /// No description provided for @partVentricle.
  ///
  /// In es, this message translates to:
  /// **'Ventrículo (tabique incompleto)'**
  String get partVentricle;

  /// No description provided for @partAorticArches.
  ///
  /// In es, this message translates to:
  /// **'Cayados aórticos'**
  String get partAorticArches;

  /// No description provided for @partRightAorta.
  ///
  /// In es, this message translates to:
  /// **'Aorta derecha'**
  String get partRightAorta;

  /// No description provided for @partLeftAorta.
  ///
  /// In es, this message translates to:
  /// **'Aorta izquierda'**
  String get partLeftAorta;

  /// No description provided for @partPanizza.
  ///
  /// In es, this message translates to:
  /// **'Foramen de Panizza'**
  String get partPanizza;

  /// No description provided for @partKidney.
  ///
  /// In es, this message translates to:
  /// **'Riñón'**
  String get partKidney;

  /// No description provided for @partUreter.
  ///
  /// In es, this message translates to:
  /// **'Uréter'**
  String get partUreter;

  /// No description provided for @partBladder.
  ///
  /// In es, this message translates to:
  /// **'Vejiga'**
  String get partBladder;

  /// No description provided for @partUrethra.
  ///
  /// In es, this message translates to:
  /// **'Uretra'**
  String get partUrethra;

  /// No description provided for @partRightKidneyHeart.
  ///
  /// In es, this message translates to:
  /// **'Riñón derecho (forma de corazón)'**
  String get partRightKidneyHeart;

  /// No description provided for @partLeftKidney.
  ///
  /// In es, this message translates to:
  /// **'Riñón izquierdo'**
  String get partLeftKidney;

  /// No description provided for @partNoBladder.
  ///
  /// In es, this message translates to:
  /// **'No hay vejiga urinaria'**
  String get partNoBladder;

  /// No description provided for @partOlfactoryBulb.
  ///
  /// In es, this message translates to:
  /// **'Bulbo olfatorio'**
  String get partOlfactoryBulb;

  /// No description provided for @partCerebrum.
  ///
  /// In es, this message translates to:
  /// **'Hemisferios cerebrales'**
  String get partCerebrum;

  /// No description provided for @partCerebellum.
  ///
  /// In es, this message translates to:
  /// **'Cerebelo'**
  String get partCerebellum;

  /// No description provided for @partBrainstem.
  ///
  /// In es, this message translates to:
  /// **'Tronco encefálico'**
  String get partBrainstem;

  /// No description provided for @partSpinalCord.
  ///
  /// In es, this message translates to:
  /// **'Médula espinal'**
  String get partSpinalCord;

  /// No description provided for @partSpinalCordTail.
  ///
  /// In es, this message translates to:
  /// **'Médula espinal (sigue por la cola)'**
  String get partSpinalCordTail;

  /// No description provided for @partNeckMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos del cuello'**
  String get partNeckMuscles;

  /// No description provided for @partEpaxial.
  ///
  /// In es, this message translates to:
  /// **'Músculos epaxiales'**
  String get partEpaxial;

  /// No description provided for @partThoracicLimbMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos del miembro torácico'**
  String get partThoracicLimbMuscles;

  /// No description provided for @partAbdominalWall.
  ///
  /// In es, this message translates to:
  /// **'Pared abdominal'**
  String get partAbdominalWall;

  /// No description provided for @partPelvicLimbMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos del miembro pelviano'**
  String get partPelvicLimbMuscles;

  /// No description provided for @partStayApparatus.
  ///
  /// In es, this message translates to:
  /// **'Aparato de sostén del menudillo'**
  String get partStayApparatus;

  /// No description provided for @partTailMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos de la cola'**
  String get partTailMuscles;

  /// No description provided for @partPelvicExtensors.
  ///
  /// In es, this message translates to:
  /// **'Extensores del miembro pelviano'**
  String get partPelvicExtensors;

  /// No description provided for @partNeckRetractors.
  ///
  /// In es, this message translates to:
  /// **'Retractores del cuello'**
  String get partNeckRetractors;

  /// No description provided for @partAxialUnderShell.
  ///
  /// In es, this message translates to:
  /// **'Músculos axiales bajo el espaldar'**
  String get partAxialUnderShell;

  /// No description provided for @partLimbMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos de los miembros'**
  String get partLimbMuscles;

  /// No description provided for @partJawAdductors.
  ///
  /// In es, this message translates to:
  /// **'Aductores de la mandíbula'**
  String get partJawAdductors;

  /// No description provided for @partTestis.
  ///
  /// In es, this message translates to:
  /// **'Testículo'**
  String get partTestis;

  /// No description provided for @partEpididymis.
  ///
  /// In es, this message translates to:
  /// **'Epidídimo'**
  String get partEpididymis;

  /// No description provided for @partDeferens.
  ///
  /// In es, this message translates to:
  /// **'Conducto deferente'**
  String get partDeferens;

  /// No description provided for @partPenis.
  ///
  /// In es, this message translates to:
  /// **'Pene'**
  String get partPenis;

  /// No description provided for @partOvary.
  ///
  /// In es, this message translates to:
  /// **'Ovario'**
  String get partOvary;

  /// No description provided for @partUterineHorn.
  ///
  /// In es, this message translates to:
  /// **'Cuerno uterino'**
  String get partUterineHorn;

  /// No description provided for @partUterineBody.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo del útero'**
  String get partUterineBody;

  /// No description provided for @partVagina.
  ///
  /// In es, this message translates to:
  /// **'Vagina'**
  String get partVagina;

  /// No description provided for @partDuplexCervix.
  ///
  /// In es, this message translates to:
  /// **'Dos cuellos uterinos'**
  String get partDuplexCervix;

  /// No description provided for @partPhallus.
  ///
  /// In es, this message translates to:
  /// **'Falo'**
  String get partPhallus;

  /// No description provided for @partOviduct.
  ///
  /// In es, this message translates to:
  /// **'Oviducto'**
  String get partOviduct;

  /// No description provided for @studyAnimalParrot.
  ///
  /// In es, this message translates to:
  /// **'Loro'**
  String get studyAnimalParrot;

  /// No description provided for @studyAnimalDuck.
  ///
  /// In es, this message translates to:
  /// **'Pato'**
  String get studyAnimalDuck;

  /// No description provided for @studyAnimalTiger.
  ///
  /// In es, this message translates to:
  /// **'Tigre'**
  String get studyAnimalTiger;

  /// No description provided for @studyBlurbParrot.
  ///
  /// In es, this message translates to:
  /// **'Pico curvo, quilla y pata cigodáctila'**
  String get studyBlurbParrot;

  /// No description provided for @studyBlurbDuck.
  ///
  /// In es, this message translates to:
  /// **'Pico filtrador y patas palmeadas'**
  String get studyBlurbDuck;

  /// No description provided for @studyBlurbTiger.
  ///
  /// In es, this message translates to:
  /// **'Caninos grandes y miembro de salto'**
  String get studyBlurbTiger;

  /// No description provided for @studyHabitatsTitle.
  ///
  /// In es, this message translates to:
  /// **'Hábitats'**
  String get studyHabitatsTitle;

  /// No description provided for @studyHabitatsBlurb.
  ///
  /// In es, this message translates to:
  /// **'Dónde vive cada animal del atlas'**
  String get studyHabitatsBlurb;

  /// No description provided for @studyHabitatsIntro.
  ///
  /// In es, this message translates to:
  /// **'Cada grupo abre la ficha del animal, con cuerpo, esqueleto y órganos.'**
  String get studyHabitatsIntro;

  /// No description provided for @studyHabitatTurtleNote.
  ///
  /// In es, this message translates to:
  /// **'La tortuga de este atlas es terrestre. No va al humedal: su pata no es palmeada.'**
  String get studyHabitatTurtleNote;

  /// No description provided for @studyHabitatDomestic.
  ///
  /// In es, this message translates to:
  /// **'Doméstico'**
  String get studyHabitatDomestic;

  /// No description provided for @studyHabitatWetland.
  ///
  /// In es, this message translates to:
  /// **'Humedal'**
  String get studyHabitatWetland;

  /// No description provided for @studyHabitatLandWater.
  ///
  /// In es, this message translates to:
  /// **'Tierra y agua'**
  String get studyHabitatLandWater;

  /// No description provided for @studyHabitatJungle.
  ///
  /// In es, this message translates to:
  /// **'Selva'**
  String get studyHabitatJungle;

  /// No description provided for @studyHabitatSentence.
  ///
  /// In es, this message translates to:
  /// **'Hábitat: {habitat}. {anatomy}'**
  String studyHabitatSentence(String habitat, String anatomy);

  /// No description provided for @studyHabitatHorse.
  ///
  /// In es, this message translates to:
  /// **'Un solo dedo con casco sostiene el peso sobre suelo firme.'**
  String get studyHabitatHorse;

  /// No description provided for @studyHabitatDog.
  ///
  /// In es, this message translates to:
  /// **'Radio y ulna separados permiten girar la pata en el trabajo de casa.'**
  String get studyHabitatDog;

  /// No description provided for @studyHabitatCat.
  ///
  /// In es, this message translates to:
  /// **'La clavícula vestigial alarga el alcance del miembro en el salto corto.'**
  String get studyHabitatCat;

  /// No description provided for @studyHabitatRabbit.
  ///
  /// In es, this message translates to:
  /// **'La tibia larga impulsa el salto y los incisivos crecen con la dieta vegetal.'**
  String get studyHabitatRabbit;

  /// No description provided for @studyHabitatTurtle.
  ///
  /// In es, this message translates to:
  /// **'Es terrestre: el caparazón es el centro óseo y la pata no lleva membrana de pantano.'**
  String get studyHabitatTurtle;

  /// No description provided for @studyHabitatCaiman.
  ///
  /// In es, this message translates to:
  /// **'La cola larga y el hocico alto sirven para el agua quieta.'**
  String get studyHabitatCaiman;

  /// No description provided for @studyHabitatParrot.
  ///
  /// In es, this message translates to:
  /// **'El pico curvo abre alimento y la pata cigodáctila trepa.'**
  String get studyHabitatParrot;

  /// No description provided for @studyHabitatDuck.
  ///
  /// In es, this message translates to:
  /// **'La membrana interdigital nada y el pico ancho filtra el agua.'**
  String get studyHabitatDuck;

  /// No description provided for @studyHabitatTiger.
  ///
  /// In es, this message translates to:
  /// **'El miembro posterior potente y los caninos grandes sirven al salto y a la presa.'**
  String get studyHabitatTiger;

  /// No description provided for @studyPlateBody.
  ///
  /// In es, this message translates to:
  /// **'Cuerpo'**
  String get studyPlateBody;

  /// No description provided for @studyPlateSkeleton.
  ///
  /// In es, this message translates to:
  /// **'Esqueleto'**
  String get studyPlateSkeleton;

  /// No description provided for @studyPlateOrgans.
  ///
  /// In es, this message translates to:
  /// **'Órganos vitales'**
  String get studyPlateOrgans;

  /// No description provided for @studyPlateTeethFront.
  ///
  /// In es, this message translates to:
  /// **'Dientes, de frente'**
  String get studyPlateTeethFront;

  /// No description provided for @studyPlateTeethSide.
  ///
  /// In es, this message translates to:
  /// **'Dientes, de lado'**
  String get studyPlateTeethSide;

  /// No description provided for @studyPlateGynecoFront.
  ///
  /// In es, this message translates to:
  /// **'Ginecología, de frente'**
  String get studyPlateGynecoFront;

  /// No description provided for @studyPlateGynecoSide.
  ///
  /// In es, this message translates to:
  /// **'Ginecología, de lado'**
  String get studyPlateGynecoSide;

  /// No description provided for @studyOpenPlate.
  ///
  /// In es, this message translates to:
  /// **'Abrir lámina y guía'**
  String get studyOpenPlate;

  /// No description provided for @studyPlateHint.
  ///
  /// In es, this message translates to:
  /// **'Pellizca la lámina para ampliarla.'**
  String get studyPlateHint;

  /// No description provided for @studyPlateGuide.
  ///
  /// In es, this message translates to:
  /// **'Guía'**
  String get studyPlateGuide;

  /// No description provided for @studyWrittenSystems.
  ///
  /// In es, this message translates to:
  /// **'Sistemas en texto'**
  String get studyWrittenSystems;

  /// No description provided for @noteParrotSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Ave con pico curvo y sin dientes. No se numera la columna: fúrcula, quilla, sinsacro y pigóstilo. El ala lleva húmero, radio, ulna y carpometacarpo. La pata es cigodáctila.'**
  String get noteParrotSkeletal;

  /// No description provided for @noteParrotMuscular.
  ///
  /// In es, this message translates to:
  /// **'El pectoral se ancla en la quilla. Los flexores cierran la pata cigodáctila.'**
  String get noteParrotMuscular;

  /// No description provided for @noteParrotDigestive.
  ///
  /// In es, this message translates to:
  /// **'Buche, proventrículo, molleja e intestino hasta la cloaca. El pico no tiene dientes.'**
  String get noteParrotDigestive;

  /// No description provided for @noteParrotRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones con sacos aéreos y siringe. No hay diafragma de mamífero.'**
  String get noteParrotRespiratory;

  /// No description provided for @noteParrotCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras y cayado aórtico derecho.'**
  String get noteParrotCirculatory;

  /// No description provided for @noteParrotUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones y uréteres a la cloaca. No hay vejiga urinaria.'**
  String get noteParrotUrinary;

  /// No description provided for @noteParrotNervous.
  ///
  /// In es, this message translates to:
  /// **'Hemisferios, lóbulo óptico y cerebelo. Sin núcleos.'**
  String get noteParrotNervous;

  /// No description provided for @noteParrotReproductive.
  ///
  /// In es, this message translates to:
  /// **'El ovario funcional es el izquierdo. No hay falo; ambos sexos usan la cloaca.'**
  String get noteParrotReproductive;

  /// No description provided for @noteDuckSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Pico ancho filtrador y, en el cuerpo, membrana interdigital. El esqueleto muestra tibiotarso largo, fúrcula, quilla, sinsacro y pigóstilo. Sin conteo de mamífero.'**
  String get noteDuckSkeletal;

  /// No description provided for @noteDuckMuscular.
  ///
  /// In es, this message translates to:
  /// **'Pectoral de vuelo y músculos que mueven la pata palmeada.'**
  String get noteDuckMuscular;

  /// No description provided for @noteDuckDigestive.
  ///
  /// In es, this message translates to:
  /// **'El pico filtra. El tubo es de ave: buche, proventrículo, molleja y cloaca.'**
  String get noteDuckDigestive;

  /// No description provided for @noteDuckRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Sacos aéreos y pulmones de ave, sin diafragma de mamífero. Las narinas abren en el pico ancho.'**
  String get noteDuckRespiratory;

  /// No description provided for @noteDuckCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras y cayado aórtico derecho.'**
  String get noteDuckCirculatory;

  /// No description provided for @noteDuckUrinary.
  ///
  /// In es, this message translates to:
  /// **'Los uréteres vierten en la cloaca. No hay vejiga urinaria.'**
  String get noteDuckUrinary;

  /// No description provided for @noteDuckNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de ave con lóbulo óptico. El bulbo olfatorio es pequeño.'**
  String get noteDuckNervous;

  /// No description provided for @noteDuckReproductive.
  ///
  /// In es, this message translates to:
  /// **'El macho tiene falo. La hembra tiene ovario izquierdo y oviducto hacia la cloaca.'**
  String get noteDuckReproductive;

  /// No description provided for @noteTigerSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cráneo robusto y caninos largos, no el cráneo del gato de casa. C7 T13 L7. Clavícula vestigial. Húmero y fémur gruesos. Garras retráctiles y cola larga.'**
  String get noteTigerSkeletal;

  /// No description provided for @noteTigerMuscular.
  ///
  /// In es, this message translates to:
  /// **'Aductores para el mordisco con caninos y extensores del miembro pelviano para el salto.'**
  String get noteTigerMuscular;

  /// No description provided for @noteTigerDigestive.
  ///
  /// In es, this message translates to:
  /// **'Estómago simple y ciego pequeño de un carnívoro grande. Los caninos parten la presa.'**
  String get noteTigerDigestive;

  /// No description provided for @noteTigerRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Vía aérea de mamífero hasta pulmones grandes y diafragma. No hay sacos aéreos.'**
  String get noteTigerRespiratory;

  /// No description provided for @noteTigerCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras, aorta, venas cavas y arteria pulmonar, al tamaño de un felino que salta.'**
  String get noteTigerCirculatory;

  /// No description provided for @noteTigerUrinary.
  ///
  /// In es, this message translates to:
  /// **'Dos riñones, uréteres, vejiga y uretra, en un felino de gran tamaño.'**
  String get noteTigerUrinary;

  /// No description provided for @noteTigerNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de felino. La médula recorre la cola que equilibra el salto. Sin núcleos.'**
  String get noteTigerNervous;

  /// No description provided for @noteTigerReproductive.
  ///
  /// In es, this message translates to:
  /// **'Testículo, epidídimo, deferente y pene. La hembra tiene cuernos uterinos. La ovulación no depende del coito, a diferencia del gato doméstico.'**
  String get noteTigerReproductive;

  /// No description provided for @partHookedBeak.
  ///
  /// In es, this message translates to:
  /// **'Pico curvo'**
  String get partHookedBeak;

  /// No description provided for @partNoTeeth.
  ///
  /// In es, this message translates to:
  /// **'No hay dientes'**
  String get partNoTeeth;

  /// No description provided for @partPneumaticBones.
  ///
  /// In es, this message translates to:
  /// **'Huesos neumáticos'**
  String get partPneumaticBones;

  /// No description provided for @partFurcula.
  ///
  /// In es, this message translates to:
  /// **'Fúrcula'**
  String get partFurcula;

  /// No description provided for @partKeel.
  ///
  /// In es, this message translates to:
  /// **'Quilla'**
  String get partKeel;

  /// No description provided for @partSynsacrum.
  ///
  /// In es, this message translates to:
  /// **'Sinsacro'**
  String get partSynsacrum;

  /// No description provided for @partPygostyle.
  ///
  /// In es, this message translates to:
  /// **'Pigóstilo'**
  String get partPygostyle;

  /// No description provided for @partCarpometacarpus.
  ///
  /// In es, this message translates to:
  /// **'Carpometacarpo'**
  String get partCarpometacarpus;

  /// No description provided for @partTibiotarsus.
  ///
  /// In es, this message translates to:
  /// **'Tibiotarso'**
  String get partTibiotarsus;

  /// No description provided for @partTarsometatarsus.
  ///
  /// In es, this message translates to:
  /// **'Tarsometatarso'**
  String get partTarsometatarsus;

  /// No description provided for @partZygodactyl.
  ///
  /// In es, this message translates to:
  /// **'Pata cigodáctila'**
  String get partZygodactyl;

  /// No description provided for @partBroadBeak.
  ///
  /// In es, this message translates to:
  /// **'Pico ancho'**
  String get partBroadBeak;

  /// No description provided for @partFilterLamellae.
  ///
  /// In es, this message translates to:
  /// **'Lamelas del pico'**
  String get partFilterLamellae;

  /// No description provided for @partWebMembrane.
  ///
  /// In es, this message translates to:
  /// **'Membrana interdigital'**
  String get partWebMembrane;

  /// No description provided for @partRobustSkull.
  ///
  /// In es, this message translates to:
  /// **'Cráneo robusto'**
  String get partRobustSkull;

  /// No description provided for @partLargeCanines.
  ///
  /// In es, this message translates to:
  /// **'Caninos grandes'**
  String get partLargeCanines;

  /// No description provided for @partLargeHumerus.
  ///
  /// In es, this message translates to:
  /// **'Húmero robusto'**
  String get partLargeHumerus;

  /// No description provided for @partLargeFemur.
  ///
  /// In es, this message translates to:
  /// **'Fémur robusto'**
  String get partLargeFemur;

  /// No description provided for @partRetractileClaws.
  ///
  /// In es, this message translates to:
  /// **'Garras retráctiles'**
  String get partRetractileClaws;

  /// No description provided for @partHindRetractileClaws.
  ///
  /// In es, this message translates to:
  /// **'Garras retráctiles posteriores'**
  String get partHindRetractileClaws;

  /// No description provided for @partCrop.
  ///
  /// In es, this message translates to:
  /// **'Buche'**
  String get partCrop;

  /// No description provided for @partProventriculus.
  ///
  /// In es, this message translates to:
  /// **'Proventrículo'**
  String get partProventriculus;

  /// No description provided for @partGizzard.
  ///
  /// In es, this message translates to:
  /// **'Molleja'**
  String get partGizzard;

  /// No description provided for @partSyrinx.
  ///
  /// In es, this message translates to:
  /// **'Siringe'**
  String get partSyrinx;

  /// No description provided for @partAirSacs.
  ///
  /// In es, this message translates to:
  /// **'Sacos aéreos'**
  String get partAirSacs;

  /// No description provided for @partNoMammalDiaphragm.
  ///
  /// In es, this message translates to:
  /// **'No hay diafragma de mamífero'**
  String get partNoMammalDiaphragm;

  /// No description provided for @partRightAorticArch.
  ///
  /// In es, this message translates to:
  /// **'Cayado aórtico derecho'**
  String get partRightAorticArch;

  /// No description provided for @partOpticLobe.
  ///
  /// In es, this message translates to:
  /// **'Lóbulo óptico'**
  String get partOpticLobe;

  /// No description provided for @partPectoralis.
  ///
  /// In es, this message translates to:
  /// **'Músculo pectoral'**
  String get partPectoralis;

  /// No description provided for @partWingMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos del ala'**
  String get partWingMuscles;

  /// No description provided for @partGripFlexors.
  ///
  /// In es, this message translates to:
  /// **'Flexores de la pata de agarre'**
  String get partGripFlexors;

  /// No description provided for @partPaddleMuscles.
  ///
  /// In es, this message translates to:
  /// **'Músculos de la pata palmeada'**
  String get partPaddleMuscles;

  /// No description provided for @partLeapExtensors.
  ///
  /// In es, this message translates to:
  /// **'Extensores del salto'**
  String get partLeapExtensors;

  /// No description provided for @partLeftOvary.
  ///
  /// In es, this message translates to:
  /// **'Ovario izquierdo'**
  String get partLeftOvary;

  /// No description provided for @studyAnimalCow.
  ///
  /// In es, this message translates to:
  /// **'Vaca'**
  String get studyAnimalCow;

  /// No description provided for @studyAnimalBull.
  ///
  /// In es, this message translates to:
  /// **'Toro'**
  String get studyAnimalBull;

  /// No description provided for @studyAnimalSheep.
  ///
  /// In es, this message translates to:
  /// **'Oveja'**
  String get studyAnimalSheep;

  /// No description provided for @studyAnimalMonkey.
  ///
  /// In es, this message translates to:
  /// **'Mono'**
  String get studyAnimalMonkey;

  /// No description provided for @studyAnimalPig.
  ///
  /// In es, this message translates to:
  /// **'Cerdo'**
  String get studyAnimalPig;

  /// No description provided for @studyAnimalGoat.
  ///
  /// In es, this message translates to:
  /// **'Chiva'**
  String get studyAnimalGoat;

  /// No description provided for @studyBlurbCow.
  ///
  /// In es, this message translates to:
  /// **'Ubre y cuatro compartimentos'**
  String get studyBlurbCow;

  /// No description provided for @studyBlurbBull.
  ///
  /// In es, this message translates to:
  /// **'Rumiante de granja sin ubre'**
  String get studyBlurbBull;

  /// No description provided for @studyBlurbSheep.
  ///
  /// In es, this message translates to:
  /// **'Lana y estómago de rumiante'**
  String get studyBlurbSheep;

  /// No description provided for @studyBlurbMonkey.
  ///
  /// In es, this message translates to:
  /// **'Cola, clavícula y cinco dedos'**
  String get studyBlurbMonkey;

  /// No description provided for @studyBlurbPig.
  ///
  /// In es, this message translates to:
  /// **'Hocico y estómago simple'**
  String get studyBlurbPig;

  /// No description provided for @studyBlurbGoat.
  ///
  /// In es, this message translates to:
  /// **'Cabra con ubre y rumen'**
  String get studyBlurbGoat;

  /// No description provided for @studyHabitatCow.
  ///
  /// In es, this message translates to:
  /// **'Ubre y estómago de cuatro compartimentos en un rumiante de granja.'**
  String get studyHabitatCow;

  /// No description provided for @studyHabitatBull.
  ///
  /// In es, this message translates to:
  /// **'Rumia como la vaca y no tiene ubre. Vive en la granja.'**
  String get studyHabitatBull;

  /// No description provided for @studyHabitatSheep.
  ///
  /// In es, this message translates to:
  /// **'La lana cubre un rumiante de dos dedos en el corral.'**
  String get studyHabitatSheep;

  /// No description provided for @studyHabitatMonkey.
  ///
  /// In es, this message translates to:
  /// **'Cola, clavícula real y cinco dedos en la selva. No es un humano.'**
  String get studyHabitatMonkey;

  /// No description provided for @studyHabitatPig.
  ///
  /// In es, this message translates to:
  /// **'Hocico para hozar y estómago simple, en la granja.'**
  String get studyHabitatPig;

  /// No description provided for @studyHabitatGoat.
  ///
  /// In es, this message translates to:
  /// **'Cabra de granja: pelo, ubre y estómago de rumiante.'**
  String get studyHabitatGoat;

  /// No description provided for @noteCowSkeletal.
  ///
  /// In es, this message translates to:
  /// **'C7 T13 L6 S5. No hay clavícula. Metacarpo y metatarso sirven a dos dedos.'**
  String get noteCowSkeletal;

  /// No description provided for @noteCowMuscular.
  ///
  /// In es, this message translates to:
  /// **'Cuello, dorso, pared abdominal, miembros y cola de una vaca que pasta.'**
  String get noteCowMuscular;

  /// No description provided for @noteCowDigestive.
  ///
  /// In es, this message translates to:
  /// **'El estómago se parte en rumen, retículo, omaso y abomaso.'**
  String get noteCowDigestive;

  /// No description provided for @noteCowRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Narinas, laringe, tráquea, bronquios, pulmones y diafragma.'**
  String get noteCowRespiratory;

  /// No description provided for @noteCowCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras, aorta, venas cavas y arteria pulmonar.'**
  String get noteCowCirculatory;

  /// No description provided for @noteCowUrinary.
  ///
  /// In es, this message translates to:
  /// **'Dos riñones, uréteres, vejiga y uretra.'**
  String get noteCowUrinary;

  /// No description provided for @noteCowNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de bovino y médula espinal. Sin núcleos.'**
  String get noteCowNervous;

  /// No description provided for @noteCowReproductive.
  ///
  /// In es, this message translates to:
  /// **'La hembra tiene ubre, cuernos uterinos y vagina. El macho tiene testículo, epidídimo, deferente y pene.'**
  String get noteCowReproductive;

  /// No description provided for @noteBullSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Misma fórmula que la vaca: C7 T13 L6 S5. Sin clavícula. Dos dedos. La ubre no forma parte del esqueleto.'**
  String get noteBullSkeletal;

  /// No description provided for @noteBullMuscular.
  ///
  /// In es, this message translates to:
  /// **'Misma musculatura de bovino que la vaca, con cuello más pesado.'**
  String get noteBullMuscular;

  /// No description provided for @noteBullDigestive.
  ///
  /// In es, this message translates to:
  /// **'Rumen, retículo, omaso y abomaso. El toro rumia igual que la vaca.'**
  String get noteBullDigestive;

  /// No description provided for @noteBullRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Vía aérea de mamífero hasta pulmones y diafragma.'**
  String get noteBullRespiratory;

  /// No description provided for @noteBullCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Corazón de cuatro cámaras, aorta y arteria pulmonar.'**
  String get noteBullCirculatory;

  /// No description provided for @noteBullUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra de bovino.'**
  String get noteBullUrinary;

  /// No description provided for @noteBullNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo y médula del toro. Sin núcleos.'**
  String get noteBullNervous;

  /// No description provided for @noteBullReproductive.
  ///
  /// In es, this message translates to:
  /// **'Testículo, epidídimo, deferente y pene. Este atlas no pone ubre en el toro.'**
  String get noteBullReproductive;

  /// No description provided for @noteSheepSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Oveja con lana en el cuerpo. Sin clavícula. Metacarpo y metatarso de dos dedos.'**
  String get noteSheepSkeletal;

  /// No description provided for @noteSheepMuscular.
  ///
  /// In es, this message translates to:
  /// **'Músculos de cuello, dorso, abdomen, miembros y cola bajo la lana.'**
  String get noteSheepMuscular;

  /// No description provided for @noteSheepDigestive.
  ///
  /// In es, this message translates to:
  /// **'Rumiante: rumen, retículo, omaso y abomaso.'**
  String get noteSheepDigestive;

  /// No description provided for @noteSheepRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones de mamífero separados del abdomen por el diafragma.'**
  String get noteSheepRespiratory;

  /// No description provided for @noteSheepCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras, aorta, venas cavas y arteria pulmonar.'**
  String get noteSheepCirculatory;

  /// No description provided for @noteSheepUrinary.
  ///
  /// In es, this message translates to:
  /// **'Dos riñones, uréteres, vejiga y uretra.'**
  String get noteSheepUrinary;

  /// No description provided for @noteSheepNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de oveja y médula espinal. Sin núcleos.'**
  String get noteSheepNervous;

  /// No description provided for @noteSheepReproductive.
  ///
  /// In es, this message translates to:
  /// **'La hembra tiene ubre, cuernos uterinos y vagina. El macho tiene testículo y pene.'**
  String get noteSheepReproductive;

  /// No description provided for @noteMonkeySkeletal.
  ///
  /// In es, this message translates to:
  /// **'Primate con cola. Clavícula real, no vestigial. Cinco dedos en mano y pie. No es un humano.'**
  String get noteMonkeySkeletal;

  /// No description provided for @noteMonkeyMuscular.
  ///
  /// In es, this message translates to:
  /// **'Cuello, dorso, miembros con clavícula y una cola larga.'**
  String get noteMonkeyMuscular;

  /// No description provided for @noteMonkeyDigestive.
  ///
  /// In es, this message translates to:
  /// **'Estómago simple de una cámara. El mono no rumia.'**
  String get noteMonkeyDigestive;

  /// No description provided for @noteMonkeyRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones y diafragma de mamífero.'**
  String get noteMonkeyRespiratory;

  /// No description provided for @noteMonkeyCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Corazón de cuatro cámaras, aorta y arteria pulmonar.'**
  String get noteMonkeyCirculatory;

  /// No description provided for @noteMonkeyUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteMonkeyUrinary;

  /// No description provided for @noteMonkeyNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de primate y médula que recorre la cola. Sin núcleos.'**
  String get noteMonkeyNervous;

  /// No description provided for @noteMonkeyReproductive.
  ///
  /// In es, this message translates to:
  /// **'Testículo, epidídimo, deferente y pene. La hembra tiene cuernos uterinos, no la ubre de la vaca.'**
  String get noteMonkeyReproductive;

  /// No description provided for @notePigSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Hocico al frente. Sin clavícula. Cuatro patas con radio y ulna separados.'**
  String get notePigSkeletal;

  /// No description provided for @notePigMuscular.
  ///
  /// In es, this message translates to:
  /// **'Cuello, dorso, abdomen, cuatro patas y cola corta.'**
  String get notePigMuscular;

  /// No description provided for @notePigDigestive.
  ///
  /// In es, this message translates to:
  /// **'Estómago simple de una cámara. No hay rumen, retículo, omaso ni abomaso.'**
  String get notePigDigestive;

  /// No description provided for @notePigRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones y diafragma de mamífero. El aire entra por el hocico.'**
  String get notePigRespiratory;

  /// No description provided for @notePigCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras, aorta, venas cavas y arteria pulmonar.'**
  String get notePigCirculatory;

  /// No description provided for @notePigUrinary.
  ///
  /// In es, this message translates to:
  /// **'Dos riñones, uréteres, vejiga y uretra.'**
  String get notePigUrinary;

  /// No description provided for @notePigNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de cerdo y médula espinal. Sin núcleos.'**
  String get notePigNervous;

  /// No description provided for @notePigReproductive.
  ///
  /// In es, this message translates to:
  /// **'Testículo, epidídimo, deferente y pene. La hembra tiene cuernos uterinos, no ubre de rumiante.'**
  String get notePigReproductive;

  /// No description provided for @noteGoatSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cabra, no oveja: pelo en vez de lana. Sin clavícula. Dos dedos en metacarpo y metatarso.'**
  String get noteGoatSkeletal;

  /// No description provided for @noteGoatMuscular.
  ///
  /// In es, this message translates to:
  /// **'Miembros y tronco de cabra de granja, con cola.'**
  String get noteGoatMuscular;

  /// No description provided for @noteGoatDigestive.
  ///
  /// In es, this message translates to:
  /// **'Estómago de rumiante en rumen, retículo, omaso y abomaso.'**
  String get noteGoatDigestive;

  /// No description provided for @noteGoatRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Diafragma de mamífero entre pulmones y abdomen.'**
  String get noteGoatRespiratory;

  /// No description provided for @noteGoatCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Corazón de cuatro cámaras y aorta.'**
  String get noteGoatCirculatory;

  /// No description provided for @noteGoatUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteGoatUrinary;

  /// No description provided for @noteGoatNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de cabra y médula. Sin núcleos.'**
  String get noteGoatNervous;

  /// No description provided for @noteGoatReproductive.
  ///
  /// In es, this message translates to:
  /// **'La hembra tiene ubre de cabra. El macho tiene testículo, epidídimo, deferente y pene.'**
  String get noteGoatReproductive;

  /// No description provided for @partTwoDigitMetacarpus.
  ///
  /// In es, this message translates to:
  /// **'Metacarpo (dos dedos)'**
  String get partTwoDigitMetacarpus;

  /// No description provided for @partTwoDigitMetatarsus.
  ///
  /// In es, this message translates to:
  /// **'Metatarso (dos dedos)'**
  String get partTwoDigitMetatarsus;

  /// No description provided for @partRumen.
  ///
  /// In es, this message translates to:
  /// **'Rumen'**
  String get partRumen;

  /// No description provided for @partReticulum.
  ///
  /// In es, this message translates to:
  /// **'Retículo'**
  String get partReticulum;

  /// No description provided for @partOmasum.
  ///
  /// In es, this message translates to:
  /// **'Omaso'**
  String get partOmasum;

  /// No description provided for @partAbomasum.
  ///
  /// In es, this message translates to:
  /// **'Abomaso'**
  String get partAbomasum;

  /// No description provided for @partUdder.
  ///
  /// In es, this message translates to:
  /// **'Ubre'**
  String get partUdder;

  /// No description provided for @partSnout.
  ///
  /// In es, this message translates to:
  /// **'Hocico'**
  String get partSnout;

  /// No description provided for @partClavicle.
  ///
  /// In es, this message translates to:
  /// **'Clavícula'**
  String get partClavicle;

  /// No description provided for @partFiveDigits.
  ///
  /// In es, this message translates to:
  /// **'Cinco dedos'**
  String get partFiveDigits;

  /// No description provided for @partHindFiveDigits.
  ///
  /// In es, this message translates to:
  /// **'Cinco dedos posteriores'**
  String get partHindFiveDigits;

  /// No description provided for @partCompartment1.
  ///
  /// In es, this message translates to:
  /// **'Compartimento 1'**
  String get partCompartment1;

  /// No description provided for @partCompartment2.
  ///
  /// In es, this message translates to:
  /// **'Compartimento 2'**
  String get partCompartment2;

  /// No description provided for @partCompartment3.
  ///
  /// In es, this message translates to:
  /// **'Compartimento 3'**
  String get partCompartment3;

  /// No description provided for @studyAnimalHen.
  ///
  /// In es, this message translates to:
  /// **'Gallina'**
  String get studyAnimalHen;

  /// No description provided for @studyAnimalGuineaPig.
  ///
  /// In es, this message translates to:
  /// **'Cuy'**
  String get studyAnimalGuineaPig;

  /// No description provided for @studyAnimalLlama.
  ///
  /// In es, this message translates to:
  /// **'Llama'**
  String get studyAnimalLlama;

  /// No description provided for @studyAnimalIguana.
  ///
  /// In es, this message translates to:
  /// **'Iguana'**
  String get studyAnimalIguana;

  /// No description provided for @studyAnimalHamster.
  ///
  /// In es, this message translates to:
  /// **'Hámster'**
  String get studyAnimalHamster;

  /// No description provided for @studyBlurbHen.
  ///
  /// In es, this message translates to:
  /// **'Buche, molleja y patas con dedos'**
  String get studyBlurbHen;

  /// No description provided for @studyBlurbGuineaPig.
  ///
  /// In es, this message translates to:
  /// **'Ciego enorme y sin cola larga'**
  String get studyBlurbGuineaPig;

  /// No description provided for @studyBlurbLlama.
  ///
  /// In es, this message translates to:
  /// **'Tres compartimentos, no cuatro'**
  String get studyBlurbLlama;

  /// No description provided for @studyBlurbIguana.
  ///
  /// In es, this message translates to:
  /// **'Cola larga y sin caparazón'**
  String get studyBlurbIguana;

  /// No description provided for @studyBlurbHamster.
  ///
  /// In es, this message translates to:
  /// **'Abazones y estómago simple'**
  String get studyBlurbHamster;

  /// No description provided for @studyHabitatHen.
  ///
  /// In es, this message translates to:
  /// **'Ave de granja con buche y dos patas sin membrana.'**
  String get studyHabitatHen;

  /// No description provided for @studyHabitatGuineaPig.
  ///
  /// In es, this message translates to:
  /// **'Roedor de casa o granja, con un ciego enorme.'**
  String get studyHabitatGuineaPig;

  /// No description provided for @studyHabitatLlama.
  ///
  /// In es, this message translates to:
  /// **'Camélido de cuello largo. El estómago tiene tres compartimentos.'**
  String get studyHabitatLlama;

  /// No description provided for @studyHabitatIguana.
  ///
  /// In es, this message translates to:
  /// **'Reptil de selva, con cresta y cola larga. No tiene caparazón.'**
  String get studyHabitatIguana;

  /// No description provided for @studyHabitatHamster.
  ///
  /// In es, this message translates to:
  /// **'Roedor pequeño de casa, con abazones en las mejillas.'**
  String get studyHabitatHamster;

  /// No description provided for @noteHenSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Fúrcula, quilla, sinsacro y pigóstilo. El pico es corto, no ganchudo ni de pato. Dos patas con dedos, sin membrana.'**
  String get noteHenSkeletal;

  /// No description provided for @noteHenMuscular.
  ///
  /// In es, this message translates to:
  /// **'Pectoral de vuelo, músculos del ala y del cuello.'**
  String get noteHenMuscular;

  /// No description provided for @noteHenDigestive.
  ///
  /// In es, this message translates to:
  /// **'Buche, proventrículo, molleja y cloaca. La gallina sí tiene buche.'**
  String get noteHenDigestive;

  /// No description provided for @noteHenRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Sacos aéreos y pulmones de ave. No hay diafragma de mamífero.'**
  String get noteHenRespiratory;

  /// No description provided for @noteHenCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras y cayado aórtico derecho.'**
  String get noteHenCirculatory;

  /// No description provided for @noteHenUrinary.
  ///
  /// In es, this message translates to:
  /// **'Los uréteres vierten en la cloaca. No hay vejiga urinaria.'**
  String get noteHenUrinary;

  /// No description provided for @noteHenNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de ave con lóbulo óptico. Sin núcleos.'**
  String get noteHenNervous;

  /// No description provided for @noteHenReproductive.
  ///
  /// In es, this message translates to:
  /// **'El macho tiene falo. La hembra tiene ovario izquierdo y oviducto hacia la cloaca.'**
  String get noteHenReproductive;

  /// No description provided for @noteGuineaPigSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Incisivos de roedor y clavícula. Cráneo corto. No hay cola larga.'**
  String get noteGuineaPigSkeletal;

  /// No description provided for @noteGuineaPigMuscular.
  ///
  /// In es, this message translates to:
  /// **'Cuello, dorso, abdomen y cuatro patas cortas.'**
  String get noteGuineaPigMuscular;

  /// No description provided for @noteGuineaPigDigestive.
  ///
  /// In es, this message translates to:
  /// **'Estómago simple y un ciego enorme, donde fermenta la fibra.'**
  String get noteGuineaPigDigestive;

  /// No description provided for @noteGuineaPigRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones y diafragma de mamífero.'**
  String get noteGuineaPigRespiratory;

  /// No description provided for @noteGuineaPigCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras, aorta y arteria pulmonar.'**
  String get noteGuineaPigCirculatory;

  /// No description provided for @noteGuineaPigUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteGuineaPigUrinary;

  /// No description provided for @noteGuineaPigNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de roedor y médula. Sin núcleos.'**
  String get noteGuineaPigNervous;

  /// No description provided for @noteGuineaPigReproductive.
  ///
  /// In es, this message translates to:
  /// **'Testículo y pene. La hembra tiene cuernos uterinos y dos cuellos.'**
  String get noteGuineaPigReproductive;

  /// No description provided for @noteLlamaSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cuello largo, sin clavícula. C7 T12 L7 S5. Dos dedos con uña y almohadilla.'**
  String get noteLlamaSkeletal;

  /// No description provided for @noteLlamaMuscular.
  ///
  /// In es, this message translates to:
  /// **'Cuello largo, tronco y cuatro patas de un camélido.'**
  String get noteLlamaMuscular;

  /// No description provided for @noteLlamaDigestive.
  ///
  /// In es, this message translates to:
  /// **'Tres compartimentos. No hay rumen, retículo, omaso y abomaso por separado.'**
  String get noteLlamaDigestive;

  /// No description provided for @noteLlamaRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones y diafragma de mamífero.'**
  String get noteLlamaRespiratory;

  /// No description provided for @noteLlamaCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras, aorta y arteria pulmonar.'**
  String get noteLlamaCirculatory;

  /// No description provided for @noteLlamaUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteLlamaUrinary;

  /// No description provided for @noteLlamaNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo y médula de un camélido. Sin núcleos.'**
  String get noteLlamaNervous;

  /// No description provided for @noteLlamaReproductive.
  ///
  /// In es, this message translates to:
  /// **'La hembra tiene ubre. El macho tiene testículo, epidídimo, deferente y pene.'**
  String get noteLlamaReproductive;

  /// No description provided for @noteIguanaSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cráneo de reptil, costillas y cola larga. Cuatro patas. No hay caparazón.'**
  String get noteIguanaSkeletal;

  /// No description provided for @noteIguanaMuscular.
  ///
  /// In es, this message translates to:
  /// **'Músculos del dorso, de las cuatro patas y de la cola.'**
  String get noteIguanaMuscular;

  /// No description provided for @noteIguanaDigestive.
  ///
  /// In es, this message translates to:
  /// **'Colon grande de herbívoro y cloaca.'**
  String get noteIguanaDigestive;

  /// No description provided for @noteIguanaRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones en el tronco. No hay diafragma de mamífero.'**
  String get noteIguanaRespiratory;

  /// No description provided for @noteIguanaCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Corazón de tres cavidades, no las cuatro del caimán.'**
  String get noteIguanaCirculatory;

  /// No description provided for @noteIguanaUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y cloaca.'**
  String get noteIguanaUrinary;

  /// No description provided for @noteIguanaNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de reptil y médula que recorre la cola. Sin núcleos.'**
  String get noteIguanaNervous;

  /// No description provided for @noteIguanaReproductive.
  ///
  /// In es, this message translates to:
  /// **'El macho tiene falo. La hembra tiene ovario y oviducto hacia la cloaca.'**
  String get noteIguanaReproductive;

  /// No description provided for @noteHamsterSkeletal.
  ///
  /// In es, this message translates to:
  /// **'Cráneo pequeño, incisivos y clavícula. Cola muy corta. Los abazones no son hueso.'**
  String get noteHamsterSkeletal;

  /// No description provided for @noteHamsterMuscular.
  ///
  /// In es, this message translates to:
  /// **'Cuello, dorso, abdomen y cuatro patas pequeñas.'**
  String get noteHamsterMuscular;

  /// No description provided for @noteHamsterDigestive.
  ///
  /// In es, this message translates to:
  /// **'Abazones en las mejillas y un estómago simple, de una cámara.'**
  String get noteHamsterDigestive;

  /// No description provided for @noteHamsterRespiratory.
  ///
  /// In es, this message translates to:
  /// **'Pulmones y diafragma de mamífero.'**
  String get noteHamsterRespiratory;

  /// No description provided for @noteHamsterCirculatory.
  ///
  /// In es, this message translates to:
  /// **'Cuatro cámaras, aorta y arteria pulmonar.'**
  String get noteHamsterCirculatory;

  /// No description provided for @noteHamsterUrinary.
  ///
  /// In es, this message translates to:
  /// **'Riñones, uréteres, vejiga y uretra.'**
  String get noteHamsterUrinary;

  /// No description provided for @noteHamsterNervous.
  ///
  /// In es, this message translates to:
  /// **'Encéfalo de roedor pequeño y médula. Sin núcleos.'**
  String get noteHamsterNervous;

  /// No description provided for @noteHamsterReproductive.
  ///
  /// In es, this message translates to:
  /// **'Testículo y pene. La hembra tiene cuernos uterinos.'**
  String get noteHamsterReproductive;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
