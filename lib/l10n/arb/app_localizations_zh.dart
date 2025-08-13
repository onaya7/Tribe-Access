// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get onboardingTitle => '与朋友一起闲逛，重新发现你的城市。';

  @override
  String get continueWithEmail => '继续使用电子邮件';

  @override
  String get continueWithApple => '继续使用苹果';

  @override
  String get continueWithGoogle => '继续使用谷歌';

  @override
  String get termsAndPrivacy => '点击继续，即表示您同意我们的条款和隐私政策';

  @override
  String get googleAuthError => '谷歌认证过程中发生错误。';

  @override
  String get googleAuthSuccess => '谷歌认证成功。';

  @override
  String get appleAuthError => '苹果认证过程中发生错误。';

  @override
  String get appleAuthSuccess => '苹果认证成功。';

  @override
  String get enterCode => '输入代码';

  @override
  String get signInDescription => '使用您的电子邮件登录或注册。';

  @override
  String enterCodeDescription(String email) {
    return '请输入我们发送到您电子邮件的验证码：$email';
  }

  @override
  String get emailAddress => '电子邮件地址';

  @override
  String get enter6DigitCode => '输入6位数验证码';

  @override
  String get next => '下一步';

  @override
  String get submit => '提交';

  @override
  String get emailSentSuccess => '电子邮件发送成功';

  @override
  String get welcomeToTribe => '欢迎加入Tribe';

  @override
  String get errorOccurred => '发生错误';

  @override
  String get fullName => '全名';

  @override
  String get fullNameHint => '您的姓名是？';

  @override
  String get fullNameDesc => '这里是友好的文本';

  @override
  String get phoneNumberHint => '电话号码';

  @override
  String get phoneNumberDesc => '请输入您的电话号码';

  @override
  String enterCodePhoneDesc(String phone) {
    return '请输入我们发送到您电话的验证码：$phone';
  }

  @override
  String get birthday => '生日';

  @override
  String get birthdayHint => '您何时庆祝您的生日？';

  @override
  String get birthdayDesc => '这里是友好的文本';

  @override
  String get about => '简短的自我介绍';

  @override
  String get aboutHint => '向人们介绍一下自己';

  @override
  String get aboutDesc => '这里是解释我们为什么需要此信息的友好文本';

  @override
  String get nextButton => '下一步';

  @override
  String get errorToast => '发生错误';

  @override
  String get successToast => '操作成功';

  @override
  String get toastPhoneError => '更新电话号码时出错。';

  @override
  String get toastPhoneSuccess => '电话号码更新成功。';

  @override
  String get verifyPhoneError => '电话验证错误。';

  @override
  String get verifyPhoneSuccess => '电话验证成功。';

  @override
  String get verifyEmailError => '验证电子邮件地址错误，无效的验证码。';

  @override
  String get registerUserError => '注册用户时发生错误。';

  @override
  String get saveUserSuccess => '用户信息保存成功。';

  @override
  String get navigateToTopics => '正在导航到话题...';

  @override
  String get interestsTitle => '最后一��事…\n您感兴趣的是什么？';

  @override
  String get interestsDesc => '请选择至少3个您感兴趣的话题，这样我们才能为您推荐最佳活动！';

  @override
  String get updateIntrestErrror => '更新兴趣时出错。';

  @override
  String get updateIntrestSuccess => '兴趣更新成功。';

  @override
  String get selected => '已选择';

  @override
  String welcomeTitle(String firstname) {
    return '嘿 $firstname!\n你准备好重新发现你的城市了吗？';
  }

  @override
  String get home => '首页';

  @override
  String get radar => '雷达';

  @override
  String get yourEvents => '你的活动';

  @override
  String get profile => '个人资料';

  @override
  String get editProfile => '编辑资料';

  @override
  String get preference => '偏好与兴趣';

  @override
  String get preferredinterests => '首选兴趣';

  @override
  String get notifications => '通知';

  @override
  String get language => '语言';

  @override
  String get accountsettings => '账户设置';

  @override
  String get dataprivacysettings => '数据与隐私设置';

  @override
  String get accountdeletion => '账户删除';

  @override
  String get legalpolicies => '法律与政策';

  @override
  String get termsofservice => '服务条款';

  @override
  String get privacypolicy => '隐私政策';

  @override
  String get neweventnearyou => '您附近的新活动';

  @override
  String get eventsbasedonyourinterests => '基于您兴趣的活动';

  @override
  String get remainderforattendingevents => '参加活动的提醒';

  @override
  String get exclusiveoffersdiscounts => '专属优惠与折扣';

  @override
  String get appupdatesannouncement => '应用更新与公告';

  @override
  String get usesystemlang => '使用系统语言';

  @override
  String get selectlang => '选择语言';

  @override
  String get english => '英语';

  @override
  String get spanish => '西班牙语';

  @override
  String get savechanges => '保存更改';

  @override
  String get dataprivacy => '数据与隐私';

  @override
  String get shareanonymizeddata => '共享匿名数据以进行分析';

  @override
  String get blockedaccounts => '已屏蔽账户';

  @override
  String get unblock => '解除屏蔽';

  @override
  String get hiking => '徒步';

  @override
  String get biking => '骑行';

  @override
  String get dancing => '跳舞';

  @override
  String get cafe => '咖啡馆';

  @override
  String get bar => '酒吧';

  @override
  String get movies => '电影';

  @override
  String get activity => '活动';

  @override
  String get dining => '用餐';

  @override
  String get florist => '花店';

  @override
  String get grocery => '杂货店';

  @override
  String get hospital => '医院';

  @override
  String get laundry => '洗衣店';

  @override
  String get library => '图书馆';

  @override
  String get mall => '购物中心';

  @override
  String get profilepicture => '个人照片';

  @override
  String get removephoto => '移除照片';

  @override
  String get changephoto => '更换照片';

  @override
  String get uploadaphoto => '上传照片';

  @override
  String get bio => '简介';

  @override
  String get email => '电子邮件';

  @override
  String get change => '更改';

  @override
  String get savingchanges => '正在保存更改';

  @override
  String get updateuserphotoerror => '更新用户照片时出错，请再试一次。';

  @override
  String get deleteuserphotoerror => '删除用户照片时出错，请再试一次。';

  @override
  String get updateuserphotosuccess => '用户照片更新成功。';

  @override
  String get updateusererror => '更新用户时出错，请再试一次。';

  @override
  String get updateusersuccess => '用户更新成功。';

  @override
  String get uploadphoto => '上传照片';

  @override
  String get fromdevice => '从设备';

  @override
  String get opencamera => '打开相机';

  @override
  String get updateemailaddress => '更新电子邮件地址';

  @override
  String get updateemailaddressdesc => '输入您的新电子邮件地址。我们会向您发送验证代码。';

  @override
  String get updateemaillabelhint => '输入���的电子邮件地址';

  @override
  String get confirm => '确认';

  @override
  String get updateuseremailerror => '更新电子邮件地址时出错，请再试一次。';

  @override
  String get verifyemailaddress => '验证您的电子邮件地址';

  @override
  String verifyemailaddressdesc(String email) {
    return '输入我们发送到您电子邮件的验证码：$email';
  }

  @override
  String get updatephonenumber => '更新电话号码';

  @override
  String get updatephonenumberdesc => '输入您的新电话号码。我们会向您发送验证代码。';

  @override
  String get updatephonenumberlabelhint => '输入新的电话号码';

  @override
  String get updateuserphoneerror => '更新电话号码时出错，请再试一次。';

  @override
  String get verifyphonenumber => '验证您的电话号码';

  @override
  String verifyphonenumberdesc(String phone) {
    return '输入我们发送到 $phone 的验证码';
  }

  @override
  String get verifyphoneerror => '验证电话号码时出错，无效的验证码。';

  @override
  String get updateLanguagePreferenceError => '更新语言偏好时出错。';

  @override
  String get updateLanguagePreferenceSuccess => '语言偏好更新成功。';

  @override
  String get savingYourPreferences => '正在保存您的偏好设置';

  @override
  String get pleaseWait => '请等待...';

  @override
  String get updateSharePrivateDataError => '更新数据隐私偏好时出错';

  @override
  String get updateSharePrivateDataSuccess => '数据隐私偏好更新成功';

  @override
  String get accountDeletionHeader1 =>
      '很遗憾看到您离开！通过删除您的账户，您将永久删除我们系统中的所有个人数据，包括：';

  @override
  String get accountDeletionDetails =>
      '• 您的个人资料\n• 活动历史和RSVPs\n• 保存的偏好和设置\n• 任何存储的付款信息（如果存储）';

  @override
  String get accountDeletionHeader2 => '一旦您的账户被删除：';

  @override
  String get accountDeletionDetails2 =>
      '• 您将无法访问您的活动历史或保存的偏好。\n• 任何即将到来的活动注册都将被取消。\n• 此操作是不可逆转的。您需要创建新账户才能再次使用应用。';

  @override
  String get accountDeletionHeader3 => '您确定要删除您的账户吗？';

  @override
  String get continuebtn => '继续';

  @override
  String toconfirmDelete(String delete) {
    return '要确认，请输入 \'$delete\' 以永久删除您的账户。';
  }

  @override
  String get deleteAccountError => '删除账户���出错，请再试一次。';

  @override
  String get deleteMyAccount => '删除我的账户';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get logout => '登出';

  @override
  String get internetError => '网络连接错误';

  @override
  String get explore => '探索';

  @override
  String get happeningnow => '正在发生';

  @override
  String get djs => 'DJ';

  @override
  String get concerts => '音乐会';

  @override
  String get getEventError => '获取事件失败';

  @override
  String get all => '全部';

  @override
  String get attending => '参加';

  @override
  String get saved => '已保存';

  @override
  String get noEvent => '您目前没有活动';

  @override
  String get noEventDesc => '稍后查看新活动';

  @override
  String get noEventArround => '您周围没有活动';

  @override
  String get noEventRightNow => '现在没有活动';

  @override
  String get search => '搜索';

  @override
  String get attend => '参加';

  @override
  String get moreInfo => '更多信息';

  @override
  String get save => '保存';

  @override
  String get eventInfo => '活动信息';

  @override
  String get host => '主办方';

  @override
  String get location => '位置';

  @override
  String get reportAnIssue => '报告问题';

  @override
  String get orderSummary => '订单摘要';

  @override
  String get checkout => '结账';

  @override
  String get subTotal => '小计';

  @override
  String get fees => '费用';

  @override
  String get total => '总计';

  @override
  String get iAccept => '我接受';

  @override
  String get termsOfService => 'TRIBE服务条款';

  @override
  String get pay => '支付';

  @override
  String get orPaywithCard => '或使用卡支付';

  @override
  String get proceedToPayment => '继续支付';

  @override
  String get orderComplete => '订单完成';

  @override
  String get orderCompleteDesc1 => '您的订单已成功完成。以下是详细信息';

  @override
  String get orderCompleteDesc2 => '已向您发送了一封确认电子邮件。您也可以在“您的活动”选项卡中找到此信息';

  @override
  String get gotoYourEvents => '前往您的活动';

  @override
  String get seeAllTickets => '查看所有票券';

  @override
  String get trySearchingForEvents => '尝试搜索活动';

  @override
  String get refresh => '刷新';

  @override
  String get noNotificationsYet => '暂无通知';

  @override
  String get youHaveNoTicketPurchased => '您尚未购买任何票券。';

  @override
  String get dateText => '日期';

  @override
  String get locationText => '位置';

  @override
  String get priceRangeText => '价格范围';

  @override
  String get nearMeText => '在我附近';

  @override
  String get customText => '自定义';

  @override
  String get searchRadiusText => '搜索半径';

  @override
  String get applyFiltersText => '应用筛选';
}
