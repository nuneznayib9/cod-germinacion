// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Clínica veterinaria';

  @override
  String get demoBanner =>
      'Datos de prueba en este dispositivo. No es la nube de la clínica.';

  @override
  String get loginTitle => 'Acceso del personal';

  @override
  String get loginLocalNotice =>
      'Elige tu usuario. La clave no se muestra en esta pantalla.';

  @override
  String get passwordLabel => 'Clave local';

  @override
  String get emailLabel => 'Correo';

  @override
  String get signIn => 'Entrar';

  @override
  String get roleClinicAdmin => 'Administración de la clínica';

  @override
  String get roleVeterinarian => 'Veterinario';

  @override
  String get roleReceptionist => 'Recepción';

  @override
  String get roleAssistant => 'Asistente';

  @override
  String homeGreeting(String name) {
    return 'Hola, $name';
  }

  @override
  String get activeClinic => 'Clínica activa';

  @override
  String get pets => 'Mascotas';

  @override
  String get settings => 'Ajustes';

  @override
  String get newPatient => 'Nuevo tutor y mascota';

  @override
  String get signOut => 'Salir';

  @override
  String get language => 'Idioma';

  @override
  String get spanish => 'Español';

  @override
  String get english => 'English';

  @override
  String get petStatusActive => 'Activa';

  @override
  String get petStatusDeceased => 'Fallecida';

  @override
  String get petStatusTransferred => 'Transferida';

  @override
  String get petStatusLost => 'Extraviada';

  @override
  String get speciesDog => 'Perro';

  @override
  String get speciesCat => 'Gato';

  @override
  String get allergyHeader => 'Alergias y crónicos';

  @override
  String get noAlerts => 'Sin alertas registradas';

  @override
  String allergyLine(String substance) {
    return 'Alergia: $substance';
  }

  @override
  String chronicLine(String label) {
    return 'Crónico: $label';
  }

  @override
  String get newConsultation => 'Nueva consulta';

  @override
  String get dentistry => 'Odontología';

  @override
  String get soapSubjective => 'Motivo';

  @override
  String get soapObjective => 'Notas objetivas';

  @override
  String get soapAssessment => 'Análisis';

  @override
  String get soapPlan => 'Plan';

  @override
  String get saveDraft => 'Guardar borrador';

  @override
  String get signAction => 'Firmar';

  @override
  String get addendum => 'Addendum';

  @override
  String get addAddendum => 'Añadir addendum firmado';

  @override
  String get signedLocked => 'Consulta firmada. El texto SOAP no se edita.';

  @override
  String get savedOnDevice => 'Guardado en este dispositivo.';

  @override
  String get noSuccess => 'No quedó confirmado.';

  @override
  String get prescription => 'Receta';

  @override
  String get drugName => 'Fármaco';

  @override
  String get mgPerKg => 'mg/kg';

  @override
  String get weightKg => 'Peso (kg)';

  @override
  String totalMg(String value) {
    return 'Total: $value mg';
  }

  @override
  String get confirmItem => 'El veterinario confirma';

  @override
  String get licenseNumber => 'Licencia del veterinario';

  @override
  String get issuePrescription => 'Emitir línea';

  @override
  String get notIssued => 'La línea no quedó emitida.';

  @override
  String get licenseRequired => 'Falta la licencia. La receta no se cierra.';

  @override
  String get finding => 'Hallazgo';

  @override
  String get procedure => 'Procedimiento';

  @override
  String get tartar => 'Sarro';

  @override
  String get gingivitis => 'Gingivitis';

  @override
  String get fracture => 'Fractura';

  @override
  String get missingTooth => 'Ausencia';

  @override
  String get mobility => 'Movilidad';

  @override
  String get cleaning => 'Limpieza';

  @override
  String get extraction => 'Extracción';

  @override
  String get saveFinding => 'Guardar hallazgo en la consulta';

  @override
  String get saveProcedure => 'Guardar procedimiento en la consulta';

  @override
  String toothLabel(int number) {
    return 'Pieza $number';
  }

  @override
  String get photosOptional =>
      'Fotos de 4 ángulos (opcionales). No bloquean la consulta.';

  @override
  String get skipReason => 'Motivo si se omite';

  @override
  String get angleFront => 'Frente';

  @override
  String get angleLeft => 'Izquierda';

  @override
  String get angleRight => 'Derecha';

  @override
  String get angleRear => 'Atrás';

  @override
  String get kindGeneral => 'Medicina general';

  @override
  String get kindDentistry => 'Odontología';

  @override
  String get statusDraft => 'Borrador';

  @override
  String get statusClosedSigned => 'Firmada';

  @override
  String get consultationTitle => 'Consulta';

  @override
  String get noConsultations => 'Todavía no hay consultas.';

  @override
  String get weightHistory => 'Pesos';

  @override
  String get addWeight => 'Añadir peso';

  @override
  String get consultations => 'Consultas';

  @override
  String get ownerName => 'Nombre del tutor';

  @override
  String get petName => 'Nombre de la mascota';

  @override
  String get save => 'Guardar';

  @override
  String get assessmentLocked => 'Este rol no escribe la evaluación.';

  @override
  String get vitals => 'Signos vitales';

  @override
  String get temperature => 'Temperatura (°C)';

  @override
  String get heartRate => 'Frecuencia cardíaca';

  @override
  String get respiratoryRate => 'Frecuencia respiratoria';

  @override
  String outOfRangeNotice(String field) {
    return '$field está fuera del rango de referencia. No es un diagnóstico.';
  }

  @override
  String get speciesLabel => 'Especie';

  @override
  String get chooseUser => 'Elige un usuario de prueba';

  @override
  String get patientSaved => 'Tutor y mascota guardados en este dispositivo.';

  @override
  String get emptyPets => 'No hay mascotas en la clínica activa.';

  @override
  String get openSign => 'Abrir firma';

  @override
  String get openPrescription => 'Abrir receta';

  @override
  String get signIntro =>
      'Al firmar, la consulta pasa a cerrada y deja de editarse.';

  @override
  String get signDone => 'Consulta firmada en este dispositivo.';

  @override
  String get addendumHint => 'Texto de la corrección';

  @override
  String get addendumSaved => 'Addendum guardado en este dispositivo.';

  @override
  String get selectTooth => 'Elige una pieza de esta especie.';

  @override
  String get noFindings => 'Esta consulta todavía no tiene hallazgos.';

  @override
  String get doseNeedsNumbers => 'La dosis necesita mg/kg y el peso en kg.';

  @override
  String get prescriptionIntro =>
      'Nada se emite solo. Hace falta confirmación y licencia.';

  @override
  String get roleCannotSign => 'Este rol no firma.';

  @override
  String get roleCannotPrescribe => 'Este rol no prescribe.';

  @override
  String get roleCannotAssess => 'Este rol no escribe la evaluación.';

  @override
  String get closedSignedError => 'La nota firmada no se edita.';

  @override
  String get addendumOnlyAfterClosed =>
      'El addendum solo existe después de firmar.';

  @override
  String get itemNotConfirmed =>
      'Sin confirmación del veterinario la línea no se emite.';

  @override
  String get toothNotInFormula =>
      'Esa pieza no existe en la fórmula de esta especie.';

  @override
  String get notDentistryConsultation =>
      'El odontograma va en una consulta de odontología.';

  @override
  String get badCredentials => 'Clave local incorrecta.';

  @override
  String get requiredField => 'Faltan datos.';

  @override
  String get notFound => 'No está en la clínica activa.';

  @override
  String get wrongClinic => 'Esa clínica no está en tus membresías.';

  @override
  String get markDeceased => 'Marcar fallecida';

  @override
  String get markTransferred => 'Marcar transferida';

  @override
  String get markLost => 'Marcar extraviada';

  @override
  String get markActive => 'Marcar activa';

  @override
  String get statusUpdated =>
      'Estado actualizado en este dispositivo. La mascota sigue en la ficha.';

  @override
  String get photoRef => 'Referencia (opcional)';

  @override
  String weightValue(String kg) {
    return '$kg kg';
  }

  @override
  String get findingsTitle => 'Hallazgos de esta consulta';

  @override
  String get proceduresTitle => 'Procedimientos de esta consulta';

  @override
  String formulaCount(int count) {
    return '$count piezas en la fórmula';
  }

  @override
  String get searchHint => 'Buscar mascota, tutor o teléfono';

  @override
  String get searchEmpty => 'Ninguna mascota coincide con la búsqueda.';

  @override
  String get draftsTitle => 'Consultas en borrador';

  @override
  String get noDrafts => 'No hay consultas en borrador.';

  @override
  String get ownerPhone => 'Teléfono del tutor';

  @override
  String get sexLabel => 'Sexo';

  @override
  String get sexMale => 'Macho';

  @override
  String get sexFemale => 'Hembra';

  @override
  String get sexUnknown => 'Sin registrar';

  @override
  String get allergyFlag => 'Alergia';

  @override
  String get tutorLabel => 'Tutor';

  @override
  String get backToFile => 'Volver a la ficha';

  @override
  String get patientsTitle => 'Pacientes';

  @override
  String get signConfirmTitle => '¿Firmar esta consulta?';

  @override
  String get signConfirmBody =>
      'La consulta quedará cerrada. Después solo se añade una addenda.';

  @override
  String get confirmAction => 'Confirmar';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get addendumReason => 'Motivo de la addenda';

  @override
  String get administrationRoute => 'Vía';

  @override
  String get frequency => 'Frecuencia';

  @override
  String weightUsed(String kg) {
    return 'Peso de la ficha: $kg kg';
  }

  @override
  String get moreVitals => 'Más signos';

  @override
  String get objectiveTitle => 'Objetivo';

  @override
  String get noReason => 'Sin motivo';

  @override
  String get petData => 'Datos';

  @override
  String get saveChart => 'Guardar en la consulta';

  @override
  String get toothNumber => 'Número de pieza';

  @override
  String get toothHelp =>
      'Si la pieza no existe en esta especie, no se guarda.';

  @override
  String get issuedSummary => 'Receta emitida';

  @override
  String get chooseSex => 'Elige el sexo.';

  @override
  String get quadrantUpperRight => 'Superior derecho';

  @override
  String get quadrantUpperLeft => 'Superior izquierdo';

  @override
  String get quadrantLowerLeft => 'Inferior izquierdo';

  @override
  String get quadrantLowerRight => 'Inferior derecho';

  @override
  String get statusLabel => 'Estado';

  @override
  String get agenda => 'Agenda';

  @override
  String get agendaToday => 'Citas de hoy';

  @override
  String get agendaEmpty => 'Hoy no hay citas.';

  @override
  String get appointments => 'Citas';

  @override
  String get noAppointments => 'Esta ficha todavía no tiene citas.';

  @override
  String get newAppointment => 'Nueva cita';

  @override
  String get rescheduleAppointment => 'Reprogramar';

  @override
  String get appointmentTitle => 'Cita';

  @override
  String get chooseDate => 'Elige la fecha.';

  @override
  String get chooseTime => 'Elige la hora.';

  @override
  String get durationMinutes => 'Duración (minutos)';

  @override
  String durationValue(int count) {
    return '$count min';
  }

  @override
  String get veterinarian => 'Veterinario';

  @override
  String get chooseVeterinarian => 'Elige un veterinario de esta clínica.';

  @override
  String get statusScheduled => 'Programada';

  @override
  String get statusConfirmed => 'Confirmada';

  @override
  String get statusInProgress => 'En consulta';

  @override
  String get statusCompleted => 'Completada';

  @override
  String get statusCancelled => 'Cancelada';

  @override
  String get statusNoShow => 'No asistió';

  @override
  String get confirmAppointment => 'Confirmar cita';

  @override
  String get markArrival => 'Marcar llegada';

  @override
  String get completeAppointment => 'Completar';

  @override
  String get cancelAppointment => 'Cancelar cita';

  @override
  String get markNoShow => 'No asistió';

  @override
  String get appointmentUpdated => 'Cita actualizada en este dispositivo.';

  @override
  String get roleCannotSchedule => 'Este rol no crea ni reprograma citas.';

  @override
  String get roleCannotCancel => 'Este rol no cancela citas.';

  @override
  String get appointmentClosed => 'Esa cita ya no cambia de estado.';

  @override
  String get invalidTransition => 'Ese cambio de estado no está permitido.';

  @override
  String get cannotReschedule => 'Esa cita ya no se reprograma.';

  @override
  String get vaccinations => 'Vacunas';

  @override
  String get dewormings => 'Desparasitaciones';

  @override
  String get noVaccinations => 'Todavía no hay vacunas.';

  @override
  String get noDewormings => 'Todavía no hay desparasitaciones.';

  @override
  String get newVaccination => 'Nueva vacuna';

  @override
  String get newDeworming => 'Nueva desparasitación';

  @override
  String get productName => 'Producto';

  @override
  String get manufacturer => 'Laboratorio';

  @override
  String get batchNumber => 'Lote';

  @override
  String get chooseAppliedDate => 'Elegir fecha de aplicación';

  @override
  String get chooseNextDue => 'Elegir próxima fecha';

  @override
  String get clearNextDue => 'Quitar próxima fecha';

  @override
  String get nextDueHint =>
      'La próxima fecha la eliges tú. La app no la calcula.';

  @override
  String get nextDueShort => 'Próxima:';

  @override
  String get careBoardTitle => 'Control de cuidado';

  @override
  String get careBoardIntro =>
      'Solo aparecen las fechas que escribió el veterinario. El sistema no calcula la próxima dosis.';

  @override
  String get careOverdue => 'Vencido';

  @override
  String get careSoon => 'Próximos 30 días';

  @override
  String get careOverdueEmpty => 'No hay controles vencidos.';

  @override
  String get careSoonEmpty => 'No hay controles en los próximos 30 días.';

  @override
  String get ownerCareSheet => 'Ficha para el tutor';

  @override
  String get ownerCareIntro =>
      'Esta ficha la muestra el personal. El tutor no tiene cuenta.';

  @override
  String get careNoDue => 'Sin próxima fecha escrita';

  @override
  String get careWeight => 'Peso';

  @override
  String get openCareBoard => 'Control de cuidado';

  @override
  String get showOwnerSheet => 'Mostrar ficha al tutor';

  @override
  String get roleLabel => 'Rol';

  @override
  String get homeDesk => 'Mesa de trabajo';

  @override
  String get homePages => 'Otras páginas';

  @override
  String get themeGallery => 'Galería del tema';

  @override
  String get themeGalleryBody =>
      'Así se ven el texto, los botones, los campos y los estados de la clínica.';

  @override
  String get themeFieldError => 'Falta el correo.';

  @override
  String get themeLoadError => 'No se pudo cargar. Inténtalo de nuevo.';

  @override
  String get themeGalleryOpen => 'Ver galería del tema';

  @override
  String get pagePetsBlurb => 'Fichas, tutores y alertas de cada paciente.';

  @override
  String get pageCareBlurb =>
      'Vacunas y desparasitaciones con la fecha que escribió el veterinario.';

  @override
  String get pageAgendaBlurb =>
      'Citas del día y el seguimiento de cada visita.';

  @override
  String get pageStudyBlurb => 'Láminas de anatomía, dientes y reproducción.';

  @override
  String get pageInventoryBlurb =>
      'Existencias, mínimos y movimientos de la clínica.';

  @override
  String get pageClinicBlurb => 'Datos de la clínica y del personal.';

  @override
  String get pageNewPatientBlurb => 'Alta de un tutor y de su animal.';

  @override
  String get petActions => 'Acciones de la ficha';

  @override
  String careCount(int count) {
    return '$count';
  }

  @override
  String get notes => 'Notas';

  @override
  String get activeIngredient => 'Principio activo';

  @override
  String get weightAtApplication => 'Peso al aplicar (kg)';

  @override
  String get dose => 'Dosis';

  @override
  String get roleCannotRecord =>
      'Este rol no registra vacunas ni desparasitación.';

  @override
  String get productRequired => 'Falta el producto. No se guardó.';

  @override
  String get appliedAtRequired => 'Falta la fecha de aplicación. No se guardó.';

  @override
  String get inventory => 'Inventario';

  @override
  String get inventoryEmpty => 'Todavía no hay productos en el inventario.';

  @override
  String get newInventoryItem => 'Nuevo producto';

  @override
  String get inventoryItem => 'Producto';

  @override
  String get unitLabel => 'Unidad';

  @override
  String get minStock => 'Stock mínimo';

  @override
  String get unitCost => 'Precio de compra';

  @override
  String stockLine(int count, String unit) {
    return 'Stock: $count $unit';
  }

  @override
  String stockValue(int value) {
    return 'Valor: $value';
  }

  @override
  String unitCostLine(int value) {
    return 'Precio de compra: $value';
  }

  @override
  String get lowStock => 'Stock en el mínimo o por debajo.';

  @override
  String get movements => 'Movimientos';

  @override
  String get noMovements => 'Todavía no hay movimientos.';

  @override
  String get recordMovement => 'Registrar movimiento';

  @override
  String get registerClinicalUse => 'Registrar uso';

  @override
  String get confirmUse => 'Confirmar uso';

  @override
  String get movementKind => 'Tipo';

  @override
  String get kindPurchaseIn => 'Entrada';

  @override
  String get kindClinicalUse => 'Uso clínico';

  @override
  String get kindAdjustment => 'Ajuste';

  @override
  String get kindLoss => 'Pérdida';

  @override
  String get kindExpired => 'Vencido';

  @override
  String get quantityLabel => 'Cantidad';

  @override
  String get adjustmentDelta => 'Ajuste (entero distinto de cero)';

  @override
  String get movementReason => 'Motivo';

  @override
  String get chooseConsultation => 'Elige la consulta';

  @override
  String get noConsultationsForUse => 'No hay consultas para ligar el uso.';

  @override
  String get chooseProduct => 'Elige un producto';

  @override
  String recordedBy(String name) {
    return 'Quién: $name';
  }

  @override
  String movementConsultation(String name) {
    return 'Consulta: $name';
  }

  @override
  String get noInventoryAccess => 'No tienes acceso al inventario.';

  @override
  String get roleCannotMoveStock => 'Este rol no registra ese movimiento.';

  @override
  String get roleCannotCreateItem => 'Este rol no da de alta productos.';

  @override
  String get nameRequired => 'Sin nombre no se guarda el producto.';

  @override
  String get unitRequired => 'Falta la unidad. No se guardó.';

  @override
  String get consultationRequired =>
      'Elige la consulta. El uso clínico no se registró.';

  @override
  String get adjustmentZero => 'Un ajuste en cero no se registra.';

  @override
  String get stockWouldBeNegative =>
      'El stock no puede quedar negativo. No se registró el movimiento.';

  @override
  String get reasonRequired => 'Falta el motivo. No se registró el movimiento.';

  @override
  String get quantityRequired => 'La cantidad tiene que ser mayor que cero.';

  @override
  String get movementImmutable =>
      'No se borra un movimiento. Registra un ajuste.';

  @override
  String get minStockInvalid => 'El stock mínimo no es válido.';

  @override
  String get unitCostInvalid => 'El precio de compra no es válido.';

  @override
  String get clinicEntry => 'Clínica';

  @override
  String get clinicData => 'Datos de la clínica';

  @override
  String get clinicName => 'Nombre de la clínica';

  @override
  String get clinicPhone => 'Teléfono';

  @override
  String get clinicAddress => 'Dirección';

  @override
  String get clinicSaved =>
      'Datos de la clínica guardados en este dispositivo.';

  @override
  String get clinicNameRequired =>
      'El nombre de la clínica no puede quedar vacío.';

  @override
  String get staffTitle => 'Personal';

  @override
  String get staffEmpty => 'Todavía no hay personal.';

  @override
  String get newStaff => 'Alta de personal';

  @override
  String get fullName => 'Nombre completo';

  @override
  String get loginName => 'Usuario';

  @override
  String get staffPassword => 'Clave';

  @override
  String get staffRole => 'Rol';

  @override
  String get staffActive => 'Activo';

  @override
  String get staffInactive => 'Inactivo';

  @override
  String get deactivateStaff => 'Desactivar';

  @override
  String get deactivateTitle => '¿Desactivar a esta persona?';

  @override
  String get deactivateBody =>
      'No se borra. Una persona inactiva no puede entrar.';

  @override
  String get staffSaved => 'Persona guardada en este dispositivo.';

  @override
  String get staffDeactivated => 'Persona desactivada en este dispositivo.';

  @override
  String get staffRequired => 'Sin nombre, usuario o clave no se guarda.';

  @override
  String get cannotDeactivateSelf => 'No puedes desactivarte.';

  @override
  String get lastClinicAdmin => 'Tiene que quedar un administrador activo.';

  @override
  String get loginTaken => 'Ese usuario ya existe.';

  @override
  String get inactiveUser => 'Este usuario está inactivo.';

  @override
  String get roleCannotManageClinic => 'Este rol no administra la clínica.';

  @override
  String get notPersisted =>
      'No se escribió en el dispositivo. No quedó guardado.';

  @override
  String get alreadyInactive => 'Esa persona ya está inactiva.';

  @override
  String get sharePdf => 'Compartir o guardar PDF';

  @override
  String get pdfNeedsConfirmation =>
      'La línea no está confirmada por el veterinario o no tiene licencia. No se generó el PDF.';

  @override
  String get pdfNotLegal =>
      'Documento de este dispositivo. No es una factura ni tiene validez legal.';

  @override
  String get pdfShareFailed => 'No se pudo compartir el PDF.';

  @override
  String get pdfDate => 'Fecha';

  @override
  String get petLabel => 'Mascota';

  @override
  String get cloudBanner => 'Conectado a la clínica en la nube';

  @override
  String get savedInCloud => 'Guardado en la clínica.';

  @override
  String get notSavedCloud => 'No se guardó en la clínica.';

  @override
  String get loginCloudHint => 'Estas cuentas son de la clínica en la nube.';

  @override
  String doseLine(String value) {
    return 'Dosis: $value mg';
  }

  @override
  String get studyTitle => 'Estudio';

  @override
  String get studyIntro =>
      'Esquemas para el personal. No forman parte de la ficha del paciente.';

  @override
  String get studyBackIndex => 'Índice de animales';

  @override
  String studyBackAnimal(String animal) {
    return 'Volver a $animal';
  }

  @override
  String studyHeading(String animal, String system) {
    return '$animal · $system';
  }

  @override
  String get studyStructures => 'En esta lámina';

  @override
  String get studyMissing => 'Ese material no está en Estudio.';

  @override
  String get studyMale => 'Macho';

  @override
  String get studyFemale => 'Hembra';

  @override
  String get studyRegionHead => 'Cabeza';

  @override
  String get studyRegionAxial => 'Columna y tronco';

  @override
  String get studyRegionFore => 'Miembro torácico';

  @override
  String get studyRegionHind => 'Miembro pelviano';

  @override
  String get studyRegionShell => 'Caparazón';

  @override
  String get studyRegionTail => 'Cola';

  @override
  String get studyRegionViscera => 'Estructuras';

  @override
  String get studyRegionMale => 'Macho';

  @override
  String get studyRegionFemale => 'Hembra';

  @override
  String axialFormula(int c, int t, int l) {
    return 'Conteo: C$c T$t L$l';
  }

  @override
  String axialFormulaSacral(int c, int t, int l, int s) {
    return 'Conteo: C$c T$t L$l S$s';
  }

  @override
  String get axialUncounted =>
      'Sin conteo vertebral: solo se nombran las regiones.';

  @override
  String get studyBoneCaption =>
      'Las cervicales y las lumbares se dibujan una a una cuando el conteo es fijo. Las costillas muestran la región, no una línea por hueso. Las caudales no se numeran.';

  @override
  String get studyShellCaption =>
      'El tronco va dentro del caparazón. Esta lámina no numera vértebras.';

  @override
  String get studyCaimanCaption =>
      'Cráneo, tronco, cola y osteodermos. Esta lámina no numera vértebras.';

  @override
  String get studyAnimalHorse => 'Caballo';

  @override
  String get studyAnimalDog => 'Perro';

  @override
  String get studyAnimalTurtle => 'Tortuga';

  @override
  String get studyAnimalCat => 'Gato';

  @override
  String get studyAnimalRabbit => 'Conejo';

  @override
  String get studyAnimalCaiman => 'Caimán';

  @override
  String get studyBlurbHorse => 'Cráneo largo y un dedo con casco';

  @override
  String get studyBlurbDog => 'Carnívoro, radio y ulna separados';

  @override
  String get studyBlurbTurtle => 'Caparazón fusionado al tronco';

  @override
  String get studyBlurbCat => 'Clavícula vestigial y cola larga';

  @override
  String get studyBlurbRabbit => 'Tibia grande e incisivos continuos';

  @override
  String get studyBlurbCaiman => 'Osteodermos, gastralia y cola larga';

  @override
  String get studySystemSkeletal => 'Sistema óseo';

  @override
  String get studySystemMuscular => 'Sistema muscular';

  @override
  String get studySystemDigestive => 'Sistema digestivo';

  @override
  String get studySystemRespiratory => 'Sistema respiratorio';

  @override
  String get studySystemCirculatory => 'Sistema circulatorio';

  @override
  String get studySystemUrinary => 'Sistema urinario';

  @override
  String get studySystemNervous => 'Sistema nervioso';

  @override
  String get studySystemReproductive => 'Sistema reproductor';

  @override
  String get noteHorseSkeletal =>
      'Cráneo alargado, sin clavícula, radio y ulna fusionados en parte. El dedo anterior lleva hueso cañón, menudillo, cuartilla, corona y tejuelo. Atrás: pelvis, fémur, tibia, corvejón y menudillo posterior. La fíbula es reducida.';

  @override
  String get noteHorseMuscular =>
      'Grupos regionales. En el menudillo se marca el aparato de sostén, hecho de tendones y ligamentos, no de un solo músculo.';

  @override
  String get noteHorseDigestive =>
      'Estómago pequeño y ciego grande, con colon mayor voluminoso. No es el tubo corto del carnívoro.';

  @override
  String get noteHorseRespiratory =>
      'Vía aérea hasta pulmones amplios y diafragma.';

  @override
  String get noteHorseCirculatory =>
      'Corazón de cuatro cámaras: aurículas, ventrículos, aorta, venas cavas y arteria pulmonar.';

  @override
  String get noteHorseUrinary =>
      'Dos riñones, uréteres, vejiga y uretra. El riñón derecho tiene forma de corazón.';

  @override
  String get noteHorseNervous =>
      'Encéfalo (bulbo olfatorio, hemisferios, cerebelo y tronco) y médula. No se marcan núcleos.';

  @override
  String get noteHorseReproductive =>
      'Macho y hembra en el mismo esquema: gónadas y vías. La hembra tiene cuernos uterinos.';

  @override
  String get noteDogSkeletal =>
      'Cráneo y mandíbula de carnívoro, radio y ulna separados, coxal y fíbula propia. Aquí no se dibuja clavícula.';

  @override
  String get noteDogMuscular => 'Cuello, dorso, miembros, abdomen y cola.';

  @override
  String get noteDogDigestive =>
      'Carnívoro de estómago simple y ciego pequeño.';

  @override
  String get noteDogRespiratory =>
      'Narinas, laringe, tráquea, bronquios, pulmones y diafragma.';

  @override
  String get noteDogCirculatory => 'Cuatro cámaras y grandes vasos.';

  @override
  String get noteDogUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteDogNervous =>
      'Encéfalo y médula, sin núcleos. La médula recorre el canal hasta una cola corta.';

  @override
  String get noteDogReproductive =>
      'Macho y hembra de mamífero. Útero con cuernos.';

  @override
  String get noteCatSkeletal =>
      'Base de carnívoro, con clavícula vestigial (a diferencia del perro), columna más flexible y cola larga.';

  @override
  String get noteCatMuscular =>
      'Los mismos grupos del carnívoro. La cola larga lleva su musculatura.';

  @override
  String get noteCatDigestive =>
      'Estómago simple y ciego pequeño, como carnívoro.';

  @override
  String get noteCatRespiratory => 'Vía aérea, pulmones y diafragma.';

  @override
  String get noteCatCirculatory => 'Cuatro cámaras y grandes vasos.';

  @override
  String get noteCatUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteCatNervous =>
      'Encéfalo y médula, sin núcleos. La médula acompaña la cola larga.';

  @override
  String get noteCatReproductive =>
      'Macho y hembra de mamífero, con cuernos uterinos.';

  @override
  String get noteRabbitSkeletal =>
      'Cráneo ligero. En la cabeza, los incisivos crecen de continuo. Pelvis larga, tibia muy desarrollada y fíbula fusionada en parte a la tibia.';

  @override
  String get noteRabbitMuscular =>
      'Destacan los extensores del miembro pelviano, los del salto.';

  @override
  String get noteRabbitDigestive =>
      'El ciego es enorme y ocupa gran parte del abdomen.';

  @override
  String get noteRabbitRespiratory =>
      'Vía aérea, pulmones y diafragma de mamífero.';

  @override
  String get noteRabbitCirculatory => 'Cuatro cámaras y grandes vasos.';

  @override
  String get noteRabbitUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteRabbitNervous => 'Encéfalo y médula, sin núcleos.';

  @override
  String get noteRabbitReproductive =>
      'La hembra tiene útero dúplex, con dos cuellos. El macho muestra testículo, epidídimo, deferente y pene.';

  @override
  String get noteTurtleSkeletal =>
      'El caparazón (espaldar y plastrón) es el centro óseo y está fusionado a las costillas y a las vértebras del tronco. El cráneo no tiene fenestras temporales. Las extremidades terminan en dedos.';

  @override
  String get noteTurtleMuscular =>
      'Retractores del cuello y músculos de los miembros. Bajo el espaldar hay musculatura axial, no una pared abdominal de mamífero.';

  @override
  String get noteTurtleDigestive =>
      'Esófago, estómago e intestino terminan en la cloaca.';

  @override
  String get noteTurtleRespiratory =>
      'Los pulmones quedan dorsales, bajo el espaldar. El caparazón limita el tórax y no hay diafragma de mamífero.';

  @override
  String get noteTurtleCirculatory =>
      'Dos aurículas y un ventrículo con tabique incompleto, más los cayados aórticos. No es un corazón de cuatro cámaras.';

  @override
  String get noteTurtleUrinary =>
      'Riñones, uréteres y vejiga abren hacia la cloaca.';

  @override
  String get noteTurtleNervous => 'Encéfalo y médula, sin núcleos.';

  @override
  String get noteTurtleReproductive =>
      'Macho y hembra desembocan en la cloaca. Se marca el falo.';

  @override
  String get noteCaimanSkeletal =>
      'Cráneo alargado, osteodermos en el dorso, costillas, gastralia y cola con vértebras largas. Las extremidades son cortas y llevan sus huesos.';

  @override
  String get noteCaimanMuscular =>
      'Aductores de la mandíbula, epaxiales, miembros cortos y musculatura de la cola.';

  @override
  String get noteCaimanDigestive =>
      'Esófago, estómago e intestino hasta la cloaca.';

  @override
  String get noteCaimanRespiratory =>
      'Narinas en el hocico, tráquea, pulmones y músculo diafragmático.';

  @override
  String get noteCaimanCirculatory =>
      'Corazón de cuatro cámaras, aorta derecha, aorta izquierda y foramen de Panizza.';

  @override
  String get noteCaimanUrinary =>
      'Riñones y uréteres hacia la cloaca. No hay vejiga urinaria.';

  @override
  String get noteCaimanNervous =>
      'Encéfalo y médula. La médula sigue por la cola. Sin núcleos.';

  @override
  String get noteCaimanReproductive =>
      'El macho tiene un falo, no hemipenes. La hembra tiene ovario y oviducto. Los dos usan la cloaca.';

  @override
  String get partCervical => 'Vértebras cervicales';

  @override
  String partCervicalN(int count) {
    return 'Vértebras cervicales ($count)';
  }

  @override
  String get partThoracic => 'Vértebras torácicas';

  @override
  String partThoracicN(int count) {
    return 'Vértebras torácicas ($count)';
  }

  @override
  String get partLumbar => 'Vértebras lumbares';

  @override
  String partLumbarN(int count) {
    return 'Vértebras lumbares ($count)';
  }

  @override
  String get partSacral => 'Sacro';

  @override
  String partSacralN(int count) {
    return 'Sacro ($count)';
  }

  @override
  String get partElongatedSkull => 'Cráneo alargado';

  @override
  String get partMandible => 'Mandíbula';

  @override
  String get partCaudalVar => 'Vértebras caudales (número variable)';

  @override
  String get partRibs => 'Costillas';

  @override
  String get partSternum => 'Esternón';

  @override
  String get partNoClavicle => 'No hay clavícula';

  @override
  String get partScapula => 'Escápula';

  @override
  String get partHumerus => 'Húmero';

  @override
  String get partRadiusUlnaFused => 'Radio y ulna fusionados en parte';

  @override
  String get partCarpus => 'Carpo';

  @override
  String get partCannonMc3 => 'Tercer metacarpiano (hueso cañón)';

  @override
  String get partFetlock => 'Menudillo (sesamoideos)';

  @override
  String get partPastern => 'Cuartilla (falange proximal)';

  @override
  String get partCoronet => 'Corona (falange media)';

  @override
  String get partCoffin => 'Tejuelo (falange distal)';

  @override
  String get partPelvis => 'Pelvis';

  @override
  String get partFemur => 'Fémur';

  @override
  String get partTibia => 'Tibia';

  @override
  String get partFibulaReduced => 'Fíbula reducida';

  @override
  String get partHock => 'Corvejón';

  @override
  String get partCannonMt3 => 'Tercer metatarsiano (cañón posterior)';

  @override
  String get partHindFetlock => 'Menudillo posterior';

  @override
  String get partHindDigit => 'Cuartilla y tejuelo posteriores';

  @override
  String get partSkull => 'Cráneo';

  @override
  String get partRadius => 'Radio';

  @override
  String get partUlna => 'Ulna';

  @override
  String get partMetacarpus => 'Metacarpo';

  @override
  String get partPhalanges => 'Falanges';

  @override
  String get partCoxal => 'Coxal';

  @override
  String get partFibula => 'Fíbula';

  @override
  String get partTarsus => 'Tarso';

  @override
  String get partMetatarsus => 'Metatarso';

  @override
  String get partHindPhalanges => 'Falanges posteriores';

  @override
  String get partCaudalLong => 'Cola larga (vértebras caudales)';

  @override
  String get partVestigialClavicle => 'Clavícula vestigial';

  @override
  String get partLightSkull => 'Cráneo ligero';

  @override
  String get partIncisors => 'Incisivos de crecimiento continuo';

  @override
  String get partLongPelvis => 'Pelvis larga';

  @override
  String get partLargeTibia => 'Tibia muy desarrollada';

  @override
  String get partFibulaPartial => 'Fíbula fusionada en parte a la tibia';

  @override
  String get partAnapsidSkull => 'Cráneo anápsido (sin fenestras)';

  @override
  String get partCarapace => 'Espaldar';

  @override
  String get partPlastron => 'Plastrón';

  @override
  String get partFusedRibs => 'Costillas fusionadas al espaldar';

  @override
  String get partFusedTrunkVertebrae =>
      'Vértebras del tronco fusionadas al caparazón';

  @override
  String get partScapulaInside => 'Escápula (dentro del caparazón)';

  @override
  String get partCoracoid => 'Coracoides';

  @override
  String get partManusDigits => 'Dedos de la mano';

  @override
  String get partPelvisInside => 'Pelvis (dentro del caparazón)';

  @override
  String get partPesDigits => 'Dedos del pie';

  @override
  String get partOsteoderms => 'Osteodermos';

  @override
  String get partGastralia => 'Gastralia';

  @override
  String get partTrunkVertebrae => 'Vértebras del tronco';

  @override
  String get partCaudalVertebrae => 'Vértebras caudales';

  @override
  String get partOral => 'Cavidad oral';

  @override
  String get partEsophagus => 'Esófago';

  @override
  String get partSmallStomach => 'Estómago pequeño';

  @override
  String get partSmallIntestine => 'Intestino delgado';

  @override
  String get partLargeCecum => 'Ciego grande';

  @override
  String get partLargeColon => 'Colon mayor';

  @override
  String get partSmallColon => 'Colon menor';

  @override
  String get partRectum => 'Recto';

  @override
  String get partSimpleStomach => 'Estómago simple';

  @override
  String get partSmallCecum => 'Ciego pequeño';

  @override
  String get partColon => 'Colon';

  @override
  String get partStomach => 'Estómago';

  @override
  String get partHugeCecum => 'Ciego enorme';

  @override
  String get partProximalColon => 'Colon proximal';

  @override
  String get partIntestine => 'Intestino';

  @override
  String get partCloaca => 'Cloaca';

  @override
  String get partNares => 'Narinas';

  @override
  String get partLarynx => 'Laringe';

  @override
  String get partTrachea => 'Tráquea';

  @override
  String get partBronchi => 'Bronquios';

  @override
  String get partLungs => 'Pulmones';

  @override
  String get partDiaphragm => 'Diafragma';

  @override
  String get partDorsalLungs => 'Pulmones dorsales (bajo el espaldar)';

  @override
  String get partNoDiaphragm => 'Sin diafragma de mamífero';

  @override
  String get partDiaphragmaticMuscle =>
      'Músculo diafragmático (pistón hepático)';

  @override
  String get partRightAtrium => 'Aurícula derecha';

  @override
  String get partLeftAtrium => 'Aurícula izquierda';

  @override
  String get partRightVentricle => 'Ventrículo derecho';

  @override
  String get partLeftVentricle => 'Ventrículo izquierdo';

  @override
  String get partAorta => 'Aorta';

  @override
  String get partVenaCava => 'Venas cavas';

  @override
  String get partPulmonaryArtery => 'Arteria pulmonar';

  @override
  String get partVentricle => 'Ventrículo (tabique incompleto)';

  @override
  String get partAorticArches => 'Cayados aórticos';

  @override
  String get partRightAorta => 'Aorta derecha';

  @override
  String get partLeftAorta => 'Aorta izquierda';

  @override
  String get partPanizza => 'Foramen de Panizza';

  @override
  String get partKidney => 'Riñón';

  @override
  String get partUreter => 'Uréter';

  @override
  String get partBladder => 'Vejiga';

  @override
  String get partUrethra => 'Uretra';

  @override
  String get partRightKidneyHeart => 'Riñón derecho (forma de corazón)';

  @override
  String get partLeftKidney => 'Riñón izquierdo';

  @override
  String get partNoBladder => 'No hay vejiga urinaria';

  @override
  String get partOlfactoryBulb => 'Bulbo olfatorio';

  @override
  String get partCerebrum => 'Hemisferios cerebrales';

  @override
  String get partCerebellum => 'Cerebelo';

  @override
  String get partBrainstem => 'Tronco encefálico';

  @override
  String get partSpinalCord => 'Médula espinal';

  @override
  String get partSpinalCordTail => 'Médula espinal (sigue por la cola)';

  @override
  String get partNeckMuscles => 'Músculos del cuello';

  @override
  String get partEpaxial => 'Músculos epaxiales';

  @override
  String get partThoracicLimbMuscles => 'Músculos del miembro torácico';

  @override
  String get partAbdominalWall => 'Pared abdominal';

  @override
  String get partPelvicLimbMuscles => 'Músculos del miembro pelviano';

  @override
  String get partStayApparatus => 'Aparato de sostén del menudillo';

  @override
  String get partTailMuscles => 'Músculos de la cola';

  @override
  String get partPelvicExtensors => 'Extensores del miembro pelviano';

  @override
  String get partNeckRetractors => 'Retractores del cuello';

  @override
  String get partAxialUnderShell => 'Músculos axiales bajo el espaldar';

  @override
  String get partLimbMuscles => 'Músculos de los miembros';

  @override
  String get partJawAdductors => 'Aductores de la mandíbula';

  @override
  String get partTestis => 'Testículo';

  @override
  String get partEpididymis => 'Epidídimo';

  @override
  String get partDeferens => 'Conducto deferente';

  @override
  String get partPenis => 'Pene';

  @override
  String get partOvary => 'Ovario';

  @override
  String get partUterineHorn => 'Cuerno uterino';

  @override
  String get partUterineBody => 'Cuerpo del útero';

  @override
  String get partVagina => 'Vagina';

  @override
  String get partDuplexCervix => 'Dos cuellos uterinos';

  @override
  String get partPhallus => 'Falo';

  @override
  String get partOviduct => 'Oviducto';

  @override
  String get studyAnimalParrot => 'Loro';

  @override
  String get studyAnimalDuck => 'Pato';

  @override
  String get studyAnimalTiger => 'Tigre';

  @override
  String get studyBlurbParrot => 'Pico curvo, quilla y pata cigodáctila';

  @override
  String get studyBlurbDuck => 'Pico filtrador y patas palmeadas';

  @override
  String get studyBlurbTiger => 'Caninos grandes y miembro de salto';

  @override
  String get studyHabitatsTitle => 'Hábitats';

  @override
  String get studyHabitatsBlurb => 'Dónde vive cada animal del atlas';

  @override
  String get studyHabitatsIntro =>
      'Cada grupo abre la ficha del animal, con cuerpo, esqueleto y órganos.';

  @override
  String get studyHabitatTurtleNote =>
      'La tortuga de este atlas es terrestre. No va al humedal: su pata no es palmeada.';

  @override
  String get studyHabitatDomestic => 'Doméstico';

  @override
  String get studyHabitatWetland => 'Humedal';

  @override
  String get studyHabitatLandWater => 'Tierra y agua';

  @override
  String get studyHabitatJungle => 'Selva';

  @override
  String studyHabitatSentence(String habitat, String anatomy) {
    return 'Hábitat: $habitat. $anatomy';
  }

  @override
  String get studyHabitatHorse =>
      'Un solo dedo con casco sostiene el peso sobre suelo firme.';

  @override
  String get studyHabitatDog =>
      'Radio y ulna separados permiten girar la pata en el trabajo de casa.';

  @override
  String get studyHabitatCat =>
      'La clavícula vestigial alarga el alcance del miembro en el salto corto.';

  @override
  String get studyHabitatRabbit =>
      'La tibia larga impulsa el salto y los incisivos crecen con la dieta vegetal.';

  @override
  String get studyHabitatTurtle =>
      'Es terrestre: el caparazón es el centro óseo y la pata no lleva membrana de pantano.';

  @override
  String get studyHabitatCaiman =>
      'La cola larga y el hocico alto sirven para el agua quieta.';

  @override
  String get studyHabitatParrot =>
      'El pico curvo abre alimento y la pata cigodáctila trepa.';

  @override
  String get studyHabitatDuck =>
      'La membrana interdigital nada y el pico ancho filtra el agua.';

  @override
  String get studyHabitatTiger =>
      'El miembro posterior potente y los caninos grandes sirven al salto y a la presa.';

  @override
  String get studyPlateBody => 'Cuerpo';

  @override
  String get studyPlateSkeleton => 'Esqueleto';

  @override
  String get studyPlateOrgans => 'Órganos vitales';

  @override
  String get studyPlateTeethFront => 'Dientes, de frente';

  @override
  String get studyPlateTeethSide => 'Dientes, de lado';

  @override
  String get studyPlateGynecoFront => 'Ginecología, de frente';

  @override
  String get studyPlateGynecoSide => 'Ginecología, de lado';

  @override
  String get studyOpenPlate => 'Abrir lámina y guía';

  @override
  String get studyPlateHint => 'Pellizca la lámina para ampliarla.';

  @override
  String get studyPlateGuide => 'Guía';

  @override
  String get studyWrittenSystems => 'Sistemas en texto';

  @override
  String get noteParrotSkeletal =>
      'Ave con pico curvo y sin dientes. No se numera la columna: fúrcula, quilla, sinsacro y pigóstilo. El ala lleva húmero, radio, ulna y carpometacarpo. La pata es cigodáctila.';

  @override
  String get noteParrotMuscular =>
      'El pectoral se ancla en la quilla. Los flexores cierran la pata cigodáctila.';

  @override
  String get noteParrotDigestive =>
      'Buche, proventrículo, molleja e intestino hasta la cloaca. El pico no tiene dientes.';

  @override
  String get noteParrotRespiratory =>
      'Pulmones con sacos aéreos y siringe. No hay diafragma de mamífero.';

  @override
  String get noteParrotCirculatory =>
      'Cuatro cámaras y cayado aórtico derecho.';

  @override
  String get noteParrotUrinary =>
      'Riñones y uréteres a la cloaca. No hay vejiga urinaria.';

  @override
  String get noteParrotNervous =>
      'Hemisferios, lóbulo óptico y cerebelo. Sin núcleos.';

  @override
  String get noteParrotReproductive =>
      'El ovario funcional es el izquierdo. No hay falo; ambos sexos usan la cloaca.';

  @override
  String get noteDuckSkeletal =>
      'Pico ancho filtrador y, en el cuerpo, membrana interdigital. El esqueleto muestra tibiotarso largo, fúrcula, quilla, sinsacro y pigóstilo. Sin conteo de mamífero.';

  @override
  String get noteDuckMuscular =>
      'Pectoral de vuelo y músculos que mueven la pata palmeada.';

  @override
  String get noteDuckDigestive =>
      'El pico filtra. El tubo es de ave: buche, proventrículo, molleja y cloaca.';

  @override
  String get noteDuckRespiratory =>
      'Sacos aéreos y pulmones de ave, sin diafragma de mamífero. Las narinas abren en el pico ancho.';

  @override
  String get noteDuckCirculatory => 'Cuatro cámaras y cayado aórtico derecho.';

  @override
  String get noteDuckUrinary =>
      'Los uréteres vierten en la cloaca. No hay vejiga urinaria.';

  @override
  String get noteDuckNervous =>
      'Encéfalo de ave con lóbulo óptico. El bulbo olfatorio es pequeño.';

  @override
  String get noteDuckReproductive =>
      'El macho tiene falo. La hembra tiene ovario izquierdo y oviducto hacia la cloaca.';

  @override
  String get noteTigerSkeletal =>
      'Cráneo robusto y caninos largos, no el cráneo del gato de casa. C7 T13 L7. Clavícula vestigial. Húmero y fémur gruesos. Garras retráctiles y cola larga.';

  @override
  String get noteTigerMuscular =>
      'Aductores para el mordisco con caninos y extensores del miembro pelviano para el salto.';

  @override
  String get noteTigerDigestive =>
      'Estómago simple y ciego pequeño de un carnívoro grande. Los caninos parten la presa.';

  @override
  String get noteTigerRespiratory =>
      'Vía aérea de mamífero hasta pulmones grandes y diafragma. No hay sacos aéreos.';

  @override
  String get noteTigerCirculatory =>
      'Cuatro cámaras, aorta, venas cavas y arteria pulmonar, al tamaño de un felino que salta.';

  @override
  String get noteTigerUrinary =>
      'Dos riñones, uréteres, vejiga y uretra, en un felino de gran tamaño.';

  @override
  String get noteTigerNervous =>
      'Encéfalo de felino. La médula recorre la cola que equilibra el salto. Sin núcleos.';

  @override
  String get noteTigerReproductive =>
      'Testículo, epidídimo, deferente y pene. La hembra tiene cuernos uterinos. La ovulación no depende del coito, a diferencia del gato doméstico.';

  @override
  String get partHookedBeak => 'Pico curvo';

  @override
  String get partNoTeeth => 'No hay dientes';

  @override
  String get partPneumaticBones => 'Huesos neumáticos';

  @override
  String get partFurcula => 'Fúrcula';

  @override
  String get partKeel => 'Quilla';

  @override
  String get partSynsacrum => 'Sinsacro';

  @override
  String get partPygostyle => 'Pigóstilo';

  @override
  String get partCarpometacarpus => 'Carpometacarpo';

  @override
  String get partTibiotarsus => 'Tibiotarso';

  @override
  String get partTarsometatarsus => 'Tarsometatarso';

  @override
  String get partZygodactyl => 'Pata cigodáctila';

  @override
  String get partBroadBeak => 'Pico ancho';

  @override
  String get partFilterLamellae => 'Lamelas del pico';

  @override
  String get partWebMembrane => 'Membrana interdigital';

  @override
  String get partRobustSkull => 'Cráneo robusto';

  @override
  String get partLargeCanines => 'Caninos grandes';

  @override
  String get partLargeHumerus => 'Húmero robusto';

  @override
  String get partLargeFemur => 'Fémur robusto';

  @override
  String get partRetractileClaws => 'Garras retráctiles';

  @override
  String get partHindRetractileClaws => 'Garras retráctiles posteriores';

  @override
  String get partCrop => 'Buche';

  @override
  String get partProventriculus => 'Proventrículo';

  @override
  String get partGizzard => 'Molleja';

  @override
  String get partSyrinx => 'Siringe';

  @override
  String get partAirSacs => 'Sacos aéreos';

  @override
  String get partNoMammalDiaphragm => 'No hay diafragma de mamífero';

  @override
  String get partRightAorticArch => 'Cayado aórtico derecho';

  @override
  String get partOpticLobe => 'Lóbulo óptico';

  @override
  String get partPectoralis => 'Músculo pectoral';

  @override
  String get partWingMuscles => 'Músculos del ala';

  @override
  String get partGripFlexors => 'Flexores de la pata de agarre';

  @override
  String get partPaddleMuscles => 'Músculos de la pata palmeada';

  @override
  String get partLeapExtensors => 'Extensores del salto';

  @override
  String get partLeftOvary => 'Ovario izquierdo';

  @override
  String get studyAnimalCow => 'Vaca';

  @override
  String get studyAnimalBull => 'Toro';

  @override
  String get studyAnimalSheep => 'Oveja';

  @override
  String get studyAnimalMonkey => 'Mono';

  @override
  String get studyAnimalPig => 'Cerdo';

  @override
  String get studyAnimalGoat => 'Chiva';

  @override
  String get studyBlurbCow => 'Ubre y cuatro compartimentos';

  @override
  String get studyBlurbBull => 'Rumiante de granja sin ubre';

  @override
  String get studyBlurbSheep => 'Lana y estómago de rumiante';

  @override
  String get studyBlurbMonkey => 'Cola, clavícula y cinco dedos';

  @override
  String get studyBlurbPig => 'Hocico y estómago simple';

  @override
  String get studyBlurbGoat => 'Cabra con ubre y rumen';

  @override
  String get studyHabitatCow =>
      'Ubre y estómago de cuatro compartimentos en un rumiante de granja.';

  @override
  String get studyHabitatBull =>
      'Rumia como la vaca y no tiene ubre. Vive en la granja.';

  @override
  String get studyHabitatSheep =>
      'La lana cubre un rumiante de dos dedos en el corral.';

  @override
  String get studyHabitatMonkey =>
      'Cola, clavícula real y cinco dedos en la selva. No es un humano.';

  @override
  String get studyHabitatPig =>
      'Hocico para hozar y estómago simple, en la granja.';

  @override
  String get studyHabitatGoat =>
      'Cabra de granja: pelo, ubre y estómago de rumiante.';

  @override
  String get noteCowSkeletal =>
      'C7 T13 L6 S5. No hay clavícula. Metacarpo y metatarso sirven a dos dedos.';

  @override
  String get noteCowMuscular =>
      'Cuello, dorso, pared abdominal, miembros y cola de una vaca que pasta.';

  @override
  String get noteCowDigestive =>
      'El estómago se parte en rumen, retículo, omaso y abomaso.';

  @override
  String get noteCowRespiratory =>
      'Narinas, laringe, tráquea, bronquios, pulmones y diafragma.';

  @override
  String get noteCowCirculatory =>
      'Cuatro cámaras, aorta, venas cavas y arteria pulmonar.';

  @override
  String get noteCowUrinary => 'Dos riñones, uréteres, vejiga y uretra.';

  @override
  String get noteCowNervous =>
      'Encéfalo de bovino y médula espinal. Sin núcleos.';

  @override
  String get noteCowReproductive =>
      'La hembra tiene ubre, cuernos uterinos y vagina. El macho tiene testículo, epidídimo, deferente y pene.';

  @override
  String get noteBullSkeletal =>
      'Misma fórmula que la vaca: C7 T13 L6 S5. Sin clavícula. Dos dedos. La ubre no forma parte del esqueleto.';

  @override
  String get noteBullMuscular =>
      'Misma musculatura de bovino que la vaca, con cuello más pesado.';

  @override
  String get noteBullDigestive =>
      'Rumen, retículo, omaso y abomaso. El toro rumia igual que la vaca.';

  @override
  String get noteBullRespiratory =>
      'Vía aérea de mamífero hasta pulmones y diafragma.';

  @override
  String get noteBullCirculatory =>
      'Corazón de cuatro cámaras, aorta y arteria pulmonar.';

  @override
  String get noteBullUrinary => 'Riñones, uréteres, vejiga y uretra de bovino.';

  @override
  String get noteBullNervous => 'Encéfalo y médula del toro. Sin núcleos.';

  @override
  String get noteBullReproductive =>
      'Testículo, epidídimo, deferente y pene. Este atlas no pone ubre en el toro.';

  @override
  String get noteSheepSkeletal =>
      'Oveja con lana en el cuerpo. Sin clavícula. Metacarpo y metatarso de dos dedos.';

  @override
  String get noteSheepMuscular =>
      'Músculos de cuello, dorso, abdomen, miembros y cola bajo la lana.';

  @override
  String get noteSheepDigestive =>
      'Rumiante: rumen, retículo, omaso y abomaso.';

  @override
  String get noteSheepRespiratory =>
      'Pulmones de mamífero separados del abdomen por el diafragma.';

  @override
  String get noteSheepCirculatory =>
      'Cuatro cámaras, aorta, venas cavas y arteria pulmonar.';

  @override
  String get noteSheepUrinary => 'Dos riñones, uréteres, vejiga y uretra.';

  @override
  String get noteSheepNervous =>
      'Encéfalo de oveja y médula espinal. Sin núcleos.';

  @override
  String get noteSheepReproductive =>
      'La hembra tiene ubre, cuernos uterinos y vagina. El macho tiene testículo y pene.';

  @override
  String get noteMonkeySkeletal =>
      'Primate con cola. Clavícula real, no vestigial. Cinco dedos en mano y pie. No es un humano.';

  @override
  String get noteMonkeyMuscular =>
      'Cuello, dorso, miembros con clavícula y una cola larga.';

  @override
  String get noteMonkeyDigestive =>
      'Estómago simple de una cámara. El mono no rumia.';

  @override
  String get noteMonkeyRespiratory => 'Pulmones y diafragma de mamífero.';

  @override
  String get noteMonkeyCirculatory =>
      'Corazón de cuatro cámaras, aorta y arteria pulmonar.';

  @override
  String get noteMonkeyUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteMonkeyNervous =>
      'Encéfalo de primate y médula que recorre la cola. Sin núcleos.';

  @override
  String get noteMonkeyReproductive =>
      'Testículo, epidídimo, deferente y pene. La hembra tiene cuernos uterinos, no la ubre de la vaca.';

  @override
  String get notePigSkeletal =>
      'Hocico al frente. Sin clavícula. Cuatro patas con radio y ulna separados.';

  @override
  String get notePigMuscular =>
      'Cuello, dorso, abdomen, cuatro patas y cola corta.';

  @override
  String get notePigDigestive =>
      'Estómago simple de una cámara. No hay rumen, retículo, omaso ni abomaso.';

  @override
  String get notePigRespiratory =>
      'Pulmones y diafragma de mamífero. El aire entra por el hocico.';

  @override
  String get notePigCirculatory =>
      'Cuatro cámaras, aorta, venas cavas y arteria pulmonar.';

  @override
  String get notePigUrinary => 'Dos riñones, uréteres, vejiga y uretra.';

  @override
  String get notePigNervous =>
      'Encéfalo de cerdo y médula espinal. Sin núcleos.';

  @override
  String get notePigReproductive =>
      'Testículo, epidídimo, deferente y pene. La hembra tiene cuernos uterinos, no ubre de rumiante.';

  @override
  String get noteGoatSkeletal =>
      'Cabra, no oveja: pelo en vez de lana. Sin clavícula. Dos dedos en metacarpo y metatarso.';

  @override
  String get noteGoatMuscular =>
      'Miembros y tronco de cabra de granja, con cola.';

  @override
  String get noteGoatDigestive =>
      'Estómago de rumiante en rumen, retículo, omaso y abomaso.';

  @override
  String get noteGoatRespiratory =>
      'Diafragma de mamífero entre pulmones y abdomen.';

  @override
  String get noteGoatCirculatory => 'Corazón de cuatro cámaras y aorta.';

  @override
  String get noteGoatUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteGoatNervous => 'Encéfalo de cabra y médula. Sin núcleos.';

  @override
  String get noteGoatReproductive =>
      'La hembra tiene ubre de cabra. El macho tiene testículo, epidídimo, deferente y pene.';

  @override
  String get partTwoDigitMetacarpus => 'Metacarpo (dos dedos)';

  @override
  String get partTwoDigitMetatarsus => 'Metatarso (dos dedos)';

  @override
  String get partRumen => 'Rumen';

  @override
  String get partReticulum => 'Retículo';

  @override
  String get partOmasum => 'Omaso';

  @override
  String get partAbomasum => 'Abomaso';

  @override
  String get partUdder => 'Ubre';

  @override
  String get partSnout => 'Hocico';

  @override
  String get partClavicle => 'Clavícula';

  @override
  String get partFiveDigits => 'Cinco dedos';

  @override
  String get partHindFiveDigits => 'Cinco dedos posteriores';

  @override
  String get partCompartment1 => 'Compartimento 1';

  @override
  String get partCompartment2 => 'Compartimento 2';

  @override
  String get partCompartment3 => 'Compartimento 3';

  @override
  String get studyAnimalHen => 'Gallina';

  @override
  String get studyAnimalGuineaPig => 'Cuy';

  @override
  String get studyAnimalLlama => 'Llama';

  @override
  String get studyAnimalIguana => 'Iguana';

  @override
  String get studyAnimalHamster => 'Hámster';

  @override
  String get studyBlurbHen => 'Buche, molleja y patas con dedos';

  @override
  String get studyBlurbGuineaPig => 'Ciego enorme y sin cola larga';

  @override
  String get studyBlurbLlama => 'Tres compartimentos, no cuatro';

  @override
  String get studyBlurbIguana => 'Cola larga y sin caparazón';

  @override
  String get studyBlurbHamster => 'Abazones y estómago simple';

  @override
  String get studyHabitatHen =>
      'Ave de granja con buche y dos patas sin membrana.';

  @override
  String get studyHabitatGuineaPig =>
      'Roedor de casa o granja, con un ciego enorme.';

  @override
  String get studyHabitatLlama =>
      'Camélido de cuello largo. El estómago tiene tres compartimentos.';

  @override
  String get studyHabitatIguana =>
      'Reptil de selva, con cresta y cola larga. No tiene caparazón.';

  @override
  String get studyHabitatHamster =>
      'Roedor pequeño de casa, con abazones en las mejillas.';

  @override
  String get noteHenSkeletal =>
      'Fúrcula, quilla, sinsacro y pigóstilo. El pico es corto, no ganchudo ni de pato. Dos patas con dedos, sin membrana.';

  @override
  String get noteHenMuscular =>
      'Pectoral de vuelo, músculos del ala y del cuello.';

  @override
  String get noteHenDigestive =>
      'Buche, proventrículo, molleja y cloaca. La gallina sí tiene buche.';

  @override
  String get noteHenRespiratory =>
      'Sacos aéreos y pulmones de ave. No hay diafragma de mamífero.';

  @override
  String get noteHenCirculatory => 'Cuatro cámaras y cayado aórtico derecho.';

  @override
  String get noteHenUrinary =>
      'Los uréteres vierten en la cloaca. No hay vejiga urinaria.';

  @override
  String get noteHenNervous =>
      'Encéfalo de ave con lóbulo óptico. Sin núcleos.';

  @override
  String get noteHenReproductive =>
      'El macho tiene falo. La hembra tiene ovario izquierdo y oviducto hacia la cloaca.';

  @override
  String get noteGuineaPigSkeletal =>
      'Incisivos de roedor y clavícula. Cráneo corto. No hay cola larga.';

  @override
  String get noteGuineaPigMuscular =>
      'Cuello, dorso, abdomen y cuatro patas cortas.';

  @override
  String get noteGuineaPigDigestive =>
      'Estómago simple y un ciego enorme, donde fermenta la fibra.';

  @override
  String get noteGuineaPigRespiratory => 'Pulmones y diafragma de mamífero.';

  @override
  String get noteGuineaPigCirculatory =>
      'Cuatro cámaras, aorta y arteria pulmonar.';

  @override
  String get noteGuineaPigUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteGuineaPigNervous =>
      'Encéfalo de roedor y médula. Sin núcleos.';

  @override
  String get noteGuineaPigReproductive =>
      'Testículo y pene. La hembra tiene cuernos uterinos y dos cuellos.';

  @override
  String get noteLlamaSkeletal =>
      'Cuello largo, sin clavícula. C7 T12 L7 S5. Dos dedos con uña y almohadilla.';

  @override
  String get noteLlamaMuscular =>
      'Cuello largo, tronco y cuatro patas de un camélido.';

  @override
  String get noteLlamaDigestive =>
      'Tres compartimentos. No hay rumen, retículo, omaso y abomaso por separado.';

  @override
  String get noteLlamaRespiratory => 'Pulmones y diafragma de mamífero.';

  @override
  String get noteLlamaCirculatory =>
      'Cuatro cámaras, aorta y arteria pulmonar.';

  @override
  String get noteLlamaUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteLlamaNervous =>
      'Encéfalo y médula de un camélido. Sin núcleos.';

  @override
  String get noteLlamaReproductive =>
      'La hembra tiene ubre. El macho tiene testículo, epidídimo, deferente y pene.';

  @override
  String get noteIguanaSkeletal =>
      'Cráneo de reptil, costillas y cola larga. Cuatro patas. No hay caparazón.';

  @override
  String get noteIguanaMuscular =>
      'Músculos del dorso, de las cuatro patas y de la cola.';

  @override
  String get noteIguanaDigestive => 'Colon grande de herbívoro y cloaca.';

  @override
  String get noteIguanaRespiratory =>
      'Pulmones en el tronco. No hay diafragma de mamífero.';

  @override
  String get noteIguanaCirculatory =>
      'Corazón de tres cavidades, no las cuatro del caimán.';

  @override
  String get noteIguanaUrinary => 'Riñones, uréteres, vejiga y cloaca.';

  @override
  String get noteIguanaNervous =>
      'Encéfalo de reptil y médula que recorre la cola. Sin núcleos.';

  @override
  String get noteIguanaReproductive =>
      'El macho tiene falo. La hembra tiene ovario y oviducto hacia la cloaca.';

  @override
  String get noteHamsterSkeletal =>
      'Cráneo pequeño, incisivos y clavícula. Cola muy corta. Los abazones no son hueso.';

  @override
  String get noteHamsterMuscular =>
      'Cuello, dorso, abdomen y cuatro patas pequeñas.';

  @override
  String get noteHamsterDigestive =>
      'Abazones en las mejillas y un estómago simple, de una cámara.';

  @override
  String get noteHamsterRespiratory => 'Pulmones y diafragma de mamífero.';

  @override
  String get noteHamsterCirculatory =>
      'Cuatro cámaras, aorta y arteria pulmonar.';

  @override
  String get noteHamsterUrinary => 'Riñones, uréteres, vejiga y uretra.';

  @override
  String get noteHamsterNervous =>
      'Encéfalo de roedor pequeño y médula. Sin núcleos.';

  @override
  String get noteHamsterReproductive =>
      'Testículo y pene. La hembra tiene cuernos uterinos.';
}
