// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'بنود';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navClients => 'العملاء';

  @override
  String get navProjects => 'المشاريع';

  @override
  String get navProviders => 'المزودون';

  @override
  String get navMorePersonal => 'أنت';

  @override
  String get navMoreOffice => 'المكتب';

  @override
  String get navModulesSection => 'الوحدات';

  @override
  String get accountSwitchLongPressHint => 'اضغط مطولاً لاختيار الحساب';

  @override
  String get notificationsInboxTitle => 'لا توجد إشعارات بعد';

  @override
  String get notificationsInboxDescription =>
      'ستظهر التنبيهات والتحديثات هنا عند توفرها.';

  @override
  String get notificationsScreenTitle => 'الإشعارات';

  @override
  String get notificationsMarkAllRead => 'تعليم الكل كمقروء';

  @override
  String get notificationsMarkAllReadDone => 'تم تعليم كل الإشعارات كمقروءة';

  @override
  String get navDirectory => 'الدليل';

  @override
  String get directoryTitle => 'الموردين والصنايعية';

  @override
  String get navItems => 'البنود';

  @override
  String get projectDetailTabProviders => 'الموردين';

  @override
  String get projectDetailTabPhotos => 'الصور';

  @override
  String get projectDetailProvidersSegmentAll => 'الكل';

  @override
  String get projectDetailProvidersSegmentSuppliers => 'موردين';

  @override
  String get projectDetailProvidersSegmentCraftsmen => 'صنايعية';

  @override
  String get projectDetailNewVoucher => 'سند جديد';

  @override
  String get projectDetailUploadPhotos => 'رفع صور';

  @override
  String get projectDetailPhotosEmptyTitle => 'مفيش صور لسه';

  @override
  String get projectDetailPhotosEmptyDescription =>
      'صور المشروع هتظهر هنا. اضغط «رفع صور» للإضافة من الكاميرا أو المعرض.';

  @override
  String get projectPhotosStageAll => 'كل المراحل';

  @override
  String get projectPhotosItemAll => 'كل البنود';

  @override
  String get projectPhotosFilterStage => 'المرحلة';

  @override
  String get projectPhotoStageBefore => 'قبل';

  @override
  String get projectPhotoStageDuring => 'أثناء';

  @override
  String get projectPhotoStageAfter => 'بعد';

  @override
  String get projectPhotosStageNone => 'بدون مرحلة';

  @override
  String get projectPhotosStageLabel => 'المرحلة (اختياري)';

  @override
  String get projectPhotosPickItemLabel => 'البند';

  @override
  String get projectPhotosPickItemHint => 'اختار البند';

  @override
  String get projectPhotosSectionTitle => 'الصور';

  @override
  String get projectPhotosAttachSourceTitle => 'إرفاق صور';

  @override
  String get projectPhotosAttachUploadPrompt => 'اضغط لإرفاق صور';

  @override
  String get projectPhotosAttachCameraSubtitle => 'التقط صورة';

  @override
  String get projectPhotosSubmitUpload => 'رفع الصور';

  @override
  String get projectPhotoUploadDiscardTitle => 'تجاهل رفع الصور؟';

  @override
  String get projectPhotoUploadDiscardDescription =>
      'توجد صور لم تُرفع بعد. هل تريد الخروج دون رفع؟';

  @override
  String get projectPhotosStartUpload => 'اختار الصور';

  @override
  String get projectPhotosUploadFailed => 'الرفع فشل. جرّب تاني.';

  @override
  String projectPhotosSelectedCount(String count) {
    return '$count محدد';
  }

  @override
  String get projectPhotosShareSoon => 'المشاركة قريبًا';

  @override
  String get projectPhotosDeleteConfirm => 'تحذف الصور المحددة؟';

  @override
  String get projectPhotoReceiptBadge => 'إيصال';

  @override
  String projectPhotosQuota(String used, String cap) {
    return '$used / $cap صورة على الحساب';
  }

  @override
  String get projectPhotosNoPermissionTitle => 'مفيش صلاحية';

  @override
  String get projectPhotosNoPermissionDescription =>
      'معندكش صلاحية عرض صور المشروع في المكتب ده.';

  @override
  String get projectPhotoDelete => 'حذف الصورة';

  @override
  String get subscriptionLimitPhotoLibraryTitle => 'وصلت لحد صور المكتبة';

  @override
  String subscriptionLimitPhotoLibraryMessage(String limit) {
    return 'الحد الأقصى: $limit';
  }

  @override
  String get navAdd => 'جديد';

  @override
  String get menuTitle => 'القائمة';

  @override
  String get accountScopePersonal => 'شخصي';

  @override
  String get accountScopeOffice => 'مكتب';

  @override
  String get accountSwitchTitle => 'اختر الحساب';

  @override
  String get accountSwitchMenu => 'تبديل الحساب';

  @override
  String get officeOpenDashboard => 'افتح الداشبورد';

  @override
  String get officeReadOnlyBanner =>
      'هذا المكتب للعرض فقط. يمكنك الاطلاع على البيانات وتصدير كشف الحساب، لكن لا يمكن إضافة أو تعديل الحركات.';

  @override
  String get officeReadOnlyActionBlocked =>
      'هذا المكتب للعرض فقط — لا يمكن تنفيذ هذا الإجراء.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsThemeSection => 'المظهر';

  @override
  String get settingsLanguageSection => 'اللغة';

  @override
  String get settingsThemeSystem => 'النظام';

  @override
  String get settingsThemeLight => 'فاتح';

  @override
  String get settingsThemeDark => 'داكن';

  @override
  String get settingsLanguageArabic => 'العربية';

  @override
  String get settingsLanguageEnglish => 'English';

  @override
  String get settingsPersistenceUnavailable =>
      'تعذر حفظ الإعدادات على الجهاز — ستعود القيم الافتراضية بعد إعادة التشغيل.';

  @override
  String get received => 'وارد';

  @override
  String get spent => 'صادر';

  @override
  String get remaining => 'المتبقي';

  @override
  String get activeClients => 'عملاء نشطون';

  @override
  String get activeProjects => 'مشاريع نشطة';

  @override
  String get homeAppName => 'بنود';

  @override
  String get homeGreetingMorning => 'صباح الخير';

  @override
  String get homeGreetingEvening => 'مساء الخير';

  @override
  String get userProfileTitle => 'الملف الشخصي';

  @override
  String craftsmanLinkedClientsMeta(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عميل مرتبط',
      many: '$count عميلًا مرتبطًا',
      few: '$count عملاء مرتبطين',
      two: 'عميلان مرتبطان',
      one: 'عميل واحد مرتبط',
      zero: 'لا عملاء مرتبطين',
    );
    return '$_temp0';
  }

  @override
  String get homeSubtitle => 'حسابات التشطيب ببساطة';

  @override
  String get homeTotalsCaption => 'للعملاء الناشطين فقط · منذ بداية كل مشروع';

  @override
  String get homeSupplierSpendSection => 'مصروفات الخامات للموردين';

  @override
  String get homeSupplierSpendMeta => 'للعملاء الناشطين فقط';

  @override
  String get homeRemainingLabel => 'المتبقي في العهد الناشطة';

  @override
  String get homeNoActiveClientsTitle => 'مفيش عملاء نشطين';

  @override
  String get homeNoActiveClientsDescription =>
      'أضف عميل من تبويب العملاء عشان تبدأ المتابعة.';

  @override
  String get homeNoActiveProjectsTitle => 'مفيش مشاريع نشطة';

  @override
  String get homeNoActiveProjectsDescription =>
      'أضف مشروع من تبويب المشاريع عشان تبدأ المتابعة.';

  @override
  String get homeLoadErrorTitle => 'تعذر تحميل الرئيسية';

  @override
  String get clientsLoadErrorTitle => 'تعذر تحميل العملاء';

  @override
  String get projectsLoadErrorTitle => 'تعذر تحميل المشاريع';

  @override
  String get clientDetailLoadErrorTitle => 'تعذر تحميل العميل';

  @override
  String get providersLoadErrorTitle => 'تعذر تحميل الدليل';

  @override
  String get settingsLoadErrorTitle => 'تعذر تحميل الإعدادات';

  @override
  String get clientMovementsLoadErrorTitle => 'تعذر تحميل الحركات';

  @override
  String get movementsSearchHint => 'بحث في الملاحظات';

  @override
  String get movementsFilterSort => 'ترتيب';

  @override
  String get movementsFilterItem => 'البند';

  @override
  String get movementsFilterType => 'النوع';

  @override
  String get movementsFilterDate => 'التاريخ';

  @override
  String get movementsSortNewest => 'الأحدث';

  @override
  String get movementsSortOldest => 'الأقدم';

  @override
  String get movementsFilterAllItems => 'كل البنود';

  @override
  String get movementsClearFilters => 'مسح الفلاتر';

  @override
  String get movementsClearFilter => 'مسح';

  @override
  String get movementsDateFrom => 'من';

  @override
  String get movementsDateTo => 'إلى';

  @override
  String movementsDateRangeSummary(String from, String to) {
    return '$from — $to';
  }

  @override
  String get homeNoSupplierSpendTitle => 'مفيش مصروف خامات لسه';

  @override
  String get homeNoSupplierSpendDescription =>
      'مصروفات الخامات من الموردين للعملاء الناشطين هتظهر هنا بعد ما تسجّل صرف خامات.';

  @override
  String get homeCraftsmenSection => 'صنايعية بآخر أعمال';

  @override
  String get homeNoCraftsmenTitle => 'مفيش مدفوعات عمالة حديثة';

  @override
  String get homeNoCraftsmenDescription =>
      'مدفوعات العمالة للعملاء الناشطين هتظهر هنا بعد تسجيل صرف عمالة.';

  @override
  String get deleteMovementTitle => 'حذف الحركة دي؟';

  @override
  String get deleteMovementBody => 'لا يمكن التراجع. الأرصدة والكشوف هتتحدّث.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get statusLoading => 'جاري التحميل';

  @override
  String get addClient => 'إضافة عميل';

  @override
  String get clientName => 'اسم العميل';

  @override
  String get clientNameRequired => 'أدخل اسم العميل';

  @override
  String get clientNameHint => 'مثال: برج الشمال';

  @override
  String get pickFromContacts => 'اختيار من جهات الاتصال';

  @override
  String get contactsPermissionDeniedBody =>
      'يلزم الوصول لجهات الاتصال لاستيراد الاسم ورقم الهاتف.';

  @override
  String get contactsPermissionRestrictedBody =>
      'الوصول لجهات الاتصال مقيّد على هذا الجهاز.';

  @override
  String get contactsPermissionSettingsTitle => 'السماح بالوصول لجهات الاتصال';

  @override
  String get contactsPermissionSettingsBody =>
      'افتح الإعدادات للسماح بالوصول، ثم أعد المحاولة.';

  @override
  String get contactsPermissionOpenSettings => 'فتح الإعدادات';

  @override
  String get contactPickFailed =>
      'تعذّر فتح جهات الاتصال. يمكنك الإدخال يدوياً.';

  @override
  String get contactPickChoosePhone => 'اختر رقم التليفون';

  @override
  String get phoneOptional => 'التليفون (اختياري)';

  @override
  String get clientPhoneHint => '01XXXXXXXXX';

  @override
  String get whatsapp => 'واتساب';

  @override
  String get receive => 'استلام';

  @override
  String get spend => 'صرف';

  @override
  String get cash => 'كاش';

  @override
  String get transfer => 'تحويل';

  @override
  String get materials => 'خامات';

  @override
  String get labor => 'مصنعية';

  @override
  String get amount => 'المبلغ';

  @override
  String get date => 'التاريخ';

  @override
  String get descriptionOptional => 'وصف (اختياري)';

  @override
  String get item => 'البند';

  @override
  String get supplier => 'مورد';

  @override
  String get craftsman => 'صنايعي';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String seeAllWithCount(int count) {
    return 'عرض الكل ($count)';
  }

  @override
  String get movements => 'الحركات';

  @override
  String get whatsappLaunchFailed => 'تعذّر فتح واتساب';

  @override
  String get whatsappInvalidPhone => 'رقم الهاتف ده مش صالح لفتح واتساب';

  @override
  String get engineerFee => 'نسبة الإشراف (معلومات)';

  @override
  String get paid => 'مدفوع';

  @override
  String get craftsmen => 'صنايعية';

  @override
  String get assignCraftsmen => 'تحديد الصنايعية';

  @override
  String get assignSuppliers => 'ربط الموردين';

  @override
  String get clientDetailNoSuppliers => 'مفيش موردين مربوطين';

  @override
  String get clientDetailSuppliersEmptyDescription =>
      'اربط موردين بالعميل ده علشان تتابع المواد والاتفاقيات.';

  @override
  String get homeSuppliersSection => 'الموردين';

  @override
  String get homeNoSuppliersTitle => 'مفيش موردين نشطين';

  @override
  String get homeNoSuppliersDescription =>
      'أضف موردين من الدليل أو اربطهم بعميل.';

  @override
  String get clientDetailNoCraftsmen => 'مفيش صنايعية على المشروع ده لسه';

  @override
  String get clientDetailNoItemSpend => 'مفيش صرف بنود مسجّل لسه';

  @override
  String get clientDetailNoMovements => 'مفيش حركات لسه';

  @override
  String get clientDetailCraftsmenEmptyDescription =>
      'اختار الصنايعية من دليلك العام لربطهم بهذا المشروع.';

  @override
  String get engineerEstimatedProfitTitle => 'نسبة الإشراف';

  @override
  String get engineerFeeNoRate => 'بدون نسبة';

  @override
  String engineerFeePercentCaption(String percent) {
    return '$percent من المصروف';
  }

  @override
  String get engineerFeeInternalOnly => 'داخلي فقط';

  @override
  String get engineerFeeUndefined => 'غير محدد';

  @override
  String get engineerFeeSheetTitle => 'نسبة الإشراف';

  @override
  String get engineerFeePercentFieldLabel => 'نسبة الإشراف';

  @override
  String get engineerFeePercentPlaceholder => 'غير محددة';

  @override
  String get engineerFeeSheetCaption =>
      'تُحسب من إجمالي المصروف لمتابعتك فقط، ولا تُخصم من العهدة ولا تظهر للعميل في كشف الحساب أو ملف PDF. اتركها فارغة لإيقاف الاحتساب.';

  @override
  String get engineerFeePercentInvalid =>
      'أدخل نسبة من 0 إلى 100 أو اتركها فارغة';

  @override
  String get clientReceiveMovementDetail => 'دفعة من العميل';

  @override
  String get clientDetailUnspecifiedItem => 'بند غير محدد';

  @override
  String get clientDetailNoDescription => 'بدون وصف';

  @override
  String get archiveClientTitle => 'أرشفة العميل؟';

  @override
  String archiveClientDescription(String name) {
    return 'أرشفة $name؟ العملية نهائية — العميل المؤرشف للقراءة فقط.';
  }

  @override
  String get archiveProjectTitle => 'أرشفة المشروع؟';

  @override
  String archiveProjectDescription(String name) {
    return 'أرشفة $name؟ المشروع للقراءة فقط ومش هيظهر في إجماليات النشطين.';
  }

  @override
  String get toastProjectArchived => 'اتأرشف المشروع.';

  @override
  String get projectDeleteTitle => 'حذف المشروع؟';

  @override
  String projectDeleteDescription(String name) {
    return 'حذف $name؟ كل السندات بتاعة المشروع هتتمسح نهائيًا.';
  }

  @override
  String get toastProjectDeleted => 'اتمسح المشروع.';

  @override
  String get projectDeleteOfficeOnly =>
      'حذف المشروع محتاج مسار API من السيرفر.';

  @override
  String get toastProviderDeleted => 'اتشال من الدليل.';

  @override
  String get clientsSearchHint => 'ابحث بالاسم أو الهاتف';

  @override
  String get amountUnavailable => '—';

  @override
  String get clientDuplicateNameTitle => 'اسم عميل مكرر';

  @override
  String get clientDuplicateNameDescription => 'يوجد عميل بنفس الاسم. متابعة؟';

  @override
  String get clientDuplicateNameConfirm => 'متابعة';

  @override
  String get clientDuplicatePhoneError => 'رقم الهاتف مستخدم لعميل آخر.';

  @override
  String get clientDeleteTitle => 'حذف العميل؟';

  @override
  String clientDeleteDescription(String name) {
    return 'حذف $name؟ كل الإيصالات والمصروفات الخاصة بهذا العميل ستُحذف نهائيًا.';
  }

  @override
  String get clientDeleteHasActivityTitle => 'العميل عليه حركات';

  @override
  String get clientDeleteHasActivityDescription =>
      'هذا العميل مرتبط بمعاملات أو روابط. أرشفه للاحتفاظ بالسجل.';

  @override
  String get clientDeleteArchiveInstead => 'أرشفة بدلًا من ذلك';

  @override
  String get clientArchivedBadge => 'مؤرشف';

  @override
  String get clientLedgerNotOnlineTitle => 'العهدة غير متصلة بعد';

  @override
  String get clientLedgerNotOnlineDescription =>
      'الحركات والأرصدة ستظهر هنا عند تفعيل العهدة أونلاين.';

  @override
  String get craftsmanAgreedAmount => 'المتفق عليه';

  @override
  String get suppliers => 'موردين';

  @override
  String get statement => 'كشف حساب';

  @override
  String get period => 'الفترة';

  @override
  String get openingBalance => 'رصيد أول المدة';

  @override
  String get closingBalance => 'رصيد آخر المدة';

  @override
  String get sharePdf => 'مشاركة PDF';

  @override
  String get createNew => 'إنشاء جديد';

  @override
  String get archive => 'أرشفة';

  @override
  String get clientsFilterAll => 'الكل';

  @override
  String get clientsFilterActive => 'نشط';

  @override
  String get clientsFilterArchived => 'مؤرشف';

  @override
  String get clientsNoArchivedTitle => 'لا يوجد عملاء مؤرشفون';

  @override
  String get clientsNoArchivedDescription =>
      'العملاء المؤرشفون يظهرون هنا بعد أرشفة العهدة.';

  @override
  String get clientsNoClientsTitle => 'لا يوجد عملاء بعد';

  @override
  String get edit => 'تعديل';

  @override
  String get delete => 'حذف';

  @override
  String get voucherAmountRequired => 'أدخل مبلغًا أكبر من صفر';

  @override
  String get voucherSelectClient => 'اختر العميل';

  @override
  String get voucherSelectItem => 'اختر البند';

  @override
  String get voucherDiscardTitle => 'تجاهل السند؟';

  @override
  String get voucherDiscardDescription =>
      'توجد تغييرات لم تُحفظ. هل تريد الخروج دون حفظ؟';

  @override
  String get discard => 'تجاهل';

  @override
  String get voucherProviderLinkedBadge => 'مرتبط';

  @override
  String get voucherLinkAgreementAmountOptional => 'مبلغ الاتفاق (اختياري)';

  @override
  String get voucherSelectCraftsman => 'اختر الصنايعي';

  @override
  String get voucherPickerSearchHint => 'بحث';

  @override
  String get voucherPickerNoResults => 'لا توجد نتائج';

  @override
  String get voucherPickerEmptyTitle => 'لا يوجد شيء بعد';

  @override
  String get voucherReceiptPhoto => 'صورة إيصال';

  @override
  String get voucherAttachCamera => 'الكاميرا';

  @override
  String get voucherAttachGallery => 'المعرض';

  @override
  String get voucherAttachCameraSubtitle => 'التقط صورة للإيصال';

  @override
  String get voucherAttachGallerySubtitle => 'اختر من صورك';

  @override
  String get voucherAttachUploadPrompt => 'اضغط لإرفاق صورة للإيصال';

  @override
  String get voucherAttachSourceTitle => 'إرفاق إيصال';

  @override
  String get voucherReceiptCameraDenied =>
      'تم رفض الوصول إلى الكاميرا. يمكنك تفعيله من الإعدادات لتصوير الإيصالات.';

  @override
  String get voucherReceiptCameraRestricted =>
      'الوصول إلى الكاميرا مقيّد على هذا الجهاز.';

  @override
  String get voucherReceiptGalleryDenied =>
      'تم رفض الوصول إلى الصور. يمكنك تفعيله من الإعدادات لإرفاق إيصالات من المعرض.';

  @override
  String get voucherReceiptGalleryRestricted =>
      'الوصول إلى الصور مقيّد على هذا الجهاز.';

  @override
  String get voucherReceiptAttachFailed =>
      'تعذّر إرفاق الإيصال. حاول مرة أخرى.';

  @override
  String get voucherReceiptUploadRetry =>
      'تم حفظ السند. اضغط حفظ مرة أخرى لإعادة رفع صور الإيصال.';

  @override
  String get voucherReceiptDeleteRetry =>
      'تم حفظ السند لكن تعذّر حذف إيصال. اضغط حفظ للمحاولة مرة أخرى.';

  @override
  String get voucherReceiptTooLarge =>
      'صورة الإيصال كبيرة جدًا. جرّب صورة أصغر أو احفظ مرة أخرى بعد الضغط.';

  @override
  String get voucherReceiptCompressFailed =>
      'تعذّر تجهيز صورة الإيصال للرفع. جرّب صورة أخرى أو احفظ مجددًا.';

  @override
  String get voucherReceiptInvalidMime =>
      'نوع الملف غير مقبول. استخدم JPEG أو PNG أو WebP.';

  @override
  String get voucherAssignCraftsmanFirst => 'عيّن صنايعية للمشروع أولًا';

  @override
  String get amountHint => '0.00';

  @override
  String get voucherReceiveTitle => 'سند قبض';

  @override
  String get voucherSpendTitle => 'سند صرف';

  @override
  String get voucherSaveReceive => 'حفظ القبض';

  @override
  String get voucherSaveSpend => 'حفظ الصرف';

  @override
  String get voucherReturnTab => 'مرتجع';

  @override
  String get voucherReturnBadge => 'مرتجع';

  @override
  String get movementsTypeFilterAll => 'الكل';

  @override
  String get voucherSpendReturnOption => 'مرتجع من مورد/صنايعي';

  @override
  String get voucherClientRefundOption => 'رد للعميل';

  @override
  String get voucherPartialSpendReturn => 'إرجاع جزء';

  @override
  String get voucherPartialClientRefund => 'رد للعميل';

  @override
  String get voucherRegisterReturn => 'تسجيل مرتجع';

  @override
  String get voucherSpendReturnTitle => 'مرتجع صرف';

  @override
  String get voucherClientRefundTitle => 'رد للعميل';

  @override
  String get voucherSaveSpendReturn => 'حفظ المرتجع';

  @override
  String get voucherSaveClientRefund => 'حفظ الرد';

  @override
  String get voucherSpendReturnMovementTitle => 'مرتجع صرف';

  @override
  String get voucherClientRefundMovementTitle => 'رد للعميل';

  @override
  String voucherReturnMaxAmountHint(String amount) {
    return 'الحد الأقصى للإرجاع: $amount';
  }

  @override
  String get voucherLinkOriginalOptional => 'ربط بسند أصلي (اختياري)';

  @override
  String get voucherLinkedOriginalLabel => 'السند المرتبط';

  @override
  String get voucherSelectOriginalVoucher => 'اختار السند الأصلي';

  @override
  String get voucherOriginalPickerSearchHint =>
      'بحث بالبند أو المورد أو المبلغ أو الملاحظات';

  @override
  String get voucherOriginalPickerNoResults =>
      'لا توجد سندات تطابق البحث أو الفلتر';

  @override
  String get voucherAvailableToReturn => 'متاح للإرجاع';

  @override
  String get voucherLinkedOriginalSummaryTitle => 'السند الأصلي';

  @override
  String get voucherReturnProviderLabel => 'مورد / صنايعي';

  @override
  String get voucherOriginalAmountLabel => 'مبلغ السند';

  @override
  String get voucherMaxReturnableLabel => 'الحد الأقصى للإرجاع';

  @override
  String get voucherChangeOriginalVoucher => 'تغيير';

  @override
  String get voucherClearOriginalVoucher => 'إلغاء الربط';

  @override
  String get voucherSelectReturnProvider => 'اختر موردًا أو صنايعيًا';

  @override
  String get voucherReturnDateBeforeOriginal =>
      'تاريخ المرتجع لا يمكن أن يكون قبل تاريخ السند الأصلي';

  @override
  String get voucherNoOriginalVouchers => 'لا توجد سندات مطابقة للربط';

  @override
  String get voucherReturnAmountExceedsMax =>
      'المبلغ يتجاوز الحد المسموح للإرجاع';

  @override
  String get voucherRefundExceedsBalance => 'مبلغ الرد أكبر من المتبقي معك.';

  @override
  String get expenseCategory => 'تصنيف المصروف';

  @override
  String get voucherContextGeneric => 'سند عام · اختار العميل ونوع الحركة';

  @override
  String voucherContextClient(String clientName) {
    return 'سند للعميل: $clientName · يمكنك تغيير العميل أدناه';
  }

  @override
  String get noteOptionalHint => 'اختياري…';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get directorySuppliersHint =>
      'موردو الخامات · بيانات وحركات مدفوعة فقط، دون مستحقات أو مديونيات.';

  @override
  String get directoryCraftsmenHint =>
      'دليلك العام للصنايعية · يمكن ربط الصنايعي بأكثر من عميل.';

  @override
  String get directorySupplierKindMeta => 'مورد خامات';

  @override
  String get directoryEmptySuppliersTitle => 'لا يوجد موردون بعد';

  @override
  String get directoryEmptySuppliersDescription =>
      'أضف موردًا للدليل، ثم اربطه عند تسجيل صرف خامات.';

  @override
  String get directoryEmptyCraftsmenTitle => 'لا يوجد صنايعية بعد';

  @override
  String get directoryEmptyCraftsmenDescription =>
      'أضف صنايعيًا للدليل، ثم عيّنه من صفحة العميل.';

  @override
  String get directoryAddSupplier => 'إضافة مورد';

  @override
  String get directoryAddCraftsman => 'إضافة صنايعي';

  @override
  String directoryCraftsmanProjectsCount(int count) {
    return '$count مشروعات';
  }

  @override
  String get directoryViewDetails => 'عرض التفاصيل';

  @override
  String get archiveSupplierTitle => 'أرشفة المورد؟';

  @override
  String archiveSupplierDescription(String name) {
    return 'سيُخفى $name من القوائم. سجل المدفوعات يبقى محفوظًا.';
  }

  @override
  String get archiveCraftsmanTitle => 'أرشفة الصنايعي؟';

  @override
  String archiveCraftsmanDescription(String name) {
    return 'سيُخفى $name من القوائم. سجل المصنعية يبقى محفوظًا.';
  }

  @override
  String get supplierNameRequired => 'أدخل اسم المورد';

  @override
  String get craftsmanNameRequired => 'أدخل اسم الصنايعي';

  @override
  String get craftsmanPhoneLabel => 'التليفون';

  @override
  String get craftsmanPhoneRequired => 'أدخل رقم التليفون';

  @override
  String get directorySupplierNameHint => 'مثال: مورد خامات';

  @override
  String get directoryCraftsmanNameHint => 'مثال: سبّاك';

  @override
  String get supplierTotalPaidLabel => 'إجمالي المدفوع للمورد';

  @override
  String get supplierSpendRecordedCaption => 'حركات مدفوعة مسجلة فقط';

  @override
  String get supplierDetailTransactionsSection => 'سجل التعاملات';

  @override
  String get supplierDetailNoTransactions => 'لا توجد تعاملات مسجلة';

  @override
  String get supplierDetailNotFoundTitle => 'المورد غير موجود';

  @override
  String get supplierProfilePhoneLabel => 'التليفون';

  @override
  String get supplierProfileNotesLabel => 'ملاحظات';

  @override
  String get directoryCraftsmanKindMeta => 'صنايعي';

  @override
  String get craftsmanTotalLaborPaidLabel => 'إجمالي المصنعية المدفوعة';

  @override
  String craftsmanLaborStatCaption(int count) {
    return 'عبر $count مشروعات · يُحسب من حركات المصنعية فقط';
  }

  @override
  String get craftsmanDetailJobsSection => 'العمل حسب العميل';

  @override
  String get craftsmanDetailEditAgreement => 'تعديل الاتفاق';

  @override
  String get craftsmanDetailNoAgreedAmount => 'بدون مبلغ متفق عليه';

  @override
  String get craftsmanDetailNoJobs => 'لا مشروعات عملاء مرتبطة';

  @override
  String get craftsmanDetailLaborHistorySection => 'سجل مدفوعات المصنعية';

  @override
  String get craftsmanDetailNoLaborHistory => 'لا مدفوعات مصنعية مسجلة';

  @override
  String get craftsmanDetailNotFoundTitle => 'الصنايعي غير موجود';

  @override
  String get craftsmanProfileTradeLabel => 'التخصص';

  @override
  String get craftsmanProfileNotesLabel => 'ملاحظات';

  @override
  String get crewAssignmentsIntro =>
      'اختَر من الدليل. المبلغ المتفق عليه اختياري لهذا المشروع.';

  @override
  String crewAssignmentsProjectContext(String name) {
    return 'مشروع $name';
  }

  @override
  String get craftsmanSetAgreedAmount => 'تعيين المبلغ';

  @override
  String get craftsmanEditAgreedAmount => 'تعديل المبلغ';

  @override
  String get craftsmanAgreedAmountSheetTitle => 'المبلغ المتفق عليه';

  @override
  String get craftsmanAgreedForClientLabel =>
      'المتفق عليه لهذا العميل (اختياري)';

  @override
  String get craftsmanAgreementAmountPlaceholder => 'غير محدد';

  @override
  String get craftsmanAgreementAmountCaption =>
      'اتركه فارغًا إن لم يكن هناك اتفاق. أدخل 0 إذا كان المتفق عليه صفرًا.';

  @override
  String get craftsmanAgreementAmountInvalid =>
      'أدخل مبلغًا غير سالب أو اتركه فارغًا';

  @override
  String get craftsmanAgreementHasPayments => 'له مدفوعات مسجلة';

  @override
  String get directoryAddCraftsmanToRoster => 'إضافة صنايعي للدليل';

  @override
  String get crewAssignmentsSaved => 'حُفظت اختيارات الصنايعية لهذا العميل';

  @override
  String get itemsCatalogCaption => 'أضف بنودك أو عدّل البنود الموجودة.';

  @override
  String get overflowMenuTooltip => 'المزيد';

  @override
  String get addItem => 'إضافة بند';

  @override
  String get itemCreateSheetTitle => 'بند جديد';

  @override
  String get itemEditSheetTitle => 'تعديل البند';

  @override
  String get itemNameLabel => 'اسم البند';

  @override
  String get itemNameRequired => 'اكتب اسم البند';

  @override
  String get itemNameHint => 'مثال: عزل';

  @override
  String get itemsEmptyTitle => 'لا توجد بنود بعد';

  @override
  String get itemsEmptyDescription => 'أضف بندًا لتصنيف مصروفات المشروع.';

  @override
  String get deleteItemTitle => 'حذف البند؟';

  @override
  String deleteItemDescription(String name) {
    return 'سيُحذف $name. المصروفات المرتبطة تبقى في السجل.';
  }

  @override
  String get itemInUseError => 'البند مرتبط بمعاملات ولا يمكن حذفه أو تعديله.';

  @override
  String get itemDuplicateNameError => 'يوجد بند بنفس الاسم.';

  @override
  String get providersSearchHint => 'بحث بالاسم أو الهاتف';

  @override
  String get providersFilterAll => 'الكل';

  @override
  String get providersOnlineCaption =>
      'الموردون والصنايعية في دليلك — المدفوعات والاتفاقيات تبقى في المعاملات.';

  @override
  String get providersEmptyAllTitle => 'لا موردين أو صنايعية بعد';

  @override
  String get providersEmptySuppliersTitle => 'لا موردين بعد';

  @override
  String get providersEmptyCraftsmenTitle => 'لا صنايعية بعد';

  @override
  String get providersEmptyDescription =>
      'أضف مورّدًا أو صنايعيًا لربطه ببنود الصرف ومشاريع العملاء.';

  @override
  String get directoryAddProvider => 'إضافة للدليل';

  @override
  String get providerCreateSheetTitle => 'إضافة للدليل';

  @override
  String get providerTypeLabel => 'النوع';

  @override
  String get providerNameLabel => 'الاسم';

  @override
  String get providerNameHint => 'مثال: مورد مواد';

  @override
  String get providerNameRequired => 'أدخل الاسم';

  @override
  String get providerDuplicateNameError => 'هذا الاسم موجود في دليلك.';

  @override
  String get providerDuplicatePhoneError =>
      'رقم الهاتف مستخدم لجهة أخرى في الدليل.';

  @override
  String get providerDetailNotFoundTitle => 'الجهة غير موجودة في الدليل';

  @override
  String get providerDetailLinkedClientsTitle => 'العملاء المرتبطون';

  @override
  String get providerDetailNoLinkedClients => 'لا يوجد عملاء مرتبطون بعد';

  @override
  String get linkClients => 'ربط بعملاء';

  @override
  String get linkClientsIntro =>
      'اختار العملاء المرتبطين بهذا السجل. مبالغ الاتفاق اختيارية ويمكن ضبطها لاحقاً من بطاقة العميل.';

  @override
  String linkClientsProviderContext(String name) {
    return 'الربط مع: $name';
  }

  @override
  String get providerAssignmentsSaved => 'تم تحديث ربط العملاء';

  @override
  String get agreementUnlinkClientHasPaymentsTitle =>
      'إلغاء الربط رغم وجود مدفوعات؟';

  @override
  String agreementUnlinkClientHasPaymentsDescription(String name) {
    return 'عند $name مدفوعات مسجلة على هذا الاتفاق. هل تريد إلغاء الربط؟';
  }

  @override
  String get agreementUnlinkTitle => 'إلغاء ربط الصنايعي؟';

  @override
  String agreementUnlinkDescription(String name) {
    return 'سيُزال $name من العميل. يمكنك ربطه مرة أخرى لاحقاً.';
  }

  @override
  String get agreementUnlinkSupplierTitle => 'إلغاء ربط المورد؟';

  @override
  String agreementUnlinkSupplierDescription(String name) {
    return 'سيُزال $name من العميل. يمكنك ربط المورد مرة أخرى لاحقاً.';
  }

  @override
  String get unlink => 'إلغاء الربط';

  @override
  String get deleteProviderTitle => 'حذف من الدليل؟';

  @override
  String deleteProviderDescription(String name) {
    return 'سيُزال $name من قائمة الدليل.';
  }

  @override
  String get itemPickIconLabel => 'الأيقونة';

  @override
  String get itemPickColorLabel => 'اللون';

  @override
  String get statementClientHeading => 'عهدة / كشف حساب العميل';

  @override
  String get statementPeriodToday => 'اليوم';

  @override
  String get statementPeriodMonth => 'هذا الشهر';

  @override
  String get statementPeriodAll => 'كل الفترة';

  @override
  String get statementTotalReceived => 'إجمالي المقبوض';

  @override
  String get statementPeriodReceived => 'المستلم في الفترة';

  @override
  String get statementTotalSpent => 'إجمالي المصروف';

  @override
  String get statementPeriodSpent => 'المصروف في الفترة';

  @override
  String get statementClosingLabel => 'المتبقي';

  @override
  String get statementClosingEndOfPeriod => 'المتبقي بنهاية الفترة';

  @override
  String statementMaterialsLaborSummary(String materials, String labor) {
    return 'إجمالي مونة (خامات): $materials | إجمالي مصنعية: $labor';
  }

  @override
  String statementOpeningPeriodNet(String opening, String net) {
    return 'رصيد أول الفترة: $opening · صافي حركة الفترة: $net';
  }

  @override
  String get statementReceiptsSectionTitle => 'المقبوضات من العميل';

  @override
  String get statementReceiptsSectionCaption =>
      'تُعرض الدفعات هنا فقط، ولا تُكرر داخل بنود المصروفات.';

  @override
  String get statementEmptyReceipts => 'لا توجد مقبوضات في الفترة المحددة.';

  @override
  String get statementEmptyItemsTitle => 'مفيش مصروفات في الفترة دي';

  @override
  String get statementEmptyItemsDescription =>
      'المصروفات اللي تسجلها للعميل ده هتظهر هنا متقسمة على البنود. غيّر الفترة أو سجّل صرف جديد.';

  @override
  String statementItemSectionTitle(String name) {
    return 'بند: $name';
  }

  @override
  String statementItemSectionTotal(String total) {
    return 'الإجمالي: $total';
  }

  @override
  String statementItemMaterialsLabor(String materials, String labor) {
    return 'إجمالي مونة (خامات): $materials | إجمالي مصنعية: $labor';
  }

  @override
  String statementReconcileSpend(String materials, String labor, String spent) {
    return 'مراجعة المصروفات: $materials خامات + $labor مصنعية = $spent';
  }

  @override
  String statementReconcileBalance(
    String openingPrefix,
    String received,
    String spent,
    String closing,
  ) {
    return '$openingPrefix$received مقبوض − $spent مصروف = $closing متبقي';
  }

  @override
  String statementIssuedOn(String date) {
    return 'تاريخ الكشف: $date';
  }

  @override
  String statementPeriodDisplay(String label) {
    return 'الفترة: $label';
  }

  @override
  String get statementCurrencyNote => 'العملة: الجنيه المصري (EGP)';

  @override
  String get statementTableSerial => 'م';

  @override
  String get statementTableAmount => 'مبلغ';

  @override
  String get statementTableDetail => 'بيان';

  @override
  String get statementPdfExporting => 'جاري إعداد الملف…';

  @override
  String get statementSupplierHeading => 'كشف حساب مورد';

  @override
  String statementPageFooter(String page, String pages) {
    return 'صفحة $page من $pages';
  }

  @override
  String get statementPeriodCustomize => 'تخصيص الفترة';

  @override
  String get statementPeriodSinceLastExport => 'من آخر تصدير';

  @override
  String get statementSinceLastExportUnavailable =>
      'لا يوجد تصدير سابق بعد — اختر فترة أخرى.';

  @override
  String get statementPeriodDatesHint =>
      'التواريخ باليوم المحلي، شاملة لأول وآخر يوم.';

  @override
  String get statementReconcileSectionTitle => 'مراجعة الرصيد';

  @override
  String statementLastExportAt(String date) {
    return 'آخر تصدير PDF ناجح: $date';
  }

  @override
  String get statementExportFailed => 'تعذّر إعداد ملف PDF';

  @override
  String get statementExportShareFailed =>
      'تم إعداد الملف ولكن تعذّرت المشاركة. أعد المحاولة.';

  @override
  String get statementPeriodFrom => 'من';

  @override
  String get statementPeriodTo => 'إلى';

  @override
  String get statementSupplierPaymentsTitle => 'مدفوعات الفترة';

  @override
  String get statementSupplierPaymentsCaption =>
      'حركات صرف خامات مرتبطة بالمورد فقط.';

  @override
  String get statementEmptyPayments => 'لا توجد مدفوعات في الفترة المحددة.';

  @override
  String get authLoginTitle => 'تسجيل الدخول';

  @override
  String get authLoginSubtitle =>
      'تابع أموال العملاء والبنود ومشاريع التشطيب من حسابك.';

  @override
  String get authRegisterTitle => 'إنشاء حساب';

  @override
  String get authRegisterSubtitle =>
      'أنشئ حساباً لحفظ مساحة عملك وفتحها من أي موبايل.';

  @override
  String get authPhone => 'رقم الموبايل';

  @override
  String get authPhoneInvalid =>
      'اكتب رقم موبايل مصري صحيح (11 رقم يبدأ بـ 01).';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authPasswordConfirm => 'تأكيد كلمة المرور';

  @override
  String get authCurrentPassword => 'كلمة المرور الحالية';

  @override
  String get authNewPassword => 'كلمة المرور الجديدة';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authForgotPasswordTitle => 'استرداد كلمة المرور';

  @override
  String get authForgotPasswordSubtitle =>
      'أدخل رقم الموبايل المسجّل. سنرسل رمز تأكيد.';

  @override
  String get authVerificationTitle => 'رمز التحقق';

  @override
  String get authVerificationSubtitle => 'أدخل رمز التحقق الذي استلمته.';

  @override
  String authVerificationDeliverySubtitle(String phone) {
    return 'أدخل الرمز الذي وصل إلى $phone.';
  }

  @override
  String get authRecoveryVerifySubtitle => 'أدخل رمز الاسترداد الذي استلمته.';

  @override
  String authRecoveryDeliverySubtitle(String phone) {
    return 'أدخل رمز استرجاع كلمة المرور الذي وصل إلى $phone.';
  }

  @override
  String get authCompleteProfileTitle => 'اسمك';

  @override
  String get authCompleteProfileSubtitle =>
      'اكتب اسمك كما يظهر في العمل، ثم اضغط متابعة.';

  @override
  String get authDisplayName => 'الاسم الكامل';

  @override
  String get authDisplayNameHint => 'مثال: أحمد حسن';

  @override
  String get authVerificationCode => 'الرمز';

  @override
  String get authResendCode => 'إعادة إرسال الرمز';

  @override
  String authResendWait(int seconds) {
    return 'انتظر $seconds ث ثم أعد الإرسال.';
  }

  @override
  String get authCreateAccount => 'إنشاء حساب';

  @override
  String get authLoginAction => 'تسجيل الدخول';

  @override
  String get authVerifyAction => 'تحقق';

  @override
  String get authContinue => 'متابعة';

  @override
  String get authRegisterLink => 'مستخدم جديد؟ أنشئ حساباً';

  @override
  String get authLoginLink => 'لديك حساب؟ سجّل الدخول';

  @override
  String get authResetPasswordTitle => 'كلمة مرور جديدة';

  @override
  String get authResetPasswordAction => 'تحديث كلمة المرور';

  @override
  String get authChangePassword => 'تغيير كلمة المرور';

  @override
  String get authSignOut => 'تسجيل الخروج';

  @override
  String get authSignIn => 'تسجيل الدخول للحساب السحابي';

  @override
  String get authAccountSection => 'الحساب';

  @override
  String get authRemoteWorkspaceTitle => 'الحساب';

  @override
  String get authRemoteWorkspaceBody =>
      'تم تسجيل الدخول. بيانات المشاريع على السحابة غير متاحة الآن.';

  @override
  String get authRemoteWorkspaceMovedBody =>
      'إدارة الحساب انتقلت إلى الملف الشخصي والإعدادات.';

  @override
  String get shellTabNotOnlineTitle => 'غير متاح على الإنترنت بعد';

  @override
  String get shellTabNotOnlineDescription =>
      'هذا التبويب غير جاهز للاستخدام أونلاين بعد. استخدم «العملاء» لما هو متاح الآن.';

  @override
  String get authSignedInAs => 'مسجّل الدخول كـ';

  @override
  String get authBootstrapRetry => 'إعادة المحاولة';

  @override
  String get authNetworkError =>
      'تعذر الاتصال. تحقق من الشبكة، ثم أعد المحاولة.';

  @override
  String get authInvalidCredentials =>
      'رقم الموبايل أو كلمة المرور غير صحيحة. راجعها ثم حاول مرة أخرى.';

  @override
  String get authChallengeInvalid =>
      'الرمز غير صحيح أو انتهت صلاحيته. اطلب رمزاً جديداً ثم أدخله.';

  @override
  String get authThrottled => 'محاولات كثيرة. انتظر قليلاً، ثم أعد المحاولة.';

  @override
  String get authSessionExpired =>
      'انتهت الجلسة. سجّل الدخول من جديد للمتابعة.';

  @override
  String get apiErrorNetwork =>
      'تعذر الاتصال بالسيرفر، اتأكد من الإنترنت وحاول تاني.';

  @override
  String get apiErrorSessionExpired => 'انتهت الجلسة، سجّل دخول تاني.';

  @override
  String get apiErrorThrottled => 'محاولات كتير. استنى شوية وحاول تاني.';

  @override
  String get apiErrorServer => 'في مشكلة في السيرفر. حاول تاني بعد شوية.';

  @override
  String get apiErrorPayloadTooLarge =>
      'الملف كبير أوي. اختار ملف أصغر وحاول تاني.';

  @override
  String get apiGenericFailure => 'حصل خطأ. حاول تاني.';

  @override
  String get egyptMobileInvalid =>
      'اكتب رقم موبايل مصري صحيح (11 رقم يبدأ بـ 01).';

  @override
  String get toastClientCreated => 'اتضاف العميل.';

  @override
  String get toastClientUpdated => 'اتحدّث العميل.';

  @override
  String get toastClientArchived => 'اتأرشف العميل.';

  @override
  String get toastClientDeleted => 'اتمسح العميل.';

  @override
  String get toastSupplierCreated => 'اتضاف المورد.';

  @override
  String get toastCraftsmanCreated => 'اتضاف الصنايعي.';

  @override
  String get toastProviderUpdated => 'اتحدّثت البيانات.';

  @override
  String get toastItemCreated => 'اتضاف البند.';

  @override
  String get toastItemUpdated => 'اتحدّث البند.';

  @override
  String get toastItemDeleted => 'اتمسح البند.';

  @override
  String get toastVoucherCreated => 'اتسجّل السند.';

  @override
  String get toastVoucherUpdated => 'اتحدّث السند.';

  @override
  String get toastVoucherDeleted => 'اتمسح السند.';

  @override
  String get authFieldRequired => 'املأ هذا الحقل للمتابعة.';

  @override
  String get authPasswordMinLength =>
      'كلمة المرور قصيرة. استخدم 8 أحرف على الأقل.';

  @override
  String get authPasswordMismatch =>
      'كلمتا المرور مختلفتان. اكتبهما بالنص نفسه.';

  @override
  String get authCodeLengthHint => 'أدخل الرمز المكوّن من 6 أرقام.';

  @override
  String get authAccountExistsTitle => 'الرقم مربوط بحساب';

  @override
  String get authAccountExistsMessage =>
      'هذا الرقم مربوط بحساب بالفعل. سجّل الدخول به أو استخدم رقمًا آخر.';

  @override
  String get authAccountExistsLoginAction => 'تسجيل الدخول';

  @override
  String get authAccountExistsAnotherPhoneAction => 'إدخال رقم آخر';

  @override
  String get authFlowExpired => 'انتهت هذه الخطوة. ابدأ من جديد.';

  @override
  String get authPasswordResetSuccess =>
      'تم تحديث كلمة المرور. سجّل الدخول بالكلمة الجديدة.';

  @override
  String get authPasswordChangedSuccess =>
      'تم تغيير كلمة المرور. استخدم الكلمة الجديدة في المرة القادمة.';

  @override
  String get authDisplayNameTooLong => 'الاسم طويل. الحد الأقصى 120 حرفًا.';

  @override
  String get profilePersonalSection => 'البيانات الشخصية';

  @override
  String get profileSecuritySection => 'الأمان';

  @override
  String get profileDangerSection => 'إغلاق الحساب';

  @override
  String get profileEditNameTitle => 'تعديل الاسم';

  @override
  String get profileStatementBrandingSection => 'بياناتك في كشف الحساب';

  @override
  String get profileStatementBrandingSectionSubtitle =>
      'تظهر للعميل في أعلى كشف الحساب';

  @override
  String get profileLogo => 'الشعار';

  @override
  String get profileLogoSet => 'تم إضافة الشعار';

  @override
  String get profileLogoNotSet => 'لم تضف شعارًا بعد';

  @override
  String get profileBrandingActionAdd => 'إضافة';

  @override
  String get profileBrandingActionChange => 'تغيير';

  @override
  String get profileLogoPickTitle => 'اختيار الشعار';

  @override
  String get profileLogoFromGallery => 'مكتبة الصور';

  @override
  String get profileLogoFromCamera => 'الكاميرا';

  @override
  String get profileLogoChange => 'تغيير الشعار';

  @override
  String get profileLogoRemove => 'إزالة الشعار';

  @override
  String get profileLogoRemoveConfirmTitle => 'إزالة الشعار؟';

  @override
  String get profileLogoRemoveConfirmBody =>
      'ستظهر الأحرف الأولى من اسمك على الكشوف بدلاً من الشعار.';

  @override
  String get profileLogoTooLarge => 'يجب ألا يتجاوز حجم الصورة 5 ميجابايت.';

  @override
  String get profileLogoUnreadable =>
      'تعذّر قراءة الصورة. استخدم JPG أو PNG أو WebP.';

  @override
  String get profileLogoUpdated => 'تم تحديث الشعار.';

  @override
  String get profileLogoRemoved => 'تمت إزالة الشعار.';

  @override
  String get profileContactPhone => 'هاتف التواصل';

  @override
  String get profileContactPhoneNotOnStatement => 'لن يظهر رقم في الكشف';

  @override
  String get profileContactPhoneStatementHint =>
      'يظهر في أعلى كشف الحساب للعميل. اتركه فارغاً إذا لا تريد إظهار رقم.';

  @override
  String get profileContactPhoneUsesLogin => 'رقم الدخول';

  @override
  String get profileEditContactPhoneTitle => 'تعديل هاتف التواصل';

  @override
  String get profileContactPhoneUpdated => 'تم تحديث هاتف التواصل.';

  @override
  String get profileChangePasswordHint => 'حدّث كلمة مرور تسجيل الدخول.';

  @override
  String get profileDeleteAccountHint =>
      'إغلاق الحساب نهائيًا وتسجيل الخروج من كل الأجهزة.';

  @override
  String get authDeleteAccount => 'حذف الحساب';

  @override
  String get authDeleteAccountConfirmTitle => 'حذف حسابك؟';

  @override
  String get authDeleteAccountConfirmBody =>
      'أدخل كلمة المرور الحالية للتأكيد. لا يمكن التراجع.';

  @override
  String get authDeleteAccountSuccess => 'تم إغلاق حسابك.';

  @override
  String get authAccountDeletedMessage => 'هذا الحساب مُغلق بالفعل.';

  @override
  String get authLogoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get authLogoutConfirmBody =>
      'ستحتاج لتسجيل الدخول مجددًا لمتابعة بياناتك السحابية.';

  @override
  String get paywallBenefitsHeading => 'مزايا PREMIUM';

  @override
  String paywallBilledYearly(String amount) {
    return 'يتحسب سنوياً $amount';
  }

  @override
  String get paywallBilledMonthly => 'يتحسب شهرياً';

  @override
  String get paywallPerMonthSuffix => ' / الشهر';

  @override
  String get paywallPlanYearly => 'سنوية';

  @override
  String get paywallPlanMonthly => 'شهرية';

  @override
  String get paywallSubscribeCta => 'اشترك في Premium';

  @override
  String get paywallContinueFree => 'الاستمرار مجاناً';

  @override
  String paywallSavingsPercent(int percent) {
    return 'وفر $percent%';
  }

  @override
  String get paywallLoadFailedTitle => 'تعذّر تحميل الباقات';

  @override
  String get paywallLoadFailedBody => 'تحقق من الاتصال وحاول مرة أخرى.';

  @override
  String get paywallRestorePurchase => 'استعادة الشراء';

  @override
  String get paywallPerMonthUnit => 'ج.م/شهر';

  @override
  String get paywallPerYearUnit => 'ج.م/سنة';

  @override
  String get paywallComparePlans => 'قارن الباقات';

  @override
  String get subscriptionLimitDismiss => 'تمام';

  @override
  String get subscriptionLimitProjectsTitle => 'وصلت للحد الأقصى للمشاريع';

  @override
  String subscriptionLimitProjectsMessage(String limit) {
    return 'الحد المسموح: $limit';
  }

  @override
  String get subscriptionLimitClientsTitle => 'وصلت للحد الأقصى للعملاء';

  @override
  String subscriptionLimitClientsMessage(String limit) {
    return 'الحد المسموح: $limit';
  }

  @override
  String get subscriptionLimitFinancialTitle =>
      'وصلت للحد الأقصى للمعاملات المالية';

  @override
  String get subscriptionLimitArchiveClientTitle => 'أرشفة العملاء غير متاحة';

  @override
  String get paywallCurrentPlanChip => 'باقتك الحالية';

  @override
  String get paywallYearlyOnlyHint => 'متاحة سنويًا فقط';

  @override
  String paywallBilledYearlyAt(String amount) {
    return 'يتحسب $amount سنويًا';
  }

  @override
  String get paywallBilledYearlyIntro => 'يتحسب';

  @override
  String get paywallBilledYearlySuffix => 'سنويًا';

  @override
  String get subscriptionPaymentNotConnectedYet =>
      'الدفع داخل التطبيق غير متصل بعد.';

  @override
  String get profileSubscriptionSection => 'الاشتراك';

  @override
  String get profileSubscriptionFreeBlurb =>
      'ترقية Premium لفتح مشاريع نشطة بلا حد ومزايا إضافية.';

  @override
  String get profileSubscriptionSubscribeCta => 'اشترك في Premium';

  @override
  String profileSubscriptionRenewsOn(String date) {
    return 'تتجدد في $date';
  }

  @override
  String profileSubscriptionDaysRemaining(int count) {
    return '$count يوم متبقٍ';
  }

  @override
  String get gateMaintenanceTitle => 'صيانة';

  @override
  String get gateMaintenanceFallbackMessage =>
      'التطبيق غير متاح مؤقتاً. حاول مرة أخرى بعد قليل.';

  @override
  String get gateForceUpdateTitle => 'تحديث مطلوب';

  @override
  String get gateForceUpdateFallbackMessage =>
      'يُرجى التحديث إلى أحدث إصدار لمتابعة استخدام بنود.';

  @override
  String get gateOptionalUpdateTitle => 'تحديث متاح';

  @override
  String get gateOptionalUpdateFallbackMessage =>
      'يتوفر إصدار أحدث من بنود بتحسينات وإصلاحات.';

  @override
  String get gateUpdateAction => 'تحديث';

  @override
  String get gateLaterAction => 'لاحقاً';

  @override
  String get settingsContentSection => 'عن التطبيق والشروط';

  @override
  String get settingsContentAbout => 'عن بنود';

  @override
  String get settingsContentTerms => 'شروط الاستخدام';

  @override
  String get settingsContentPrivacy => 'سياسة الخصوصية';

  @override
  String get settingsContentCancellation => 'سياسة الإلغاء';

  @override
  String get settingsContactUs => 'تواصل معانا';

  @override
  String get contactUsTitle => 'تواصل معانا';

  @override
  String get contactFormSectionTitle => 'ابعت رسالة';

  @override
  String get contactNameLabel => 'الاسم';

  @override
  String get contactNamePlaceholder => 'أحمد علي';

  @override
  String get contactPhoneLabel => 'رقم الهاتف';

  @override
  String get contactMessageLabel => 'الرسالة';

  @override
  String get contactMessagePlaceholder => 'إزاي نقدر نساعدك؟';

  @override
  String get contactSubmitAction => 'إرسال';

  @override
  String get contactSubmitSuccess => 'استلمنا رسالتك. هنرد عليك قريباً.';

  @override
  String get contactSubmitError =>
      'ماقدرناش نرسل الرسالة. تأكد من الاتصال وحاول تاني.';

  @override
  String get contactChannelsSectionTitle => 'تواصل مباشر ووسائل التواصل';

  @override
  String get contactChannelEmail => 'البريد الإلكتروني';

  @override
  String get contactChannelWhatsapp => 'واتساب';

  @override
  String get contactChannelFacebook => 'فيسبوك';

  @override
  String get contactChannelInstagram => 'إنستغرام';

  @override
  String get contactChannelLinkedin => 'لينكدإن';

  @override
  String get authContactUsLink => 'تواصل معانا';

  @override
  String get contentPageLoadingTitle => 'صفحة';

  @override
  String get contentPageNotFoundTitle => 'الصفحة غير موجودة';

  @override
  String get contentPageNotFoundDescription => 'هذه الصفحة غير متاحة حالياً.';

  @override
  String get contentPageErrorTitle => 'تعذّر تحميل الصفحة';

  @override
  String get contentPageErrorDescription => 'تحقق من الاتصال ثم أعد المحاولة.';

  @override
  String get authRegisterLegalPrefix => 'بإنشاء حساب فإنك توافق على';

  @override
  String get authRegisterLegalMiddle => 'و';

  @override
  String get notificationSettingsTitle => 'الإشعارات';

  @override
  String get notificationSettingsDescription =>
      'حدّد متى يرسل بنود تنبيهات فورية إلى هذا الجهاز.';

  @override
  String get notificationSettingsAlertsSection => 'التنبيهات';

  @override
  String get notificationSettingsMasterToggle => 'كل الإشعارات';

  @override
  String get notificationSettingsMasterCaption =>
      'إيقاف كل إشعارات بنود على كل أجهزتك.';

  @override
  String get notificationSettingsLowBalanceToggle => 'انخفاض رصيد العميل';

  @override
  String get notificationSettingsLowBalanceAmountLabel =>
      'تنبيه عندما يقل الرصيد عن';

  @override
  String get notificationSettingsLowBalanceAmountHint =>
      'هنرسل لك إشعارًا لما رصيد أي عميل نشط يقل عن المبلغ ده.';

  @override
  String get notificationSettingsAmountInvalid => 'أدخل مبلغاً صحيحاً بالجنيه.';

  @override
  String get notificationSettingsSaved => 'تم تحديث إعدادات الإشعارات.';

  @override
  String get pushNotificationOpenAction => 'فتح';
}
