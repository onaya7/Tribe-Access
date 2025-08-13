// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get onboardingTitle => 'Encontro com Amigos, Redescubra sua Cidade.';

  @override
  String get continueWithEmail => 'Continuar com Email';

  @override
  String get continueWithApple => 'Continuar com Apple';

  @override
  String get continueWithGoogle => 'Continuar com Google';

  @override
  String get termsAndPrivacy =>
      'Ao tocar em Continuar, você concorda com nossos Termos e Política de Privacidade';

  @override
  String get googleAuthError =>
      'Ocorreu um erro durante a autenticação com o Google.';

  @override
  String get googleAuthSuccess => 'Autenticação do Google foi bem-sucedida.';

  @override
  String get appleAuthError =>
      'Ocorreu um erro durante a autenticação com a Apple.';

  @override
  String get appleAuthSuccess => 'A autenticação com a Apple foi bem-sucedida.';

  @override
  String get enterCode => 'Digite o Código';

  @override
  String get signInDescription => 'Entre ou cadastre-se com seu email.';

  @override
  String enterCodeDescription(String email) {
    return 'Digite o código de verificação que enviamos para o seu email: $email';
  }

  @override
  String get emailAddress => 'Endereço de Email';

  @override
  String get enter6DigitCode => 'Digite o código de 6 dígitos';

  @override
  String get next => 'Próximo';

  @override
  String get submit => 'Enviar';

  @override
  String get emailSentSuccess => 'Email enviado com sucesso';

  @override
  String get welcomeToTribe => 'Bem-vindo ao Tribe';

  @override
  String get errorOccurred => 'Ocorreu um erro';

  @override
  String get fullName => 'Nome Completo';

  @override
  String get fullNameHint => 'Qual é o seu nome?';

  @override
  String get fullNameDesc => 'Um texto amigável aqui';

  @override
  String get phoneNumberHint => 'Número de Telefone';

  @override
  String get phoneNumberDesc => 'Digite seu número de telefone';

  @override
  String enterCodePhoneDesc(String phone) {
    return 'Digite o código de verificação que enviamos para o seu telefone: $phone';
  }

  @override
  String get birthday => 'Aniversário';

  @override
  String get birthdayHint => 'Quando você comemora seu aniversário?';

  @override
  String get birthdayDesc => 'Um texto amigável aqui';

  @override
  String get about => 'Biografia Curta';

  @override
  String get aboutHint => 'Fale sobre você';

  @override
  String get aboutDesc =>
      'Um texto amigável aqui que explica por que precisamos desta informação';

  @override
  String get nextButton => 'Próximo';

  @override
  String get errorToast => 'Ocorreu um erro';

  @override
  String get successToast => 'Operação bem-sucedida';

  @override
  String get toastPhoneError => 'Erro ao atualizar o número de telefone.';

  @override
  String get toastPhoneSuccess => 'Número de telefone atualizado com sucesso.';

  @override
  String get verifyPhoneError => 'Erro ao verificar o telefone.';

  @override
  String get verifyPhoneSuccess => 'Telefone verificado com sucesso.';

  @override
  String get verifyEmailError =>
      'Erro ao verificar o endereço de email, código inválido.';

  @override
  String get registerUserError => 'Ocorreu um erro ao registrar o usuário.';

  @override
  String get saveUserSuccess => 'Informações do usuário salvas com sucesso.';

  @override
  String get navigateToTopics => 'Navegando para tópicos...';

  @override
  String get interestsTitle => 'Uma última coisa...\nO que te interessa?';

  @override
  String get interestsDesc =>
      'Selecione pelo menos 3 tópicos que lhe interessam, para que possamos recomendar os melhores eventos para você!';

  @override
  String get updateIntrestErrror => 'Erro ao atualizar interesses.';

  @override
  String get updateIntrestSuccess => 'Interesses atualizados com sucesso.';

  @override
  String get selected => 'Selecionado';

  @override
  String welcomeTitle(String firstname) {
    return 'Olá $firstname!\nEstá pronto para redescobrir sua cidade?';
  }

  @override
  String get home => 'Início';

  @override
  String get radar => 'Radar';

  @override
  String get yourEvents => 'Seus Eventos';

  @override
  String get profile => 'Perfil';

  @override
  String get editProfile => 'Editar Perfil';

  @override
  String get preference => 'Preferências & Interesses';

  @override
  String get preferredinterests => 'Interesses Preferidos';

  @override
  String get notifications => 'Notificações';

  @override
  String get language => 'Idioma';

  @override
  String get accountsettings => 'Configurações da Conta';

  @override
  String get dataprivacysettings => 'Configurações de Dados e Privacidade';

  @override
  String get accountdeletion => 'Exclusão da Conta';

  @override
  String get legalpolicies => 'Legislação & Políticas';

  @override
  String get termsofservice => 'Termos de Serviço';

  @override
  String get privacypolicy => 'Política de Privacidade';

  @override
  String get neweventnearyou => 'Novos eventos perto de você';

  @override
  String get eventsbasedonyourinterests =>
      'Eventos Baseados em Seus Interesses';

  @override
  String get remainderforattendingevents =>
      'Lembretes para Participar de Eventos';

  @override
  String get exclusiveoffersdiscounts => 'Ofertas Exclusivas & Descontos';

  @override
  String get appupdatesannouncement => 'Atualizações do App & Anúncios';

  @override
  String get usesystemlang => 'Usar Idioma do Sistema';

  @override
  String get selectlang => 'Selecionar Idioma';

  @override
  String get english => 'Inglês';

  @override
  String get spanish => 'Espanhol';

  @override
  String get savechanges => 'Salvar Alterações';

  @override
  String get dataprivacy => 'Dados & Privacidade';

  @override
  String get shareanonymizeddata =>
      'Compartilhar Dados Anonimizados para Análise';

  @override
  String get blockedaccounts => 'Contas Bloqueadas';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get hiking => 'Caminhada';

  @override
  String get biking => 'Ciclismo';

  @override
  String get dancing => 'Dança';

  @override
  String get cafe => 'Café';

  @override
  String get bar => 'Bar';

  @override
  String get movies => 'Filmes';

  @override
  String get activity => 'Atividade';

  @override
  String get dining => 'Jantar';

  @override
  String get florist => 'Floricultura';

  @override
  String get grocery => 'Mercearia';

  @override
  String get hospital => 'Hospital';

  @override
  String get laundry => 'Lavanderia';

  @override
  String get library => 'Biblioteca';

  @override
  String get mall => 'Shopping';

  @override
  String get profilepicture => 'Foto de Perfil';

  @override
  String get removephoto => 'Remover Foto';

  @override
  String get changephoto => 'Alterar Foto';

  @override
  String get uploadaphoto => 'Carregar uma Foto';

  @override
  String get bio => 'Biografia';

  @override
  String get email => 'Email';

  @override
  String get change => 'Alterar';

  @override
  String get savingchanges => 'Salvando Alterações';

  @override
  String get updateuserphotoerror =>
      'Erro ao atualizar foto do usuário, tente novamente.';

  @override
  String get deleteuserphotoerror =>
      'Erro ao deletar foto do usuário, tente novamente.';

  @override
  String get updateuserphotosuccess =>
      'Foto do usuário atualizada com sucesso.';

  @override
  String get updateusererror => 'Erro ao atualizar usuário, tente novamente.';

  @override
  String get updateusersuccess => 'Usuário atualizado com sucesso.';

  @override
  String get uploadphoto => 'Carregar Foto';

  @override
  String get fromdevice => 'Do Dispositivo';

  @override
  String get opencamera => 'Abrir Câmera';

  @override
  String get updateemailaddress => 'Atualizar Endereço de Email';

  @override
  String get updateemailaddressdesc =>
      'Digite seu novo endereço de email. Enviaremos um código de verificação.';

  @override
  String get updateemaillabelhint => 'Digite o novo endereço de email';

  @override
  String get confirm => 'Confirmar';

  @override
  String get updateuseremailerror =>
      'Erro ao atualizar o endereço de email, tente novamente.';

  @override
  String get verifyemailaddress => 'Verifique seu endereço de email';

  @override
  String verifyemailaddressdesc(String email) {
    return 'Digite o código de verificação que enviamos para o seu email: $email';
  }

  @override
  String get updatephonenumber => 'Atualizar número de telefone';

  @override
  String get updatephonenumberdesc =>
      'Digite seu novo número de telefone. Enviaremos um código de verificação.';

  @override
  String get updatephonenumberlabelhint => 'Digite o novo número de telefone';

  @override
  String get updateuserphoneerror =>
      'Erro ao atualizar o número de telefone, tente novamente.';

  @override
  String get verifyphonenumber => 'Verifique seu número de telefone';

  @override
  String verifyphonenumberdesc(String phone) {
    return 'Digite o código de verificação que enviamos para $phone';
  }

  @override
  String get verifyphoneerror =>
      'Erro ao verificar número de telefone, código inválido.';

  @override
  String get updateLanguagePreferenceError =>
      'Erro ao atualizar preferência de idioma.';

  @override
  String get updateLanguagePreferenceSuccess =>
      'Preferência de idioma atualizada com sucesso.';

  @override
  String get savingYourPreferences => 'Salvando suas preferências';

  @override
  String get pleaseWait => 'Por favor, aguarde...';

  @override
  String get updateSharePrivateDataError =>
      'Erro ao atualizar preferências de privacidade de dados';

  @override
  String get updateSharePrivateDataSuccess =>
      'Preferências de privacidade de dados atualizadas com sucesso';

  @override
  String get accountDeletionHeader1 =>
      'Lamentamos vê-lo partir! Ao excluir sua conta, você removerá permanentemente todos os seus dados pessoais do nosso sistema, incluindo:';

  @override
  String get accountDeletionDetails =>
      '• Suas informações de perfil\n• Histórico de eventos e RSVPs\n• Preferências e configurações salvas\n• Qualquer informação de pagamento (se armazenada)';

  @override
  String get accountDeletionHeader2 => 'Uma vez que sua conta seja excluída:';

  @override
  String get accountDeletionDetails2 =>
      '• Você não terá mais acesso ao seu histórico de eventos ou preferências salvas.\n• Qualquer registro em eventos futuros será cancelado.\n• Esta ação é irreversível. Você precisará criar uma nova conta para usar o aplicativo novamente.';

  @override
  String get accountDeletionHeader3 =>
      'Você tem certeza de que deseja deletar sua conta?';

  @override
  String get continuebtn => 'Continuar';

  @override
  String toconfirmDelete(String delete) {
    return 'Para confirmar, digite \'$delete\' para excluir permanentemente sua conta.';
  }

  @override
  String get deleteAccountError => 'Erro ao excluir a conta, tente novamente.';

  @override
  String get deleteMyAccount => 'EXCLUIR MINHA CONTA';

  @override
  String get cancel => 'CANCELAR';

  @override
  String get delete => 'Excluir';

  @override
  String get logout => 'Sair';

  @override
  String get internetError => 'Erro de conexão com a internet';

  @override
  String get explore => 'Explorar';

  @override
  String get happeningnow => 'Acontecendo Agora';

  @override
  String get djs => 'DJs';

  @override
  String get concerts => 'Concertos';

  @override
  String get getEventError => 'Falha ao obter eventos';

  @override
  String get all => 'Todos';

  @override
  String get attending => 'Participando';

  @override
  String get saved => 'Salvo';

  @override
  String get noEvent => 'Você não tem eventos no momento';

  @override
  String get noEventDesc => 'Volte mais tarde para novos eventos';

  @override
  String get noEventArround => 'Não há eventos ao seu redor';

  @override
  String get noEventRightNow => 'Não há eventos agora';

  @override
  String get search => 'Pesquisar';

  @override
  String get attend => 'Participar';

  @override
  String get moreInfo => 'Mais Informações';

  @override
  String get save => 'Salvar';

  @override
  String get eventInfo => 'Informações do Evento';

  @override
  String get host => 'Organizador';

  @override
  String get location => 'Localização';

  @override
  String get reportAnIssue => 'Reportar um Problema';

  @override
  String get orderSummary => 'Resumo do Pedido';

  @override
  String get checkout => 'Finalizar Compra';

  @override
  String get subTotal => 'Subtotal';

  @override
  String get fees => 'Taxas';

  @override
  String get total => 'Total';

  @override
  String get iAccept => 'Eu aceito os';

  @override
  String get termsOfService => 'Termos de Serviço do TRIBE';

  @override
  String get pay => 'Pagar';

  @override
  String get orPaywithCard => 'Ou pague com cartão';

  @override
  String get proceedToPayment => 'Prosseguir para Pagamento';

  @override
  String get orderComplete => 'Pedido Concluído';

  @override
  String get orderCompleteDesc1 =>
      'Seu pedido foi concluído com sucesso. Abaixo estão os detalhes';

  @override
  String get orderCompleteDesc2 =>
      'Um email de confirmação foi enviado para você. Você também pode encontrar essas informações na aba Seus Eventos.';

  @override
  String get gotoYourEvents => 'Ir para Seus Eventos';

  @override
  String get seeAllTickets => 'Ver Todos os Ingressos';

  @override
  String get trySearchingForEvents => 'Tente pesquisar por eventos';

  @override
  String get refresh => 'Atualizar';

  @override
  String get noNotificationsYet => 'Nenhuma notificação ainda';

  @override
  String get youHaveNoTicketPurchased =>
      'Você ainda não comprou nenhum ingresso.';

  @override
  String get dateText => 'Data';

  @override
  String get locationText => 'Localização';

  @override
  String get priceRangeText => 'Faixa de preço';

  @override
  String get nearMeText => 'Perto de mim';

  @override
  String get customText => 'Personalizado';

  @override
  String get searchRadiusText => 'Raio de busca';

  @override
  String get applyFiltersText => 'Aplicar filtros';
}
