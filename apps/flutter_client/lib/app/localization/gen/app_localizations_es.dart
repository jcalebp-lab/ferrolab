// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'FERROLAB';

  @override
  String get appSubtitle => 'Laboratorio virtual de tratamientos térmicos';

  @override
  String get welcomeHeadline =>
      'Entiende cómo el calor transforma los metales.';

  @override
  String get welcomeBody =>
      'Explora tratamientos térmicos con simulaciones educativas y descubre qué sabemos realmente sobre cada resultado.';

  @override
  String get welcomeStart => 'Comenzar';

  @override
  String get welcomeSkip => 'Omitir introducción';

  @override
  String get welcomeFree => 'Gratis · Sin cuenta · Sin anuncios';

  @override
  String get onbStep1Title => '1. Elige material y tratamiento';

  @override
  String get onbStep1Body =>
      'Tres materiales reales y siete tratamientos. No todas las combinaciones están respaldadas: FERROLAB te dice por qué.';

  @override
  String get onbStep2Title => '2. Configura y ejecuta';

  @override
  String get onbStep2Body =>
      'Tú controlas temperatura y tiempo de mantenimiento. El enfriamiento lo fija el protocolo.';

  @override
  String get onbStep3Title => '3. Interpreta con evidencia';

  @override
  String get onbStep3Body =>
      'Cada resultado indica su fuente y su nivel de evidencia. Si no hay datos, lo verás claramente.';

  @override
  String get next => 'Siguiente';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get close => 'Cerrar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get homeGreeting => '¿Qué exploramos hoy?';

  @override
  String get homeHero => 'Comprende lo que el calor cambia en los metales';

  @override
  String get homeLabTitle => 'Laboratorio virtual';

  @override
  String get homeLabBody =>
      'Elige material y tratamiento, configura el horno y analiza el resultado.';

  @override
  String get homeStart => 'Iniciar simulación';

  @override
  String get homeLearn => 'Aprender';

  @override
  String get homeMicro => 'Explorar microestructuras';

  @override
  String get homePractice => 'Modo práctica';

  @override
  String get homeHistory => 'Mi historial';

  @override
  String get homeTeacher => 'Docentes';

  @override
  String get homeBanner =>
      'Herramienta educativa. Las propiedades dependen de datos y condiciones reales.';

  @override
  String get homeLastSession => 'Última simulación';

  @override
  String get settings => 'Ajustes';

  @override
  String stepOf(Object step, Object total) {
    return 'Paso $step de $total';
  }

  @override
  String get materialTitle => 'Elige un material';

  @override
  String get materialSteel => 'Acero';

  @override
  String get materialCastIron => 'Fundición gris';

  @override
  String get materialViewSheet => 'Ver ficha';

  @override
  String get materialNoComposition =>
      'Sin rangos de composición verificados cargados.';

  @override
  String get materialInitialCondition => 'Condición inicial';

  @override
  String get materialLimitations => 'Limitaciones';

  @override
  String get materialSuggestedReading => 'Lectura sugerida (no verificada)';

  @override
  String get treatmentTitle => 'Elige un tratamiento';

  @override
  String get treatmentWhyNot => 'Conoce por qué';

  @override
  String get compat_supported => 'Compatible con protocolo';

  @override
  String get compat_conditional => 'Condicional';

  @override
  String get compat_educational_only => 'Solo aprendizaje';

  @override
  String get compat_unsupported => 'No soportado';

  @override
  String get treatmentPrerequisites => 'Requisitos';

  @override
  String get treatmentStages => 'Etapas del proceso';

  @override
  String get paramsTitle => 'Configura tu experimento';

  @override
  String get paramsYouControl => 'Lo que tú controlas';

  @override
  String get paramsHold => 'Tiempo de mantenimiento';

  @override
  String get paramsMinutes => 'minutos';

  @override
  String get paramsRangeUnpublished =>
      'Rango válido del protocolo: aún no documentado';

  @override
  String paramsPhysicalLimit(Object limit) {
    return 'Límite físico de seguridad: $limit °C (fusión)';
  }

  @override
  String get protocolMedium => 'Medio';

  @override
  String get paramsReview => 'Revisar configuración';

  @override
  String get paramsInvalidNumber => 'Introduce un número válido';

  @override
  String get paramsOutOfUi => 'Fuera del rango de la interfaz';

  @override
  String get reviewTitle => 'Tu experimento';

  @override
  String get reviewMaterial => 'Material';

  @override
  String get reviewTreatment => 'Tratamiento';

  @override
  String get reviewTemperature => 'Temperatura';

  @override
  String get reviewTime => 'Tiempo';

  @override
  String get reviewInitial => 'Estado inicial';

  @override
  String get reviewCooling => 'Enfriamiento';

  @override
  String get reviewAutomatic => 'Automático';

  @override
  String get reviewHeadsUp => 'Antes de empezar';

  @override
  String get reviewExpectInsufficient =>
      'Con la evidencia actual no habrá cifras de dureza ni de fases para esta condición; verás el ciclo, la explicación y las fuentes.';

  @override
  String get reviewStart => 'Iniciar laboratorio';

  @override
  String get reviewEdit => 'Editar';

  @override
  String get reviewBlocked => 'No se puede ejecutar con estos parámetros';

  @override
  String get validating => 'Validando…';

  @override
  String get furnaceTitle => 'Laboratorio';

  @override
  String get furnaceStage => 'Etapa';

  @override
  String get furnaceTemp => 'Temperatura';

  @override
  String get furnacePhysicalTime => 'Tiempo de proceso simulado';

  @override
  String get furnaceAnimTime => 'Duración de animación';

  @override
  String furnaceSpeed(Object factor) {
    return 'Reproducción: $factor×';
  }

  @override
  String get furnaceSchematicSpeed => 'Reproducción esquemática (no a escala)';

  @override
  String get furnaceVisualDisclaimer => 'El color de la pieza es ilustrativo';

  @override
  String get furnacePlay => 'Reproducir';

  @override
  String get furnacePause => 'Pausar';

  @override
  String get furnaceRestart => 'Repetir';

  @override
  String get furnaceSkip => 'Saltar al final';

  @override
  String get furnaceSeeResults => 'Ver resultados';

  @override
  String furnaceYourTarget(Object value) {
    return '$value °C (tu objetivo)';
  }

  @override
  String furnaceYourHold(Object value) {
    return '$value min (tu valor)';
  }

  @override
  String get furnaceAmbient => 'Temperatura ambiente';

  @override
  String get furnaceBath => 'Baño (temperatura no publicada)';

  @override
  String get furnaceDurationUnpublished => 'Duración no publicada';

  @override
  String get furnaceReducedMotion =>
      'Movimiento reducido: se muestran las etapas sin animación.';

  @override
  String get furnaceRunning => 'Calculando con el motor científico…';

  @override
  String get chartTitle => 'Temperatura vs. tiempo';

  @override
  String get chartSchematic => 'Esquema del ciclo: eje de tiempo no a escala';

  @override
  String get chartPhysical =>
      'Historial térmico del motor científico (centro de la probeta)';

  @override
  String get chartTimeAxis => 'tiempo';

  @override
  String get resultsTitle => 'Esto podemos concluir';

  @override
  String get status_completed => 'Resultado completo';

  @override
  String get status_partial_result => 'Resultado parcial';

  @override
  String get status_insufficient_evidence =>
      'Evidencia insuficiente para cifras';

  @override
  String get status_unsupported => 'Combinación no soportada';

  @override
  String get status_invalid_input => 'Entrada fuera de dominio';

  @override
  String get status_internal_error => 'Error interno';

  @override
  String get statusInsufficientBody =>
      'Esta combinación se puede estudiar, pero no calcular con rigor todavía.';

  @override
  String get resultsSummary => 'Resumen del tratamiento';

  @override
  String get resultsHistory => 'Historial térmico';

  @override
  String get resultsTransformations => 'Transformación y fases';

  @override
  String get resultsTransformationsNote =>
      'Fases cristalográficas y microconstituyentes se muestran por separado; nunca se suman entre sí.';

  @override
  String get resultsProperties => 'Propiedades';

  @override
  String get resultsMicroscope => 'Microscopio';

  @override
  String get resultsFoundation => 'Fundamento científico';

  @override
  String get resultsKeepLearning => 'Seguir aprendiendo';

  @override
  String get q_phase_fractions => 'Fracciones de fases';

  @override
  String get q_microconstituent_fractions => 'Microconstituyentes';

  @override
  String get q_hardness => 'Dureza final';

  @override
  String get q_grain_size => 'Tamaño de grano';

  @override
  String get q_mechanical_properties => 'Propiedades mecánicas';

  @override
  String get resultsUnavailable => 'No estimable con la evidencia actual';

  @override
  String get resultsWhatsMissing => '¿Qué datos faltan?';

  @override
  String get evidence_validated => 'Validado';

  @override
  String get evidence_bounded_estimate => 'Estimación acotada';

  @override
  String get evidence_qualitative => 'Cualitativo';

  @override
  String get evidence_insufficient_evidence => 'Evidencia insuficiente';

  @override
  String get evidence_unsupported => 'No soportado';

  @override
  String get kind_measured => 'Medido';

  @override
  String get kind_literature => 'Bibliográfico';

  @override
  String get kind_modeled => 'Modelado';

  @override
  String get kind_illustrative => 'Ilustrativo';

  @override
  String get kind_unavailable => 'No disponible';

  @override
  String get resultsWarnings => 'Advertencias y limitaciones';

  @override
  String get resultsAssumptions => 'Supuestos y origen de las cifras';

  @override
  String get resultsSources => 'Fuentes';

  @override
  String get resultsVersions => 'Versiones';

  @override
  String get resultsProtocol => 'Protocolo';

  @override
  String get resultsSuggestedReading => 'Lectura sugerida';

  @override
  String get resultsSupportsValue => 'Respalda una cifra';

  @override
  String get resultsSupportsLimit => 'Respalda un límite';

  @override
  String get sourceUnverified =>
      'Obra citada; el proyecto no la ha cotejado en línea';

  @override
  String get sourceVerified => 'Referencia verificada';

  @override
  String get resultsSave => 'Guardar en historial';

  @override
  String get resultsSaved => 'Guardado en este dispositivo';

  @override
  String get resultsWhatIf => '¿Qué pasaría si…?';

  @override
  String get resultsWhatIfBody =>
      'Cambia una variable y compara con este resultado.';

  @override
  String get resultsCompare => 'Comparar';

  @override
  String get resultsNewRun => 'Nueva prueba';

  @override
  String get resultsCopy => 'Copiar resumen';

  @override
  String get resultsCopied => 'Resumen copiado';

  @override
  String get resultsEducationalBanner =>
      'Herramienta educativa, no tratamiento industrial.';

  @override
  String get tutorExplain => '¿Por qué ocurrió esto?';

  @override
  String get tutorTitle => 'Tutor educativo';

  @override
  String get tutorEditorialMode => 'Explicación editorial (sin IA)';

  @override
  String get tutorAiMode => 'Generado por IA a partir de contexto revisado';

  @override
  String get tutorAskHint => 'Escribe una pregunta conceptual';

  @override
  String get tutorAsk => 'Preguntar';

  @override
  String get tutorPrivacy =>
      'Si el tutor IA está activo, tu pregunta se envía a un proveedor externo. No escribas datos personales.';

  @override
  String get tutorQuick1 => '¿Qué diferencia hay entre TTT y CCT?';

  @override
  String get tutorQuick2 => '¿Por qué importa la velocidad de enfriamiento?';

  @override
  String get tutorQuick3 =>
      '¿En qué se diferencian martempering y austempering?';

  @override
  String get tutorQuick4 => '¿La fundición gris se comporta como el acero?';

  @override
  String get tutorQuick5 => '¿Por qué no aparece un valor de dureza?';

  @override
  String get microTitle => 'Microestructura';

  @override
  String get microNoMatch =>
      'Aún no tenemos una micrografía verificada de esta condición.';

  @override
  String get microNoMatchBody =>
      'Para mostrar una micrografía exigimos licencia comprobada, autor, técnica, aumento y que corresponda al material y la condición. No mostramos imágenes de otros aceros como si fueran de este experimento.';

  @override
  String get microDigitalZoom => 'Zoom digital, no aumento óptico';

  @override
  String get microZoomIn => 'Acercar';

  @override
  String get microZoomOut => 'Alejar';

  @override
  String microScaleCalibrated(Object value) {
    return 'Barra de escala calibrada: $value µm';
  }

  @override
  String get microScaleMissing => 'Sin calibración: no se permite medir';

  @override
  String get microLibraryEmpty =>
      'La biblioteca de micrografías está vacía: aún no hay imágenes con licencia y metadatos verificados.';

  @override
  String get microAttribution => 'Autor / licencia';

  @override
  String get learnTitle => 'Aprender';

  @override
  String get learnGlossary => 'Glosario';

  @override
  String get learnConcepts => 'Conceptos';

  @override
  String get learnFaq => 'Preguntas frecuentes';

  @override
  String get learnTreatments => 'Tratamientos';

  @override
  String get learnDiagrams => 'Diagramas';

  @override
  String get learnDiagramsBody =>
      'Los diagramas TTT y CCT de tu práctica se calculan con el modelo de Li et al. (1998) y aparecen en los resultados de cada simulación de acero. Aquí encontrarás la explicación de cada diagrama.';

  @override
  String get learnRelated => 'Relacionado';

  @override
  String get learnSearch => 'Buscar';

  @override
  String get practiceTitle => 'Modo práctica';

  @override
  String get practiceIntro =>
      'Preguntas conceptuales con retroalimentación. No es una calificación oficial y tu progreso queda solo en este dispositivo.';

  @override
  String get practiceCorrect => '¡Correcto!';

  @override
  String get practiceIncorrect => 'No exactamente.';

  @override
  String practiceScore(Object correct, Object total) {
    return '$correct de $total correctas';
  }

  @override
  String get practiceNext => 'Siguiente pregunta';

  @override
  String get practiceRestart => 'Empezar de nuevo';

  @override
  String get historyTitle => 'Historial local';

  @override
  String get historyEmpty => 'Aún no has guardado simulaciones.';

  @override
  String get historyLocalNote =>
      'Se guarda solo en este dispositivo/navegador. Si borras los datos o cambias de dispositivo, se pierde. No hay sincronización.';

  @override
  String get historyDelete => 'Eliminar historial local';

  @override
  String get historyDeleteConfirm =>
      '¿Eliminar todo el historial guardado en este dispositivo?';

  @override
  String get historySelectTwo => 'Selecciona dos simulaciones para comparar';

  @override
  String get compareTitle => 'Comparación';

  @override
  String get compareNote =>
      'Solo se comparan magnitudes con la misma unidad y evidencia. Las ausencias se muestran como —.';

  @override
  String get compareDifferent => 'Diferencias';

  @override
  String get settingsLanguage => 'Idioma';

  @override
  String get settingsTheme => 'Tema';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get settingsReduceMotion => 'Reducir movimiento';

  @override
  String get settingsAchievements => 'Logros';

  @override
  String get settingsAchievementsNote =>
      'Logros locales y desactivables; no se envían a ningún servidor.';

  @override
  String get settingsTutorial => 'Ver la introducción otra vez';

  @override
  String get settingsPrivacy => 'Privacidad';

  @override
  String get settingsPrivacyBody =>
      'FERROLAB no te pide cuenta, correo ni datos personales. Tus preferencias, historial, práctica y logros se guardan solo en este dispositivo. El servidor calcula cada simulación y no la almacena.';

  @override
  String get settingsSources => 'Bibliografía y fuentes';

  @override
  String get settingsAbout => 'Acerca de';

  @override
  String get sourcesTitle => 'Bibliografía y fuentes';

  @override
  String get sourcesNote =>
      'Citar una obra no demuestra acceso a su contenido. Las referencias marcadas «no verificada» son lecturas sugeridas y no respaldan ninguna cifra.';

  @override
  String get achFirstRun => 'Primer experimento';

  @override
  String get achAllMaterials => 'Exploraste los tres materiales';

  @override
  String get achAllTreatments => 'Probaste los siete tratamientos';

  @override
  String get achPractice => 'Cinco respuestas correctas en práctica';

  @override
  String get achHonest => 'Encontraste un límite de la evidencia';

  @override
  String get teacherTitle => 'Modo docente';

  @override
  String get teacherIntro =>
      'Crea un código de actividad con una configuración fija. Los estudiantes lo introducen sin cuenta ni datos personales. Un código no es una contraseña ni autentica a nadie.';

  @override
  String get teacherCreate => 'Crear código con la configuración actual';

  @override
  String get teacherCode => 'Código de actividad';

  @override
  String get teacherEnter => 'Introducir un código';

  @override
  String get teacherLoad => 'Cargar actividad';

  @override
  String get teacherInvalid => 'Código no válido';

  @override
  String get teacherNoConfig =>
      'Primero configura una simulación (material y tratamiento).';

  @override
  String get networkError =>
      'Sin conexión al motor. Tu configuración sigue aquí.';

  @override
  String get networkRetry => 'Reintentar';

  @override
  String get internalError => 'No pudimos completar esta solicitud.';

  @override
  String supportCode(Object code) {
    return 'Código de soporte: $code';
  }

  @override
  String get rateLimited =>
      'Demasiadas solicitudes; espera un momento e inténtalo de nuevo.';

  @override
  String get loading => 'Cargando…';

  @override
  String get adminTitle => 'FERROLAB Admin';

  @override
  String get adminLogin => 'Iniciar sesión';

  @override
  String get adminEmail => 'Correo';

  @override
  String get adminPassword => 'Contraseña';

  @override
  String get adminDevToken => 'Token de desarrollo';

  @override
  String get adminDevTokenHint =>
      'Solo en desarrollo local: pega el token generado con scripts/dev_admin_token.py';

  @override
  String get adminNotConfigured =>
      'La administración no está disponible: el servidor no tiene base de datos o autenticación configurada.';

  @override
  String get adminLogout => 'Cerrar sesión';

  @override
  String get adminRecords => 'Registros';

  @override
  String get adminReleases => 'Publicaciones';

  @override
  String get adminAudit => 'Auditoría';

  @override
  String adminRole(Object role) {
    return 'Rol: $role';
  }

  @override
  String get adminReview => 'Marcar como revisado';

  @override
  String get adminToDraft => 'Volver a borrador';

  @override
  String get adminRetire => 'Retirar';

  @override
  String get adminSave => 'Guardar borrador';

  @override
  String get adminSaved => 'Guardado como borrador';

  @override
  String get adminNew => 'Nuevo registro';

  @override
  String get adminPreview => 'Comprobar publicación';

  @override
  String get adminPublish => 'Publicar versión';

  @override
  String get adminActivate => 'Activar (revertir a esta)';

  @override
  String get adminVersion => 'Versión (p. ej. 1.0.0)';

  @override
  String get adminActive => 'Activa';

  @override
  String get adminReport => 'Informe';

  @override
  String get adminReviewWarning =>
      'Revisar significa que una persona con formación metalúrgica comprobó la fuente, el localizador, las unidades y el dominio. No lo marques si no lo hiciste.';

  @override
  String get settingsServer => 'Servidor de FERROLAB';

  @override
  String get settingsServerHint => 'p. ej. http://192.168.1.20:8000';

  @override
  String get settingsServerSave => 'Guardar y probar';

  @override
  String get settingsServerReset => 'Usar el predeterminado';

  @override
  String settingsServerOk(Object version) {
    return 'Conectado: $version';
  }

  @override
  String get settingsServerInvalid =>
      'Escribe una dirección que empiece por http:// o https://';

  @override
  String settingsServerCurrent(Object url) {
    return 'Dirección actual: $url';
  }

  @override
  String get settingsServerNote =>
      'La app necesita el servidor de FERROLAB para calcular. En tu casa puedes usar tu computadora en la misma Wi‑Fi (http://IP:8000). Las direcciones http:// no van cifradas: úsalas solo en tu red local.';

  @override
  String get homeConfigureServer => 'Configurar servidor';

  @override
  String get constFerrite => 'Ferrita proeutectoide';

  @override
  String get constPearlite => 'Perlita';

  @override
  String get constBainite => 'Bainita';

  @override
  String get constMartensite => 'Martensita';

  @override
  String get constTemperedMartensite => 'Martensita revenida';

  @override
  String get constRetained => 'Austenita retenida';

  @override
  String get constGraphite => 'Grafito en láminas (tipo A)';

  @override
  String get phaseFerrite => 'Ferrita (α)';

  @override
  String get phaseCementite => 'Cementita (Fe₃C)';

  @override
  String get phaseAustenite => 'Austenita (γ)';

  @override
  String get grayMatrixPearlite => 'Matriz perlítica';

  @override
  String get grayMatrixFerritePearlite => 'Matriz ferrito-perlítica';

  @override
  String get grayMatrixMartensite => 'Matriz martensítica';

  @override
  String get grayMatrixTempered => 'Matriz de martensita revenida';

  @override
  String get grayMatrixAusferrite => 'Matriz ausferrítica';

  @override
  String get microGeneratedTitle => 'Microestructura generada';

  @override
  String get microGeneratedNote =>
      'Ilustración GENERADA por FERROLAB a partir de las fracciones calculadas por el modelo (centro de la probeta). No es una micrografía real: sirve para reconocer los constituyentes.';

  @override
  String get microGesture =>
      'Pellizca o usa la rueda del ratón para acercar; arrastra para recorrer la muestra.';

  @override
  String get microReset => 'Volver al aumento inicial';

  @override
  String get microRealTitle => 'Micrografía real con licencia';

  @override
  String get microOpen => 'Abrir el microscopio';

  @override
  String get diagTitle => 'Diagramas TTT y CCT de tu práctica';

  @override
  String get diagTtt => 'TTT';

  @override
  String get diagCct => 'CCT';

  @override
  String get diagTttNote =>
      'TTT: tiempo para empezar (1 %) y terminar (99 %) cada transformación si la temperatura se mantiene constante. Solo vale para mantenimientos isotérmicos: un enfriamiento continuo se lee en el CCT, por eso aquí tu curva solo aparece si el ciclo tiene un baño isotérmico. Nota del modelo (Li 1998): en aceros de ~0,45 % C su curva de inicio de ferrita puede quedar a la derecha de la de perlita; es un límite del modelo publicado, no un error de dibujo. En los diagramas medidos de aceros hipoeutectoides la ferrita proeutectoide suele empezar antes.';

  @override
  String get diagCctNote =>
      'CCT: inicio de cada transformación en enfriamiento continuo a velocidades constantes. Donde tu curva cruza una zona, se forma ese constituyente.';

  @override
  String get diagYourPath => 'Tu práctica (centro)';

  @override
  String diagAxes(String g) {
    return 'Eje x: tiempo desde el inicio del enfriamiento (s, escala logarítmica). Eje y: temperatura (°C). Modelo de Li et al. (1998), composición nominal, G ASTM $g (calculado).';
  }

  @override
  String get diagTable => 'Ver datos del diagrama';

  @override
  String get modelTitle => 'Detalles de la estimación';

  @override
  String get modelCritical => 'Temperaturas críticas (calculadas)';

  @override
  String get modelComposition => 'Composición nominal usada (% en masa)';

  @override
  String get modelSurface => 'Superficie de la probeta';

  @override
  String get modelPrior =>
      'Estado templado de partida (calculado con la práctica recomendada de temple)';

  @override
  String get modelSpecimen =>
      'Probeta de referencia: cilindro de 12,7 mm, resultados en el centro.';

  @override
  String get factBand => 'Banda de incertidumbre';

  @override
  String microMagnification(String x) {
    return '≈ $x× en pantalla';
  }

  @override
  String diagNose(String time, String temp) {
    return 'nariz: $time a $temp °C';
  }

  @override
  String modelCooling(String rate) {
    return 'Velocidad de enfriamiento a 700 °C: $rate °C/s';
  }

  @override
  String modelBath(String temp) {
    return 'Temperatura del baño (modelo): $temp °C';
  }

  @override
  String modelAustenite(String pct) {
    return 'Austenita formada en el mantenimiento: $pct %';
  }

  @override
  String factBandValue(String lo, String hi) {
    return '$lo – $hi';
  }

  @override
  String get mediumWater => 'agua';

  @override
  String get mediumOil => 'aceite';

  @override
  String get mediumAir => 'aire en calma';

  @override
  String get mediumFurnace => 'horno';

  @override
  String get mediumSaltBath => 'baño de sales';

  @override
  String get reviewExpectModel =>
      'Se calcularán ESTIMACIONES de modelos publicados: fases, constituyentes, dureza y diagramas TTT/CCT de tu práctica. Irán etiquetadas como estimaciones (no mediciones).';

  @override
  String get microLabelsToggle => 'Señalar microconstituyentes';

  @override
  String get microLabelsZoomHint =>
      'Las flechas se muestran en el aumento base: pulsa «Volver al aumento inicial».';

  @override
  String get microLabelRetained => 'Austenita retenida (islas blancas)';

  @override
  String get levelA => 'A · Cálculo con modelos publicados';

  @override
  String get levelB => 'B · Interpretación cualitativa fundamentada';

  @override
  String get levelC => 'C · Demostración educativa ilustrativa';

  @override
  String get lpLimitations => 'Fundamento científico y limitaciones';

  @override
  String get groupInput => 'Tus parámetros';

  @override
  String get groupDependency => 'Estado previo';

  @override
  String get groupProtocol => 'Protocolo';

  @override
  String get groupEvidence => 'Evidencia';

  @override
  String get groupModel => 'Modelo';

  @override
  String get groupReview => 'Revisión';

  @override
  String get groupOther => 'Otros';

  @override
  String get lpReference => 'Referencia';

  @override
  String get lpVerified => 'Fuente verificada';

  @override
  String get lpUnverified => 'Fuente no verificada por FERROLAB';

  @override
  String get lpProtocols => 'Protocolos disponibles';

  @override
  String get lpUseProtocol => 'Usar protocolo recomendado';

  @override
  String get lpParams => 'Parámetros del protocolo';

  @override
  String get pFurnace => 'Temperatura del horno';

  @override
  String get pHold => 'Tiempo de sostenimiento';

  @override
  String get pBath => 'Temperatura del baño';

  @override
  String get pBathTime => 'Tiempo en el baño';

  @override
  String get pBathEqualize =>
      'Vacío = hasta igualar la temperatura (calculado)';

  @override
  String get pOutside => 'Fuera del intervalo documentado para este protocolo.';

  @override
  String get pMediumLocked => 'Medio de enfriamiento (fijado por el protocolo)';

  @override
  String get lpSequence => 'Secuencia térmica';

  @override
  String get lpSheet => 'Ficha científica del protocolo';

  @override
  String get lpObjective => 'Objetivo';

  @override
  String get lpCondition => 'Condición del material';

  @override
  String get lpExpected => 'Resultado esperado';

  @override
  String get lpRestrictions => 'Condiciones y restricciones';

  @override
  String get lpAssumptions => 'Supuestos';

  @override
  String get lpMissing => 'Lo que falta investigar';

  @override
  String get lpPublished =>
      'Resultados publicados del caso (medidos, no predichos)';

  @override
  String get lpSources => 'Fuentes';

  @override
  String get lpPrior => 'Estado de partida del revenido';

  @override
  String get priorReference => 'Templada de referencia';

  @override
  String get priorHistory => 'De mi historial';

  @override
  String get priorTheory => 'Solo teoría';

  @override
  String get priorHistoryEmpty =>
      'Aún no hay temples de este material en tu historial (guárdalos desde Resultados).';

  @override
  String get seqAmbient => 'ambiente';

  @override
  String get seqUntilEqualized => 'hasta igualar';

  @override
  String get seqStart => 'Inicio del conteo';

  @override
  String get lpMaterialPanel => 'Material';

  @override
  String get lpComposition => 'Composición de referencia (% en masa)';

  @override
  String get lpCompositionNone =>
      'La norma no fija composición: comprueba la de tu pieza.';

  @override
  String get lpTreatmentPanel => 'Tratamiento';

  @override
  String get basisSource => 'Dato de la fuente';

  @override
  String get basisRule => 'Regla publicada aplicada a la probeta de 12,7 mm';

  @override
  String get basisModel => 'Calculado con el modelo (no publicado)';

  @override
  String get basisPending => 'la fuente no da cifra';

  @override
  String get basisComputed => 'Calculado por el modelo térmico';

  @override
  String get goalReference => 'General';

  @override
  String get goalHardness => 'Orientado a dureza';

  @override
  String get goalToughness => 'Orientado a tenacidad';

  @override
  String get goalSoftening => 'Ablandamiento';

  @override
  String get goalStressRelief => 'Alivio de tensiones';

  @override
  String get goalExperimental => 'Caso experimental';

  @override
  String get goalMachinability => 'Maquinabilidad';

  @override
  String get goalPending => 'Pendiente';

  @override
  String get mediumTinBath => 'baño de estaño';

  @override
  String lpLimitationsCount(String n) {
    return '$n avisos agrupados por causa';
  }

  @override
  String pRange(String range) {
    return 'Intervalo documentado: $range';
  }

  @override
  String pRef(String v) {
    return 'Referencia: $v';
  }

  @override
  String get lpProtocol => 'Protocolo';

  @override
  String get microQualitativeNote =>
      'Ilustración CUALITATIVA: matriz y grafito según lo que describe la fuente para este tratamiento. No hay fracciones calculadas ni es una micrografía real.';

  @override
  String get microReasonNoAustenitization =>
      'No hubo austenización: la microestructura de partida no cambia y no se dibuja una nueva.';

  @override
  String get microReasonOutsideRange =>
      'No se dibuja: la práctica está fuera del protocolo documentado y en modo exploración no se calculan fracciones. Vuelve al valor de referencia para ver la microestructura.';

  @override
  String get microReasonCarburized =>
      'No se dibuja: la capa cementada no se modela, así que no hay fracciones de la capa que representar.';

  @override
  String get microReasonNotModeled =>
      'No se dibuja: FERROLAB no tiene un modelo para esta transformación (p. ej. globulización subcrítica). Consulta el resultado esperado en la ficha del protocolo.';

  @override
  String get microReasonUnverified =>
      'No se dibuja: la variante tiene una fuente no verificada y no se calculan fracciones.';

  @override
  String get microReasonTheory =>
      'No se dibuja: en modo «solo teoría» no hay estado templado de partida.';

  @override
  String get microReasonInvalid =>
      'No se dibuja: corrige la entrada para continuar.';

  @override
  String get microReasonNotComputed =>
      'No se dibuja: no hay fracciones calculadas para esta práctica.';

  @override
  String get settingsVersion => 'Versión';

  @override
  String get settingsAppVersion => 'App instalada';

  @override
  String get settingsEngineVersion => 'Motor del servidor';

  @override
  String get settingsDatasetVersion => 'Catálogo científico';

  @override
  String get microRelatedTitle => 'Micrografías reales de estos constituyentes';

  @override
  String get microRelatedNote =>
      'Fotografías reales con licencia libre de OTRAS muestras que contienen los mismos constituyentes que calculó el modelo. No son tu probeta: sirven para comparar con la ilustración.';

  @override
  String get microLoadError =>
      'No se pudo cargar la imagen (revisa la conexión).';

  @override
  String get microAuthor => 'Autor';

  @override
  String get microLicense => 'Licencia';

  @override
  String get microSourcePage => 'Página de la fuente';

  @override
  String get microMethod => 'Técnica';

  @override
  String get microMethodSem => 'Microscopio electrónico de barrido (SEM)';

  @override
  String get microMethodOptical => 'Microscopio óptico';

  @override
  String get microPreparation => 'Preparación';

  @override
  String get microMatch => 'Correspondencia con FERROLAB';

  @override
  String get microFilterAll => 'Todas';

  @override
  String get matchExact => 'Misma condición';

  @override
  String get matchComparable => 'Condición comparable';

  @override
  String get matchIllustrative => 'Ejemplo del constituyente (otra muestra)';

  @override
  String get matchNone => 'Sin correspondencia';

  @override
  String microSpecimen(String s) {
    return 'Muestra real fotografiada: $s';
  }

  @override
  String microOriginalMag(String x) {
    return 'Aumento indicado por la fuente: $x× (en la imagen original)';
  }

  @override
  String microLibraryNote(String n) {
    return '$n micrografías reales con licencia libre verificada (Wikimedia Commons). Cada una indica la muestra real; filtra por constituyente.';
  }

  @override
  String get constSpheroidite => 'Cementita globular (esferoidita)';

  @override
  String get constNodules => 'Grafito nodular (esferoidal)';

  @override
  String get constAusferrite => 'Ausferrita';

  @override
  String get constProeutectoidCementite => 'Cementita proeutectoide';

  @override
  String get microMethodTem => 'Microscopio electrónico de transmisión (TEM)';

  @override
  String get resultsMicrographRefs => 'Micrografías citadas';

  @override
  String get mechYield => 'Límite de fluencia';

  @override
  String get mechTensile => 'Resistencia a tracción';

  @override
  String get mechTensileMin =>
      'Resistencia mínima a tracción (norma, colada sin tratar)';

  @override
  String grainAstm(String g) {
    return 'G ASTM $g';
  }

  @override
  String grainAustenite(String d) {
    return 'Grano austenítico previo: $d µm (intercepto lineal medio)';
  }

  @override
  String grainFerrite(String d, String g) {
    return 'Grano ferrítico: $d µm · G ASTM $g';
  }

  @override
  String get grainExtrapolated =>
      'Calculado por extrapolación: el modelo de Lee y Lee se ajustó entre 850 y 1200 °C y hasta 3 h.';

  @override
  String get grainMeasureToggle => 'Medir tamaño de grano';

  @override
  String get grainMeasureTitle => 'Medición por intercepto lineal (ASTM E112)';

  @override
  String grainMeasureBody(String lines, String length, String n) {
    return 'Sobre la imagen se trazan $lines líneas de ensayo con una longitud total de $length µm. Se cuentan $n cruces con límites de grano.';
  }

  @override
  String grainMeasureResult(String l, String g) {
    return 'ℓ̄ = $l µm → G medido = $g';
  }

  @override
  String grainMeasureModel(String g, String kind) {
    return 'G calculado por el modelo: $g ($kind)';
  }

  @override
  String get grainKindAustenite => 'grano austenítico previo';

  @override
  String get grainKindFerrite => 'grano ferrítico';

  @override
  String get grainKindAssumed => 'supuesto';

  @override
  String get grainMeasureNote =>
      'Cada cruce de una línea con un límite de grano es una intersección. ℓ̄ = longitud total ÷ intersecciones; G = −6,644·log10(ℓ̄ en mm) − 3,288. La pequeña diferencia con el modelo es normal: la imagen se genera por área media y la norma advierte que área e intercepto no dan exactamente el mismo G.';

  @override
  String get sourceModel => 'Referencia del modelo usado en el cálculo';

  @override
  String get factOtherSpecimen => 'Valor publicado de otra muestra';

  @override
  String microRelatedCount(String n) {
    return '$n micrografías reales de los constituyentes de tu resultado, con autor y licencia: ábrelas en el microscopio.';
  }

  @override
  String get learnResearch => 'Artículos';

  @override
  String get learnResearchNote =>
      'Resúmenes de artículos científicos e informes de ACCESO LIBRE, con su cita completa (autores, año, revista y DOI). Abre el enlace para leer el texto original.';

  @override
  String get learnCitation => 'Cita';

  @override
  String get sourceStandard =>
      'Norma ASTM (texto oficial en ASTM International)';

  @override
  String get resultsArticles =>
      'Artículos científicos que respaldan este resultado';

  @override
  String get resultsArticlesNote =>
      'Artículos de acceso libre sobre este material y tratamiento. Toca uno para leer la ficha completa.';

  @override
  String get learnTreatmentArticles => 'Artículos sobre este tratamiento';

  @override
  String get pointCountToggle => 'Contar fases (ASTM E562)';

  @override
  String get pointCountTitle => 'Conteo sistemático de puntos (ASTM E562)';

  @override
  String pointCountBody(String n, String grains) {
    return 'Se superpone una cuadrícula de $n puntos (cruces amarillas) que toca $grains granos, y se cuenta cuántos caen sobre cada constituyente: la fracción de puntos estima la fracción de volumen.';
  }

  @override
  String pointCountRow(String name, String measured, String ci, String model) {
    return '$name: medido $measured ± $ci · calculado $model';
  }

  @override
  String get pointCountNote =>
      '± es el intervalo del 95 %: como los puntos de un mismo grano no son independientes, se calcula con el número de granos tocados, 1,96·√(p(1−p)/granos). Con granos grandes se tocan pocos y el intervalo se ensancha: por eso en el laboratorio se cuentan varios campos. Un constituyente minoritario (uno o dos granos) puede quedar fuera del campo. La imagen se genera para que su área coincida con el porcentaje calculado.';

  @override
  String get learnLever => 'Regla de la palanca';

  @override
  String get learnMs => 'Ms y Mf';

  @override
  String get learnTtt => 'Ejercicios TTT';

  @override
  String get learnLeverIntro =>
      'La regla de la palanca da la fracción en masa de cada fase en una región de dos fases. Se traza la línea de enlace (horizontal) a la temperatura de trabajo entre las dos fases y W(fase) = brazo opuesto / longitud total; por ejemplo W(perlita) = (C0 − Cα) / (C0,76 − Cα). Datos del diagrama Fe–Fe3C usados por el simulador: eutectoide 0,76 % C a 727 °C, ferrita 0,022 % C, cementita 6,70 % C.';

  @override
  String get learnLeverInputs => 'Datos del acero';

  @override
  String learnLeverCarbon(String c) {
    return 'Carbono: $c % C';
  }

  @override
  String get learnLeverInter => 'Calcular entre A1 y A3 (ferrita + austenita)';

  @override
  String get learnLeverInterHint =>
      'Con la línea A3 de Grange (1961), la misma del simulador.';

  @override
  String get learnLeverInterHyper =>
      'Solo para aceros hipoeutectoides (C < 0,76 %): para C ≥ 0,76 % haría falta la línea Acm, que el simulador no tiene con fuente.';

  @override
  String learnLeverTemp(String t) {
    return 'Temperatura: $t °C';
  }

  @override
  String get learnLeverResult => 'Resultado paso a paso';

  @override
  String get learnRegionFerrite =>
      'C ≤ 0,022 %: todo es ferrita, no hay dos fases (no se aplica la palanca).';

  @override
  String get learnRegionHypo =>
      'Acero hipoeutectoide (C < 0,76 %). Justo por debajo de 727 °C, en equilibrio (enfriamiento muy lento):';

  @override
  String get learnRegionHyper =>
      'Acero hipereutectoide (C > 0,76 %). Justo por debajo de 727 °C, en equilibrio (enfriamiento muy lento):';

  @override
  String get learnRegionInter =>
      'Región intercrítica ferrita + austenita: la línea de enlace va de la ferrita (0,022 % C) a la austenita, cuyo carbono está sobre la línea A3.';

  @override
  String learnRegionAustenite(String a3) {
    return 'Por encima de A3 = $a3 °C: 100 % austenita. No hay dos fases, así que no se aplica la palanca.';
  }

  @override
  String get learnRegionNoAcm =>
      'Por encima de 727 °C este acero está en austenita o austenita + cementita según la línea Acm; el simulador no tiene esa línea con fuente, así que no calcula esta palanca.';

  @override
  String get learnStepPhases =>
      '1) Fases: ferrita (0,022 % C) y cementita (6,70 % C)';

  @override
  String get learnStepConstituents =>
      '2) Constituyentes: ferrita proeutectoide (0,022 % C) y perlita (0,76 % C)';

  @override
  String get learnStepHyper =>
      '2) Constituyentes: perlita (0,76 % C) y cementita proeutectoide (6,70 % C)';

  @override
  String get learnStepTie => 'Línea de enlace a la temperatura elegida';

  @override
  String learnStepRemainder(String name, String pct) {
    return 'El resto es $name: $pct.';
  }

  @override
  String get learnLeverPhases => 'Fases (justo bajo 727 °C)';

  @override
  String learnLeverPhasesAt(String t) {
    return 'Fases a $t °C';
  }

  @override
  String get learnLeverConstituents => 'Constituyentes';

  @override
  String get learnLeverSource =>
      'Fuentes: diagrama Fe–Fe3C (Callister, Materials Science and Engineering), línea A3 de Grange (1961). Son fracciones de equilibrio: un enfriamiento rápido da otros resultados (ver diagramas TTT/CCT).';

  @override
  String get learnMsIntro =>
      'Ms es la temperatura a la que empieza a formarse martensita al templar; Mf, a la que termina. FERROLAB calcula Ms con la fórmula de Andrews (1965) y el avance de la martensita con Koistinen–Marburger (1959): f = 1 − exp(−0,011·(Ms − T)). Como esa curva nunca llega exactamente al 100 %, Mf se toma como la temperatura del 99 %.';

  @override
  String get learnMsComposition => 'Composición (% en masa)';

  @override
  String get learnMsPresetNote =>
      'Los materiales cargan su composición nominal (centro del rango AISI).';

  @override
  String learnMsQuench(String t) {
    return 'Temperatura final del temple: $t °C';
  }

  @override
  String get learnMsResult => 'Resultado paso a paso';

  @override
  String get learnMsSteps =>
      'Andrews (1965): Ms = 539 − 423 C − 30,4 Mn − 17,7 Ni − 12,1 Cr − 7,5 Mo − 7,5 Si + 10 Co';

  @override
  String get learnMsBase => 'Término constante';

  @override
  String get learnMsKm => 'Koistinen–Marburger (α = 0,011 °C⁻¹)';

  @override
  String get learnMsM50 => 'M50 = Ms − ln 2 / α (50 % martensita)';

  @override
  String get learnMsM90 => 'M90 = Ms − ln 10 / α (90 %)';

  @override
  String get learnMsMf => 'Mf = Ms − ln 100 / α (99 %)';

  @override
  String get learnMsMfBelow =>
      'Mf queda por debajo de la temperatura ambiente: tras templar a 20 °C queda algo de austenita retenida.';

  @override
  String learnMsAtQuench(String t, String m, String ra) {
    return 'Templando hasta $t °C: $m de martensita y $ra de austenita retenida (de la austenita que llegó a Ms sin transformarse).';
  }

  @override
  String learnMsAboveMs(String t) {
    return 'A $t °C todavía no se ha llegado a Ms: no se forma martensita.';
  }

  @override
  String get learnMsSource =>
      'Fuentes: K. W. Andrews (1965), J. Iron Steel Inst. 203:721; D. P. Koistinen y R. E. Marburger (1959), Acta Metall. 7:59. Son fórmulas empíricas para aceros de baja aleación; el simulador usa exactamente las mismas.';

  @override
  String get learnTttIntro =>
      'Practica la lectura de diagramas TTT. Cada ejercicio usa el diagrama calculado del material y su respuesta la calcula el modelo cinético del simulador. Pulsa «Nuevos ejercicios» para practicar con otros casos.';

  @override
  String get learnTttNew => 'Nuevos ejercicios';

  @override
  String get learnTttDiagram => 'Diagrama TTT';

  @override
  String get learnTttNote =>
      'TTT: tiempo para empezar (1 %) y terminar (99 %) cada transformación a temperatura constante. La línea gruesa es el ejercicio marcado con el ojo: enfriamiento instantáneo hasta T, mantenimiento y temple.';

  @override
  String get learnTttPath => 'Ejercicio';

  @override
  String learnTttAxes(String g) {
    return 'Eje x: tiempo a temperatura constante (s, escala logarítmica). Eje y: temperatura (°C). Modelo de Li et al. (1998), composición nominal y G ASTM $g (supuesto).';
  }

  @override
  String learnTttScore(int right, int answered, int total) {
    return 'Aciertos: $right de $answered respondidas ($total ejercicios)';
  }

  @override
  String learnTttQHold(String t, String hold) {
    return 'La probeta austenizada se lleva sin transformarse a $t °C, se mantiene $hold y se templa en agua hasta 20 °C. ¿Qué microestructura se obtiene?';
  }

  @override
  String learnTttQStart(String t) {
    return 'Según el diagrama, ¿cuánto tarda en empezar la perlita (curva Ps) a $t °C?';
  }

  @override
  String get learnTttQNose =>
      '¿A qué temperatura está la nariz de la curva de inicio de la perlita (Ps)?';

  @override
  String get learnTttQMs =>
      '¿Por debajo de qué temperatura empieza a formarse martensita?';

  @override
  String get learnTttShow => 'Ver en el diagrama';

  @override
  String get learnTttRight => '¡Correcto!';

  @override
  String get learnTttWrong => 'No es correcto.';

  @override
  String learnTttAHold(
    String t,
    String times,
    String hold,
    String fractions,
    String ms,
  ) {
    return 'A $t °C las curvas dan: $times. Tras $hold el modelo calcula: $fractions. La austenita que queda se vuelve martensita al templar por debajo de Ms = $ms °C. Se nombran los constituyentes de 5 % o más.';
  }

  @override
  String learnTttAStart(String t, String time) {
    return 'Se lee sobre la curva Ps a $t °C: $time.';
  }

  @override
  String learnTttANose(String time, String t) {
    return 'La nariz es el punto de menor tiempo de la curva Ps: $time a $t °C. Para evitar la perlita hay que enfriar más rápido que eso al pasar por esa zona.';
  }

  @override
  String learnTttAMs(String ms, String bs, String ae1) {
    return 'Ms = $ms °C (Andrews). Las otras opciones son líneas distintas del diagrama: Bs = $bs °C (inicio de bainita) y Ae1 = $ae1 °C (eutectoide).';
  }

  @override
  String get modelCriticalNote =>
      'Ae1 y Ae3 son temperaturas de equilibrio (Grange 1961); Bs sale del modelo de Li y Ms de Andrews. Al calentar a velocidad real, la austenita empieza y termina de formarse algo más arriba (Ac1, Ac3), tanto más cuanto más rápido se calienta.';

  @override
  String get resultsComputedLead =>
      'Lo que calculó el modelo (centro de la probeta de referencia):';

  @override
  String get resultsProtocolSays =>
      'Lo que indica la fuente del protocolo (en sus propias condiciones)';

  @override
  String resultsComputedHardness(Object center) {
    return 'Dureza ≈ $center';
  }

  @override
  String resultsComputedHardness2(Object center, Object surface) {
    return 'Dureza ≈ $center en el centro y ≈ $surface en la superficie';
  }

  @override
  String get factSources => 'Fuentes';

  @override
  String get paramsFixErrors =>
      'Corrige los valores marcados en rojo para continuar: un valor inválido no se cambia por otro sin avisarte.';

  @override
  String get compatOutOfRange => 'Fuera del rango del protocolo';

  @override
  String get resultsShareLink => 'Copiar enlace';

  @override
  String get resultsLinkCopied =>
      'Enlace copiado: al abrirlo se repite esta simulación.';

  @override
  String get shareInvalid => 'El enlace no es válido o está incompleto.';

  @override
  String get shareLoading => 'Cargando la simulación compartida…';

  @override
  String get compareStatus => 'Estado';

  @override
  String get compareCompat => 'Compatibilidad';

  @override
  String get comparePoints => 'puntos %';

  @override
  String get compareNoDiff =>
      'Ninguna cifra calculada cambia entre A y B (o una de las dos no tiene cifras: mira las filas con —).';

  @override
  String get pTemperTemp => 'Temperatura de revenido';

  @override
  String get pTemperHold => 'Tiempo de revenido';

  @override
  String get lpLimitationsOne => '1 aviso agrupado por causa';

  @override
  String get adminUnreviewedTag => 'sin revisar';
}
