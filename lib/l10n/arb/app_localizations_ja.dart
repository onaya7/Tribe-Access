// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get onboardingTitle => '友達と遊ぶ、街を再発見する。';

  @override
  String get continueWithEmail => 'メールアドレスで続ける';

  @override
  String get continueWithApple => 'Appleで続ける';

  @override
  String get continueWithGoogle => 'Googleで続ける';

  @override
  String get termsAndPrivacy => '「続ける」をタップすると、利用規約およびプライバシーポリシーに同意したことになります';

  @override
  String get googleAuthError => 'Google認証中にエラーが発生しました。';

  @override
  String get googleAuthSuccess => 'Google認証に成功しました。';

  @override
  String get appleAuthError => 'Apple認証中にエラーが発生しました。';

  @override
  String get appleAuthSuccess => 'Apple認証に成功しました。';

  @override
  String get enterCode => 'コードを入力';

  @override
  String get signInDescription => 'メールアドレスでサインインまたはサインアップしてください。';

  @override
  String enterCodeDescription(String email) {
    return 'メールに送信された確認コードを入力してください: $email';
  }

  @override
  String get emailAddress => 'メールアドレス';

  @override
  String get enter6DigitCode => '6桁のコードを入力';

  @override
  String get next => '次へ';

  @override
  String get submit => '送信';

  @override
  String get emailSentSuccess => 'メールが正常に送信されました';

  @override
  String get welcomeToTribe => 'Tribeへようこそ';

  @override
  String get errorOccurred => 'エラーが発生しました';

  @override
  String get fullName => 'フルネーム';

  @override
  String get fullNameHint => 'お名前は？';

  @override
  String get fullNameDesc => 'フレンドリーなテキスト';

  @override
  String get phoneNumberHint => '電話番号';

  @override
  String get phoneNumberDesc => '電話番号を入力してください';

  @override
  String enterCodePhoneDesc(String phone) {
    return '電話に送信された確認コードを入力してください: $phone';
  }

  @override
  String get birthday => '誕生日';

  @override
  String get birthdayHint => 'いつ誕生日を祝いますか？';

  @override
  String get birthdayDesc => 'フレンドリーなテキスト';

  @override
  String get about => '簡単な自己紹介';

  @override
  String get aboutHint => '自分について教えてください';

  @override
  String get aboutDesc => 'なぜこの情報が必要かを説明するフレンドリーなテキスト';

  @override
  String get nextButton => '次へ';

  @override
  String get errorToast => 'エラーが発生しました';

  @override
  String get successToast => '操作が成功しました';

  @override
  String get toastPhoneError => '電話番号の更新エラー';

  @override
  String get toastPhoneSuccess => '電話番号が正常に更新されました';

  @override
  String get verifyPhoneError => '電話番号の検証エラー';

  @override
  String get verifyPhoneSuccess => '電話番号が正常に検証されました';

  @override
  String get verifyEmailError => 'メールアドレス検証エラー、無効なコード';

  @override
  String get registerUserError => 'ユーザー登録時のエラー';

  @override
  String get saveUserSuccess => 'ユーザー情報が正常に保存されました';

  @override
  String get navigateToTopics => 'トピックページに移動中...';

  @override
  String get interestsTitle => '最後に1つ…\n何に興味がありますか？';

  @override
  String get interestsDesc => '最適なイベントをお勧めできるように、少なくとも3つのトピックを選択してください！';

  @override
  String get updateIntrestErrror => '興味関心の更新エラー。';

  @override
  String get updateIntrestSuccess => '興味関心が正常に更新されました。';

  @override
  String get selected => '選択済み';

  @override
  String welcomeTitle(String firstname) {
    return 'こんにちは$firstnameさん！ \n街を再発見する準備はできましたか？';
  }

  @override
  String get home => 'ホーム';

  @override
  String get radar => 'レーダー';

  @override
  String get yourEvents => 'あなたのイベント';

  @override
  String get profile => 'プロファイル';

  @override
  String get editProfile => 'プロファイル編集';

  @override
  String get preference => '設定と興味';

  @override
  String get preferredinterests => '優先する興味';

  @override
  String get notifications => '通知';

  @override
  String get language => '言語';

  @override
  String get accountsettings => 'アカウント設定';

  @override
  String get dataprivacysettings => 'データとプライバシーの設定';

  @override
  String get accountdeletion => 'アカウント削除';

  @override
  String get legalpolicies => '法的ポリシー';

  @override
  String get termsofservice => '利用規約';

  @override
  String get privacypolicy => 'プライバシーポリシー';

  @override
  String get neweventnearyou => '近くの新しいイベント';

  @override
  String get eventsbasedonyourinterests => 'あなたの興味に基づいたイベント';

  @override
  String get remainderforattendingevents => 'イベント参加のリマインダー';

  @override
  String get exclusiveoffersdiscounts => '限定オファーと割引';

  @override
  String get appupdatesannouncement => 'アプリ更新とお知らせ';

  @override
  String get usesystemlang => 'システム言語を使用';

  @override
  String get selectlang => '言語選択';

  @override
  String get english => '英語';

  @override
  String get spanish => 'スペイン語';

  @override
  String get savechanges => '変更を保存';

  @override
  String get dataprivacy => 'データとプライバシー';

  @override
  String get shareanonymizeddata => '分析のため匿名データを共有';

  @override
  String get blockedaccounts => 'ブロックされたアカウント';

  @override
  String get unblock => 'ブロック解除';

  @override
  String get hiking => 'ハイキング';

  @override
  String get biking => 'バイキング';

  @override
  String get dancing => 'ダンス';

  @override
  String get cafe => 'カフェ';

  @override
  String get bar => 'バー';

  @override
  String get movies => '映画';

  @override
  String get activity => 'アクティビティ';

  @override
  String get dining => 'ダイニング';

  @override
  String get florist => '花屋';

  @override
  String get grocery => '食料品店';

  @override
  String get hospital => '病院';

  @override
  String get laundry => 'ランドリー';

  @override
  String get library => '図書館';

  @override
  String get mall => 'モール';

  @override
  String get profilepicture => 'プロフィール写真';

  @override
  String get removephoto => '写真を削除';

  @override
  String get changephoto => '写真を変更';

  @override
  String get uploadaphoto => '写真をアップロード';

  @override
  String get bio => 'バイオ';

  @override
  String get email => 'メール';

  @override
  String get change => '変更';

  @override
  String get savingchanges => '変更を保存中';

  @override
  String get updateuserphotoerror => 'ユーザー写真の更新エラーです。もう一度お試しください。';

  @override
  String get deleteuserphotoerror => 'ユーザー写真の削除エラーです。もう一度お試しください。';

  @override
  String get updateuserphotosuccess => 'ユーザー写真が正常に更新されました。';

  @override
  String get updateusererror => 'ユーザーの更新エラーです。もう一度お試しください。';

  @override
  String get updateusersuccess => 'ユーザーが正常に更新されました。';

  @override
  String get uploadphoto => '写真をアップロード';

  @override
  String get fromdevice => 'デバイスから';

  @override
  String get opencamera => 'カメラを開く';

  @override
  String get updateemailaddress => 'メールアドレスを更新';

  @override
  String get updateemailaddressdesc => '新しいメールアドレスを入力してください。確認コードを送信します。';

  @override
  String get updateemaillabelhint => '新しいメールアドレスを入力';

  @override
  String get confirm => '確認';

  @override
  String get updateuseremailerror => 'メールアドレスの更新エラーです。もう一度お試しください。';

  @override
  String get verifyemailaddress => 'メールアドレスを確認';

  @override
  String verifyemailaddressdesc(String email) {
    return 'メールに送信された確���コードを入力してください: $email';
  }

  @override
  String get updatephonenumber => '電話番号を更新';

  @override
  String get updatephonenumberdesc => '新しい電話番号を入力してください。確認コードを送信します。';

  @override
  String get updatephonenumberlabelhint => '新しい電話番号を入力';

  @override
  String get updateuserphoneerror => '電話番号の更新エラーです。もう一度お試しください。';

  @override
  String get verifyphonenumber => '電話番号を確認';

  @override
  String verifyphonenumberdesc(String phone) {
    return '電話に送信された確認コードを入力してください: $phone';
  }

  @override
  String get verifyphoneerror => '電話番号の検証エラー、無効なコードです。';

  @override
  String get updateLanguagePreferenceError => '言語設定の更新エラーです。';

  @override
  String get updateLanguagePreferenceSuccess => '言語設定が正常に更新されました。';

  @override
  String get savingYourPreferences => '設定を保存中';

  @override
  String get pleaseWait => 'お待ちください...';

  @override
  String get updateSharePrivateDataError => 'データプライバシー設定の更新エラーです';

  @override
  String get updateSharePrivateDataSuccess => 'データプライバシー設定が正常に更新されました';

  @override
  String get accountDeletionHeader1 =>
      '退会いただくのは残念です！ アカウントを削除すると、次のすべての個人データがシステムから完全に削除されます:';

  @override
  String get accountDeletionDetails =>
      '• あなたのプロファイル情報\n• イベント履歴とRSVP\n• 保存された設定と設定\n• 保存された支払い情報（存在する場合）';

  @override
  String get accountDeletionHeader2 => 'アカウントが削除されると:';

  @override
  String get accountDeletionDetails2 =>
      '• イベント履歴や保存された設定にアクセスできなくなります。\n• 予定されていたイベント登録はすべてキャンセルされます。\n• このアクションは取り消し不可能です。 アプリを再度使用するには新しいアカウントを作成する必要があります。';

  @override
  String get accountDeletionHeader3 => '本当にアカウントを削除しますか？';

  @override
  String get continuebtn => '続ける';

  @override
  String toconfirmDelete(String delete) {
    return '削除を確認するには、\'$delete\'と入力してアカウントを永久に削除してください。';
  }

  @override
  String get deleteAccountError => 'アカウントの削除エラーです。もう一度お試しください。';

  @override
  String get deleteMyAccount => 'アカウントを削除';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get logout => 'ログアウト';

  @override
  String get internetError => 'インターネット接続エラー';

  @override
  String get explore => '探検する';

  @override
  String get happeningnow => '今起こっている';

  @override
  String get djs => 'DJ';

  @override
  String get concerts => 'コンサート';

  @override
  String get getEventError => 'イベントの取得に失敗しました';

  @override
  String get all => 'すべて';

  @override
  String get attending => '参加中';

  @override
  String get saved => '保存済み';

  @override
  String get noEvent => '現在イベントはありません';

  @override
  String get noEventDesc => '新しいイベントを後で確認してください';

  @override
  String get noEventArround => '周りにイベント��ありません';

  @override
  String get noEventRightNow => '現在イベントはありません';

  @override
  String get search => '検索';

  @override
  String get attend => '参加する';

  @override
  String get moreInfo => '詳細情報';

  @override
  String get save => '保存';

  @override
  String get eventInfo => 'イベント情報';

  @override
  String get host => '主催者';

  @override
  String get location => '場所';

  @override
  String get reportAnIssue => '問題を報告';

  @override
  String get orderSummary => '注文概要';

  @override
  String get checkout => 'チェックアウト';

  @override
  String get subTotal => '小計';

  @override
  String get fees => '手数料';

  @override
  String get total => '合計';

  @override
  String get iAccept => '私は以下を承諾します';

  @override
  String get termsOfService => 'TRIBEの利用規約';

  @override
  String get pay => '支払う';

  @override
  String get orPaywithCard => 'またはカードで支払う';

  @override
  String get proceedToPayment => '支払いに進む';

  @override
  String get orderComplete => '注文完了';

  @override
  String get orderCompleteDesc1 => '注文が正常に完了しました。以下は詳細です';

  @override
  String get orderCompleteDesc2 => '確認メールが送信されました。この情報はあなたのイベントタブでも確認できます。';

  @override
  String get gotoYourEvents => 'あなたのイベントに移動';

  @override
  String get seeAllTickets => 'すべてのチケットを見る';

  @override
  String get trySearchingForEvents => 'イベントを検索してみてください';

  @override
  String get refresh => '更新';

  @override
  String get noNotificationsYet => 'まだ通知はありません';

  @override
  String get youHaveNoTicketPurchased => 'まだチケットを購入していません。';

  @override
  String get dateText => '日付';

  @override
  String get locationText => '場所';

  @override
  String get priceRangeText => '価格帯';

  @override
  String get nearMeText => '近くの';

  @override
  String get customText => 'カスタム';

  @override
  String get searchRadiusText => '検索範囲';

  @override
  String get applyFiltersText => 'フィルターを適用';
}
