// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get onboardingTitle => 'Reúnete con amigos, redescubre tu ciudad.';

  @override
  String get continueWithEmail => 'Continuar con correo electrónico';

  @override
  String get continueWithApple => 'Continuar con Apple';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get termsAndPrivacy =>
      'Al tocar Continuar, aceptas nuestros Términos y Política de Privacidad';

  @override
  String get googleAuthError =>
      'Ocurrió un error durante la autenticación con Google.';

  @override
  String get googleAuthSuccess => 'La autenticación de Google fue exitosa.';

  @override
  String get appleAuthError =>
      'Ocurrió un error durante la autenticación con Apple.';

  @override
  String get appleAuthSuccess => 'La autenticación de Apple fue exitosa.';

  @override
  String get enterCode => 'Introducir código';

  @override
  String get signInDescription =>
      'Inicia sesión o regístrate con tu correo electrónico.';

  @override
  String enterCodeDescription(String email) {
    return 'Introduce el código de verificación que enviamos a tu correo: $email';
  }

  @override
  String get emailAddress => 'Dirección de correo electrónico';

  @override
  String get enter6DigitCode => 'Introduce un código de 6 dígitos';

  @override
  String get next => 'Siguiente';

  @override
  String get submit => 'Enviar';

  @override
  String get emailSentSuccess => 'Correo enviado exitosamente';

  @override
  String get welcomeToTribe => 'Bienvenido a Tribe';

  @override
  String get errorOccurred => 'Ocurrió un error';

  @override
  String get fullName => 'Nombre completo';

  @override
  String get fullNameHint => '¿Cuál es tu nombre?';

  @override
  String get fullNameDesc => 'Un texto amistoso aquí';

  @override
  String get phoneNumberHint => 'Número de teléfono';

  @override
  String get phoneNumberDesc => 'Introduce tu número de teléfono';

  @override
  String enterCodePhoneDesc(String phone) {
    return 'Introduce el código de verificación que enviamos a tu teléfono: $phone';
  }

  @override
  String get birthday => 'Cumpleaños';

  @override
  String get birthdayHint => '¿Cuándo celebras tu cumpleaños?';

  @override
  String get birthdayDesc => 'Un texto amistoso aquí';

  @override
  String get about => 'Biografía corta';

  @override
  String get aboutHint => 'Cuéntale a la gente sobre ti';

  @override
  String get aboutDesc =>
      'Un texto amistoso aquí que explica por qué necesitamos esta información';

  @override
  String get nextButton => 'Siguiente';

  @override
  String get errorToast => 'Ocurrió un error';

  @override
  String get successToast => 'Operación exitosa';

  @override
  String get toastPhoneError => 'Error al actualizar el número de teléfono.';

  @override
  String get toastPhoneSuccess =>
      'Número de teléfono actualizado exitosamente.';

  @override
  String get verifyPhoneError => 'Error al verificar el teléfono.';

  @override
  String get verifyPhoneSuccess => 'Teléfono verificado exitosamente.';

  @override
  String get verifyEmailError =>
      'Error al verificar: código de correo electrónico inválido.';

  @override
  String get registerUserError => 'Ocurrió un error al registrar al usuario.';

  @override
  String get saveUserSuccess =>
      'Información del usuario guardada exitosamente.';

  @override
  String get navigateToTopics => 'Navegando a los temas...';

  @override
  String get interestsTitle => 'Una última cosa...\n¿Qué te interesa?';

  @override
  String get interestsDesc =>
      'Selecciona al menos 3 temas que te interesen, ¡así podremos recomendarte los mejores eventos!';

  @override
  String get updateIntrestErrror => 'Error al actualizar los intereses.';

  @override
  String get updateIntrestSuccess => 'Intereses actualizados exitosamente.';

  @override
  String get selected => 'Seleccionado';

  @override
  String welcomeTitle(String firstname) {
    return '¡Hola $firstname! \n¿Estás listo para redescubrir tu ciudad?';
  }

  @override
  String get home => 'Inicio';

  @override
  String get radar => 'Radar';

  @override
  String get yourEvents => 'Tus Eventos';

  @override
  String get profile => 'Perfil';

  @override
  String get editProfile => 'Editar Perfil';

  @override
  String get preference => 'Preferencias e Intereses';

  @override
  String get preferredinterests => 'Intereses Preferidos';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get language => 'Idioma';

  @override
  String get accountsettings => 'Configuración de la Cuenta';

  @override
  String get dataprivacysettings => 'Configuración de Datos y Privacidad';

  @override
  String get accountdeletion => 'Eliminación de Cuenta';

  @override
  String get legalpolicies => 'Legal y Políticas';

  @override
  String get termsofservice => 'Términos de Servicio';

  @override
  String get privacypolicy => 'Política de Privacidad';

  @override
  String get neweventnearyou => 'Nuevos eventos cerca de ti';

  @override
  String get eventsbasedonyourinterests => 'Eventos basados en tus intereses';

  @override
  String get remainderforattendingevents =>
      'Recordatorios para asistir a eventos';

  @override
  String get exclusiveoffersdiscounts => 'Ofertas exclusivas y descuentos';

  @override
  String get appupdatesannouncement => 'Actualizaciones de la app y anuncios';

  @override
  String get usesystemlang => 'Usar idioma del sistema';

  @override
  String get selectlang => 'Seleccionar idioma';

  @override
  String get english => 'Inglés';

  @override
  String get spanish => 'Español';

  @override
  String get savechanges => 'Guardar Cambios';

  @override
  String get dataprivacy => 'Datos y Privacidad';

  @override
  String get shareanonymizeddata =>
      'Compartir Datos Anonimizados para Análisis';

  @override
  String get blockedaccounts => 'Cuentas Bloqueadas';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get hiking => 'Senderismo';

  @override
  String get biking => 'Ciclismo';

  @override
  String get dancing => 'Baile';

  @override
  String get cafe => 'Café';

  @override
  String get bar => 'Bar';

  @override
  String get movies => 'Películas';

  @override
  String get activity => 'Actividad';

  @override
  String get dining => 'Cenar';

  @override
  String get florist => 'Floristería';

  @override
  String get grocery => 'Supermercado';

  @override
  String get hospital => 'Hospital';

  @override
  String get laundry => 'Lavandería';

  @override
  String get library => 'Biblioteca';

  @override
  String get mall => 'Centro Comercial';

  @override
  String get profilepicture => 'Foto de Perfil';

  @override
  String get removephoto => 'Eliminar Foto';

  @override
  String get changephoto => 'Cambiar Foto';

  @override
  String get uploadaphoto => 'Subir una Foto';

  @override
  String get bio => 'Biografía';

  @override
  String get email => 'Correo Electrónico';

  @override
  String get change => 'Cambiar';

  @override
  String get savingchanges => 'Guardando Cambios';

  @override
  String get updateuserphotoerror =>
      'Error al actualizar la foto del usuario, por favor intente nuevamente.';

  @override
  String get deleteuserphotoerror =>
      'Error al eliminar la foto del usuario, por favor intente nuevamente.';

  @override
  String get updateuserphotosuccess =>
      'Foto del usuario actualizada con éxito.';

  @override
  String get updateusererror =>
      'Error al actualizar el usuario, por favor intente nuevamente.';

  @override
  String get updateusersuccess => 'Usuario actualizado con éxito.';

  @override
  String get uploadphoto => 'Subir Foto';

  @override
  String get fromdevice => 'Desde el Dispositivo';

  @override
  String get opencamera => 'Abrir Cámara';

  @override
  String get updateemailaddress => 'Actualizar Dirección de Correo Electrónico';

  @override
  String get updateemailaddressdesc =>
      'Ingrese su nueva dirección de correo electrónico. Le enviaremos un código de verificación.';

  @override
  String get updateemaillabelhint =>
      'Ingrese nueva dirección de correo electrónico';

  @override
  String get confirm => 'Confirmar';

  @override
  String get updateuseremailerror =>
      'Error al actualizar la dirección de correo electrónico, por favor intente nuevamente.';

  @override
  String get verifyemailaddress =>
      'Verificar tu dirección de correo electrónico';

  @override
  String verifyemailaddressdesc(String email) {
    return 'Ingrese el código de verificación que enviamos a su correo electrónico: $email';
  }

  @override
  String get updatephonenumber => 'Actualizar número de teléfono';

  @override
  String get updatephonenumberdesc =>
      'Ingrese su nuevo número de teléfono. Le enviaremos un código de verificación.';

  @override
  String get updatephonenumberlabelhint => 'Ingrese nuevo número de teléfono';

  @override
  String get updateuserphoneerror =>
      'Error al actualizar el número de teléfono, por favor intente nuevamente.';

  @override
  String get verifyphonenumber => 'Verificar tu número de teléfono';

  @override
  String verifyphonenumberdesc(String phone) {
    return 'Ingrese el código de verificación que enviamos a $phone';
  }

  @override
  String get verifyphoneerror =>
      'Error al verificar el número de teléfono, código inválido.';

  @override
  String get updateLanguagePreferenceError =>
      'Error al actualizar la preferencia de idioma.';

  @override
  String get updateLanguagePreferenceSuccess =>
      'Preferencia de idioma actualizada con éxito.';

  @override
  String get savingYourPreferences => 'Guardando tus preferencias';

  @override
  String get pleaseWait => 'Por favor espera ...';

  @override
  String get updateSharePrivateDataError =>
      'Error al actualizar las preferencias de privacidad de datos';

  @override
  String get updateSharePrivateDataSuccess =>
      'Preferencias de privacidad de datos actualizadas con éxito';

  @override
  String get accountDeletionHeader1 =>
      '¡Lamentamos verte ir! Al eliminar tu cuenta, eliminarás permanentemente todos tus datos personales de nuestro sistema, incluyendo:';

  @override
  String get accountDeletionDetails =>
      '• Tu información de perfil\n• Historial de eventos y RSVPs\n• Preferencias y configuraciones guardadas\n• Cualquier información de pago (si está almacenada)';

  @override
  String get accountDeletionHeader2 => 'Una vez que tu cuenta sea eliminada:';

  @override
  String get accountDeletionDetails2 =>
      '• Ya no tendrás acceso a tu historial de eventos o preferencias guardadas.\n• Cualquier registro de eventos futuros será cancelado.\n• Esta acción es irreversible. Necesitarás crear una nueva cuenta para usar la aplicación nuevamente.';

  @override
  String get accountDeletionHeader3 =>
      '¿Estás seguro de que deseas eliminar tu cuenta?';

  @override
  String get continuebtn => 'Continuar';

  @override
  String toconfirmDelete(String delete) {
    return 'Para confirmar, por favor escribe \'$delete\' para eliminar tu cuenta permanentemente.';
  }

  @override
  String get deleteAccountError =>
      'Error al eliminar la cuenta, por favor intente nuevamente.';

  @override
  String get deleteMyAccount => 'ELIMINAR MI CUENTA';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get delete => 'Eliminar';

  @override
  String get logout => 'Cerrar Sesión';

  @override
  String get internetError => 'Error de conexión a Internet';

  @override
  String get explore => 'Explorar';

  @override
  String get happeningnow => 'Ocurriendo ahora';

  @override
  String get djs => 'DJs';

  @override
  String get concerts => 'Conciertos';

  @override
  String get getEventError => 'Error al obtener eventos';

  @override
  String get all => 'Todos';

  @override
  String get attending => 'Asistiendo';

  @override
  String get saved => 'Guardado';

  @override
  String get noEvent => 'Actualmente no tienes eventos';

  @override
  String get noEventDesc => 'Vuelve más tarde para nuevos eventos';

  @override
  String get noEventArround => 'No hay eventos a tu alrededor';

  @override
  String get noEventRightNow => 'No hay eventos en este momento';

  @override
  String get search => 'Buscar';

  @override
  String get attend => 'Asistir';

  @override
  String get moreInfo => 'Más Información';

  @override
  String get save => 'Guardar';

  @override
  String get eventInfo => 'Información del Evento';

  @override
  String get host => 'Anfitrión';

  @override
  String get location => 'Ubicación';

  @override
  String get reportAnIssue => 'Reportar un Problema';

  @override
  String get orderSummary => 'Resumen del Pedido';

  @override
  String get checkout => 'Pago';

  @override
  String get subTotal => 'Subtotal';

  @override
  String get fees => 'Tarifas';

  @override
  String get total => 'Total';

  @override
  String get iAccept => 'Acepto los';

  @override
  String get termsOfService => 'Términos de Servicio de TRIBE';

  @override
  String get pay => 'Pagar';

  @override
  String get orPaywithCard => 'O pagar con tarjeta';

  @override
  String get proceedToPayment => 'Proceder al Pago';

  @override
  String get orderComplete => 'Pedido Completado';

  @override
  String get orderCompleteDesc1 =>
      'Tu pedido se ha completado con éxito. A continuación se muestran los detalles';

  @override
  String get orderCompleteDesc2 =>
      'Se te ha enviado un correo de confirmación. También puedes encontrar esta información en la pestaña Tus Eventos.';

  @override
  String get gotoYourEvents => 'Ir a Tus Eventos';

  @override
  String get seeAllTickets => 'Ver Todos los Boletos';

  @override
  String get trySearchingForEvents => 'Intenta buscar eventos';

  @override
  String get refresh => 'Actualizar';

  @override
  String get noNotificationsYet => 'No hay notificaciones aún';

  @override
  String get youHaveNoTicketPurchased => 'No has comprado ningún boleto aún.';

  @override
  String get dateText => 'Fecha';

  @override
  String get locationText => 'Ubicación';

  @override
  String get priceRangeText => 'Rango de precios';

  @override
  String get nearMeText => 'Cerca de mí';

  @override
  String get customText => 'Personalizado';

  @override
  String get searchRadiusText => 'Radio de búsqueda';

  @override
  String get applyFiltersText => 'Aplicar filtros';
}
