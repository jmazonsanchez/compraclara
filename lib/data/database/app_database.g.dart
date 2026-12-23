// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $BusinessConfigsTable extends BusinessConfigs
    with TableInfo<$BusinessConfigsTable, BusinessConfigRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BusinessConfigsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    check: () => id.equals(1),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _onboardingCompletedMeta =
      const VerificationMeta('onboardingCompleted');
  @override
  late final GeneratedColumn<bool> onboardingCompleted = GeneratedColumn<bool>(
    'onboarding_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("onboarding_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _companyNameMeta = const VerificationMeta(
    'companyName',
  );
  @override
  late final GeneratedColumn<String> companyName = GeneratedColumn<String>(
    'company_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _logoPathMeta = const VerificationMeta(
    'logoPath',
  );
  @override
  late final GeneratedColumn<String> logoPath = GeneratedColumn<String>(
    'logo_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _countryNameMeta = const VerificationMeta(
    'countryName',
  );
  @override
  late final GeneratedColumn<String> countryName = GeneratedColumn<String>(
    'country_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Ecuador'),
  );
  static const VerificationMeta _phoneCountryCodeMeta = const VerificationMeta(
    'phoneCountryCode',
  );
  @override
  late final GeneratedColumn<String> phoneCountryCode = GeneratedColumn<String>(
    'phone_country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('+593'),
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _currencyCodeMeta = const VerificationMeta(
    'currencyCode',
  );
  @override
  late final GeneratedColumn<String> currencyCode = GeneratedColumn<String>(
    'currency_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('USD'),
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _socialLinksMeta = const VerificationMeta(
    'socialLinks',
  );
  @override
  late final GeneratedColumn<String> socialLinks = GeneratedColumn<String>(
    'social_links',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _thankYouMessageMeta = const VerificationMeta(
    'thankYouMessage',
  );
  @override
  late final GeneratedColumn<String> thankYouMessage = GeneratedColumn<String>(
    'thank_you_message',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(
      '¡Gracias por tu compra! Esperamos verte pronto.',
    ),
  );
  static const VerificationMeta _themeModeMeta = const VerificationMeta(
    'themeMode',
  );
  @override
  late final GeneratedColumn<String> themeMode = GeneratedColumn<String>(
    'theme_mode',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('system'),
  );
  static const VerificationMeta _themePaletteIdMeta = const VerificationMeta(
    'themePaletteId',
  );
  @override
  late final GeneratedColumn<String> themePaletteId = GeneratedColumn<String>(
    'theme_palette_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pastel_rose'),
  );
  static const VerificationMeta _securityEnabledMeta = const VerificationMeta(
    'securityEnabled',
  );
  @override
  late final GeneratedColumn<bool> securityEnabled = GeneratedColumn<bool>(
    'security_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("security_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _biometricEnabledMeta = const VerificationMeta(
    'biometricEnabled',
  );
  @override
  late final GeneratedColumn<bool> biometricEnabled = GeneratedColumn<bool>(
    'biometric_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("biometric_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _securityRecoveryQuestionMeta =
      const VerificationMeta('securityRecoveryQuestion');
  @override
  late final GeneratedColumn<String> securityRecoveryQuestion =
      GeneratedColumn<String>(
        'security_recovery_question',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _autoLockSecondsMeta = const VerificationMeta(
    'autoLockSeconds',
  );
  @override
  late final GeneratedColumn<int> autoLockSeconds = GeneratedColumn<int>(
    'auto_lock_seconds',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(60),
  );
  static const VerificationMeta _privacyHideAmountsMeta =
      const VerificationMeta('privacyHideAmounts');
  @override
  late final GeneratedColumn<bool> privacyHideAmounts = GeneratedColumn<bool>(
    'privacy_hide_amounts',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("privacy_hide_amounts" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _autoBackupFrequencyDaysMeta =
      const VerificationMeta('autoBackupFrequencyDays');
  @override
  late final GeneratedColumn<int> autoBackupFrequencyDays =
      GeneratedColumn<int>(
        'auto_backup_frequency_days',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(7),
      );
  static const VerificationMeta _lastBackupAtMeta = const VerificationMeta(
    'lastBackupAt',
  );
  @override
  late final GeneratedColumn<String> lastBackupAt = GeneratedColumn<String>(
    'last_backup_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(9),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    onboardingCompleted,
    companyName,
    logoPath,
    countryName,
    phoneCountryCode,
    phoneNumber,
    currencyCode,
    address,
    socialLinks,
    thankYouMessage,
    themeMode,
    themePaletteId,
    securityEnabled,
    biometricEnabled,
    securityRecoveryQuestion,
    autoLockSeconds,
    privacyHideAmounts,
    autoBackupFrequencyDays,
    lastBackupAt,
    reminderHour,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'business_config';
  @override
  VerificationContext validateIntegrity(
    Insertable<BusinessConfigRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('onboarding_completed')) {
      context.handle(
        _onboardingCompletedMeta,
        onboardingCompleted.isAcceptableOrUnknown(
          data['onboarding_completed']!,
          _onboardingCompletedMeta,
        ),
      );
    }
    if (data.containsKey('company_name')) {
      context.handle(
        _companyNameMeta,
        companyName.isAcceptableOrUnknown(
          data['company_name']!,
          _companyNameMeta,
        ),
      );
    }
    if (data.containsKey('logo_path')) {
      context.handle(
        _logoPathMeta,
        logoPath.isAcceptableOrUnknown(data['logo_path']!, _logoPathMeta),
      );
    }
    if (data.containsKey('country_name')) {
      context.handle(
        _countryNameMeta,
        countryName.isAcceptableOrUnknown(
          data['country_name']!,
          _countryNameMeta,
        ),
      );
    }
    if (data.containsKey('phone_country_code')) {
      context.handle(
        _phoneCountryCodeMeta,
        phoneCountryCode.isAcceptableOrUnknown(
          data['phone_country_code']!,
          _phoneCountryCodeMeta,
        ),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('currency_code')) {
      context.handle(
        _currencyCodeMeta,
        currencyCode.isAcceptableOrUnknown(
          data['currency_code']!,
          _currencyCodeMeta,
        ),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('social_links')) {
      context.handle(
        _socialLinksMeta,
        socialLinks.isAcceptableOrUnknown(
          data['social_links']!,
          _socialLinksMeta,
        ),
      );
    }
    if (data.containsKey('thank_you_message')) {
      context.handle(
        _thankYouMessageMeta,
        thankYouMessage.isAcceptableOrUnknown(
          data['thank_you_message']!,
          _thankYouMessageMeta,
        ),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('theme_palette_id')) {
      context.handle(
        _themePaletteIdMeta,
        themePaletteId.isAcceptableOrUnknown(
          data['theme_palette_id']!,
          _themePaletteIdMeta,
        ),
      );
    }
    if (data.containsKey('security_enabled')) {
      context.handle(
        _securityEnabledMeta,
        securityEnabled.isAcceptableOrUnknown(
          data['security_enabled']!,
          _securityEnabledMeta,
        ),
      );
    }
    if (data.containsKey('biometric_enabled')) {
      context.handle(
        _biometricEnabledMeta,
        biometricEnabled.isAcceptableOrUnknown(
          data['biometric_enabled']!,
          _biometricEnabledMeta,
        ),
      );
    }
    if (data.containsKey('security_recovery_question')) {
      context.handle(
        _securityRecoveryQuestionMeta,
        securityRecoveryQuestion.isAcceptableOrUnknown(
          data['security_recovery_question']!,
          _securityRecoveryQuestionMeta,
        ),
      );
    }
    if (data.containsKey('auto_lock_seconds')) {
      context.handle(
        _autoLockSecondsMeta,
        autoLockSeconds.isAcceptableOrUnknown(
          data['auto_lock_seconds']!,
          _autoLockSecondsMeta,
        ),
      );
    }
    if (data.containsKey('privacy_hide_amounts')) {
      context.handle(
        _privacyHideAmountsMeta,
        privacyHideAmounts.isAcceptableOrUnknown(
          data['privacy_hide_amounts']!,
          _privacyHideAmountsMeta,
        ),
      );
    }
    if (data.containsKey('auto_backup_frequency_days')) {
      context.handle(
        _autoBackupFrequencyDaysMeta,
        autoBackupFrequencyDays.isAcceptableOrUnknown(
          data['auto_backup_frequency_days']!,
          _autoBackupFrequencyDaysMeta,
        ),
      );
    }
    if (data.containsKey('last_backup_at')) {
      context.handle(
        _lastBackupAtMeta,
        lastBackupAt.isAcceptableOrUnknown(
          data['last_backup_at']!,
          _lastBackupAtMeta,
        ),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BusinessConfigRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BusinessConfigRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      onboardingCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}onboarding_completed'],
      )!,
      companyName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}company_name'],
      )!,
      logoPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}logo_path'],
      ),
      countryName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}country_name'],
      )!,
      phoneCountryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_country_code'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      )!,
      currencyCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}currency_code'],
      )!,
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      socialLinks: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}social_links'],
      ),
      thankYouMessage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}thank_you_message'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      themePaletteId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_palette_id'],
      )!,
      securityEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}security_enabled'],
      )!,
      biometricEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_enabled'],
      )!,
      securityRecoveryQuestion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}security_recovery_question'],
      ),
      autoLockSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}auto_lock_seconds'],
      )!,
      privacyHideAmounts: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}privacy_hide_amounts'],
      )!,
      autoBackupFrequencyDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}auto_backup_frequency_days'],
      )!,
      lastBackupAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_backup_at'],
      ),
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BusinessConfigsTable createAlias(String alias) {
    return $BusinessConfigsTable(attachedDatabase, alias);
  }
}

class BusinessConfigRow extends DataClass
    implements Insertable<BusinessConfigRow> {
  final int id;
  final bool onboardingCompleted;
  final String companyName;
  final String? logoPath;
  final String countryName;
  final String phoneCountryCode;
  final String phoneNumber;
  final String currencyCode;
  final String? address;
  final String? socialLinks;
  final String thankYouMessage;
  final String themeMode;
  final String themePaletteId;
  final bool securityEnabled;
  final bool biometricEnabled;
  final String? securityRecoveryQuestion;
  final int autoLockSeconds;
  final bool privacyHideAmounts;
  final int autoBackupFrequencyDays;
  final String? lastBackupAt;
  final int reminderHour;
  final String updatedAt;
  const BusinessConfigRow({
    required this.id,
    required this.onboardingCompleted,
    required this.companyName,
    this.logoPath,
    required this.countryName,
    required this.phoneCountryCode,
    required this.phoneNumber,
    required this.currencyCode,
    this.address,
    this.socialLinks,
    required this.thankYouMessage,
    required this.themeMode,
    required this.themePaletteId,
    required this.securityEnabled,
    required this.biometricEnabled,
    this.securityRecoveryQuestion,
    required this.autoLockSeconds,
    required this.privacyHideAmounts,
    required this.autoBackupFrequencyDays,
    this.lastBackupAt,
    required this.reminderHour,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['onboarding_completed'] = Variable<bool>(onboardingCompleted);
    map['company_name'] = Variable<String>(companyName);
    if (!nullToAbsent || logoPath != null) {
      map['logo_path'] = Variable<String>(logoPath);
    }
    map['country_name'] = Variable<String>(countryName);
    map['phone_country_code'] = Variable<String>(phoneCountryCode);
    map['phone_number'] = Variable<String>(phoneNumber);
    map['currency_code'] = Variable<String>(currencyCode);
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || socialLinks != null) {
      map['social_links'] = Variable<String>(socialLinks);
    }
    map['thank_you_message'] = Variable<String>(thankYouMessage);
    map['theme_mode'] = Variable<String>(themeMode);
    map['theme_palette_id'] = Variable<String>(themePaletteId);
    map['security_enabled'] = Variable<bool>(securityEnabled);
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    if (!nullToAbsent || securityRecoveryQuestion != null) {
      map['security_recovery_question'] = Variable<String>(
        securityRecoveryQuestion,
      );
    }
    map['auto_lock_seconds'] = Variable<int>(autoLockSeconds);
    map['privacy_hide_amounts'] = Variable<bool>(privacyHideAmounts);
    map['auto_backup_frequency_days'] = Variable<int>(autoBackupFrequencyDays);
    if (!nullToAbsent || lastBackupAt != null) {
      map['last_backup_at'] = Variable<String>(lastBackupAt);
    }
    map['reminder_hour'] = Variable<int>(reminderHour);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  BusinessConfigsCompanion toCompanion(bool nullToAbsent) {
    return BusinessConfigsCompanion(
      id: Value(id),
      onboardingCompleted: Value(onboardingCompleted),
      companyName: Value(companyName),
      logoPath: logoPath == null && nullToAbsent
          ? const Value.absent()
          : Value(logoPath),
      countryName: Value(countryName),
      phoneCountryCode: Value(phoneCountryCode),
      phoneNumber: Value(phoneNumber),
      currencyCode: Value(currencyCode),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      socialLinks: socialLinks == null && nullToAbsent
          ? const Value.absent()
          : Value(socialLinks),
      thankYouMessage: Value(thankYouMessage),
      themeMode: Value(themeMode),
      themePaletteId: Value(themePaletteId),
      securityEnabled: Value(securityEnabled),
      biometricEnabled: Value(biometricEnabled),
      securityRecoveryQuestion: securityRecoveryQuestion == null && nullToAbsent
          ? const Value.absent()
          : Value(securityRecoveryQuestion),
      autoLockSeconds: Value(autoLockSeconds),
      privacyHideAmounts: Value(privacyHideAmounts),
      autoBackupFrequencyDays: Value(autoBackupFrequencyDays),
      lastBackupAt: lastBackupAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastBackupAt),
      reminderHour: Value(reminderHour),
      updatedAt: Value(updatedAt),
    );
  }

  factory BusinessConfigRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BusinessConfigRow(
      id: serializer.fromJson<int>(json['id']),
      onboardingCompleted: serializer.fromJson<bool>(
        json['onboardingCompleted'],
      ),
      companyName: serializer.fromJson<String>(json['companyName']),
      logoPath: serializer.fromJson<String?>(json['logoPath']),
      countryName: serializer.fromJson<String>(json['countryName']),
      phoneCountryCode: serializer.fromJson<String>(json['phoneCountryCode']),
      phoneNumber: serializer.fromJson<String>(json['phoneNumber']),
      currencyCode: serializer.fromJson<String>(json['currencyCode']),
      address: serializer.fromJson<String?>(json['address']),
      socialLinks: serializer.fromJson<String?>(json['socialLinks']),
      thankYouMessage: serializer.fromJson<String>(json['thankYouMessage']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      themePaletteId: serializer.fromJson<String>(json['themePaletteId']),
      securityEnabled: serializer.fromJson<bool>(json['securityEnabled']),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
      securityRecoveryQuestion: serializer.fromJson<String?>(
        json['securityRecoveryQuestion'],
      ),
      autoLockSeconds: serializer.fromJson<int>(json['autoLockSeconds']),
      privacyHideAmounts: serializer.fromJson<bool>(json['privacyHideAmounts']),
      autoBackupFrequencyDays: serializer.fromJson<int>(
        json['autoBackupFrequencyDays'],
      ),
      lastBackupAt: serializer.fromJson<String?>(json['lastBackupAt']),
      reminderHour: serializer.fromJson<int>(json['reminderHour']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'onboardingCompleted': serializer.toJson<bool>(onboardingCompleted),
      'companyName': serializer.toJson<String>(companyName),
      'logoPath': serializer.toJson<String?>(logoPath),
      'countryName': serializer.toJson<String>(countryName),
      'phoneCountryCode': serializer.toJson<String>(phoneCountryCode),
      'phoneNumber': serializer.toJson<String>(phoneNumber),
      'currencyCode': serializer.toJson<String>(currencyCode),
      'address': serializer.toJson<String?>(address),
      'socialLinks': serializer.toJson<String?>(socialLinks),
      'thankYouMessage': serializer.toJson<String>(thankYouMessage),
      'themeMode': serializer.toJson<String>(themeMode),
      'themePaletteId': serializer.toJson<String>(themePaletteId),
      'securityEnabled': serializer.toJson<bool>(securityEnabled),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
      'securityRecoveryQuestion': serializer.toJson<String?>(
        securityRecoveryQuestion,
      ),
      'autoLockSeconds': serializer.toJson<int>(autoLockSeconds),
      'privacyHideAmounts': serializer.toJson<bool>(privacyHideAmounts),
      'autoBackupFrequencyDays': serializer.toJson<int>(
        autoBackupFrequencyDays,
      ),
      'lastBackupAt': serializer.toJson<String?>(lastBackupAt),
      'reminderHour': serializer.toJson<int>(reminderHour),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  BusinessConfigRow copyWith({
    int? id,
    bool? onboardingCompleted,
    String? companyName,
    Value<String?> logoPath = const Value.absent(),
    String? countryName,
    String? phoneCountryCode,
    String? phoneNumber,
    String? currencyCode,
    Value<String?> address = const Value.absent(),
    Value<String?> socialLinks = const Value.absent(),
    String? thankYouMessage,
    String? themeMode,
    String? themePaletteId,
    bool? securityEnabled,
    bool? biometricEnabled,
    Value<String?> securityRecoveryQuestion = const Value.absent(),
    int? autoLockSeconds,
    bool? privacyHideAmounts,
    int? autoBackupFrequencyDays,
    Value<String?> lastBackupAt = const Value.absent(),
    int? reminderHour,
    String? updatedAt,
  }) => BusinessConfigRow(
    id: id ?? this.id,
    onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
    companyName: companyName ?? this.companyName,
    logoPath: logoPath.present ? logoPath.value : this.logoPath,
    countryName: countryName ?? this.countryName,
    phoneCountryCode: phoneCountryCode ?? this.phoneCountryCode,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    currencyCode: currencyCode ?? this.currencyCode,
    address: address.present ? address.value : this.address,
    socialLinks: socialLinks.present ? socialLinks.value : this.socialLinks,
    thankYouMessage: thankYouMessage ?? this.thankYouMessage,
    themeMode: themeMode ?? this.themeMode,
    themePaletteId: themePaletteId ?? this.themePaletteId,
    securityEnabled: securityEnabled ?? this.securityEnabled,
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    securityRecoveryQuestion: securityRecoveryQuestion.present
        ? securityRecoveryQuestion.value
        : this.securityRecoveryQuestion,
    autoLockSeconds: autoLockSeconds ?? this.autoLockSeconds,
    privacyHideAmounts: privacyHideAmounts ?? this.privacyHideAmounts,
    autoBackupFrequencyDays:
        autoBackupFrequencyDays ?? this.autoBackupFrequencyDays,
    lastBackupAt: lastBackupAt.present ? lastBackupAt.value : this.lastBackupAt,
    reminderHour: reminderHour ?? this.reminderHour,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BusinessConfigRow copyWithCompanion(BusinessConfigsCompanion data) {
    return BusinessConfigRow(
      id: data.id.present ? data.id.value : this.id,
      onboardingCompleted: data.onboardingCompleted.present
          ? data.onboardingCompleted.value
          : this.onboardingCompleted,
      companyName: data.companyName.present
          ? data.companyName.value
          : this.companyName,
      logoPath: data.logoPath.present ? data.logoPath.value : this.logoPath,
      countryName: data.countryName.present
          ? data.countryName.value
          : this.countryName,
      phoneCountryCode: data.phoneCountryCode.present
          ? data.phoneCountryCode.value
          : this.phoneCountryCode,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      currencyCode: data.currencyCode.present
          ? data.currencyCode.value
          : this.currencyCode,
      address: data.address.present ? data.address.value : this.address,
      socialLinks: data.socialLinks.present
          ? data.socialLinks.value
          : this.socialLinks,
      thankYouMessage: data.thankYouMessage.present
          ? data.thankYouMessage.value
          : this.thankYouMessage,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      themePaletteId: data.themePaletteId.present
          ? data.themePaletteId.value
          : this.themePaletteId,
      securityEnabled: data.securityEnabled.present
          ? data.securityEnabled.value
          : this.securityEnabled,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
      securityRecoveryQuestion: data.securityRecoveryQuestion.present
          ? data.securityRecoveryQuestion.value
          : this.securityRecoveryQuestion,
      autoLockSeconds: data.autoLockSeconds.present
          ? data.autoLockSeconds.value
          : this.autoLockSeconds,
      privacyHideAmounts: data.privacyHideAmounts.present
          ? data.privacyHideAmounts.value
          : this.privacyHideAmounts,
      autoBackupFrequencyDays: data.autoBackupFrequencyDays.present
          ? data.autoBackupFrequencyDays.value
          : this.autoBackupFrequencyDays,
      lastBackupAt: data.lastBackupAt.present
          ? data.lastBackupAt.value
          : this.lastBackupAt,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BusinessConfigRow(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('companyName: $companyName, ')
          ..write('logoPath: $logoPath, ')
          ..write('countryName: $countryName, ')
          ..write('phoneCountryCode: $phoneCountryCode, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('address: $address, ')
          ..write('socialLinks: $socialLinks, ')
          ..write('thankYouMessage: $thankYouMessage, ')
          ..write('themeMode: $themeMode, ')
          ..write('themePaletteId: $themePaletteId, ')
          ..write('securityEnabled: $securityEnabled, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('securityRecoveryQuestion: $securityRecoveryQuestion, ')
          ..write('autoLockSeconds: $autoLockSeconds, ')
          ..write('privacyHideAmounts: $privacyHideAmounts, ')
          ..write('autoBackupFrequencyDays: $autoBackupFrequencyDays, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    onboardingCompleted,
    companyName,
    logoPath,
    countryName,
    phoneCountryCode,
    phoneNumber,
    currencyCode,
    address,
    socialLinks,
    thankYouMessage,
    themeMode,
    themePaletteId,
    securityEnabled,
    biometricEnabled,
    securityRecoveryQuestion,
    autoLockSeconds,
    privacyHideAmounts,
    autoBackupFrequencyDays,
    lastBackupAt,
    reminderHour,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BusinessConfigRow &&
          other.id == this.id &&
          other.onboardingCompleted == this.onboardingCompleted &&
          other.companyName == this.companyName &&
          other.logoPath == this.logoPath &&
          other.countryName == this.countryName &&
          other.phoneCountryCode == this.phoneCountryCode &&
          other.phoneNumber == this.phoneNumber &&
          other.currencyCode == this.currencyCode &&
          other.address == this.address &&
          other.socialLinks == this.socialLinks &&
          other.thankYouMessage == this.thankYouMessage &&
          other.themeMode == this.themeMode &&
          other.themePaletteId == this.themePaletteId &&
          other.securityEnabled == this.securityEnabled &&
          other.biometricEnabled == this.biometricEnabled &&
          other.securityRecoveryQuestion == this.securityRecoveryQuestion &&
          other.autoLockSeconds == this.autoLockSeconds &&
          other.privacyHideAmounts == this.privacyHideAmounts &&
          other.autoBackupFrequencyDays == this.autoBackupFrequencyDays &&
          other.lastBackupAt == this.lastBackupAt &&
          other.reminderHour == this.reminderHour &&
          other.updatedAt == this.updatedAt);
}

class BusinessConfigsCompanion extends UpdateCompanion<BusinessConfigRow> {
  final Value<int> id;
  final Value<bool> onboardingCompleted;
  final Value<String> companyName;
  final Value<String?> logoPath;
  final Value<String> countryName;
  final Value<String> phoneCountryCode;
  final Value<String> phoneNumber;
  final Value<String> currencyCode;
  final Value<String?> address;
  final Value<String?> socialLinks;
  final Value<String> thankYouMessage;
  final Value<String> themeMode;
  final Value<String> themePaletteId;
  final Value<bool> securityEnabled;
  final Value<bool> biometricEnabled;
  final Value<String?> securityRecoveryQuestion;
  final Value<int> autoLockSeconds;
  final Value<bool> privacyHideAmounts;
  final Value<int> autoBackupFrequencyDays;
  final Value<String?> lastBackupAt;
  final Value<int> reminderHour;
  final Value<String> updatedAt;
  const BusinessConfigsCompanion({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.companyName = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.countryName = const Value.absent(),
    this.phoneCountryCode = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.address = const Value.absent(),
    this.socialLinks = const Value.absent(),
    this.thankYouMessage = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.themePaletteId = const Value.absent(),
    this.securityEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.securityRecoveryQuestion = const Value.absent(),
    this.autoLockSeconds = const Value.absent(),
    this.privacyHideAmounts = const Value.absent(),
    this.autoBackupFrequencyDays = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BusinessConfigsCompanion.insert({
    this.id = const Value.absent(),
    this.onboardingCompleted = const Value.absent(),
    this.companyName = const Value.absent(),
    this.logoPath = const Value.absent(),
    this.countryName = const Value.absent(),
    this.phoneCountryCode = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.currencyCode = const Value.absent(),
    this.address = const Value.absent(),
    this.socialLinks = const Value.absent(),
    this.thankYouMessage = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.themePaletteId = const Value.absent(),
    this.securityEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.securityRecoveryQuestion = const Value.absent(),
    this.autoLockSeconds = const Value.absent(),
    this.privacyHideAmounts = const Value.absent(),
    this.autoBackupFrequencyDays = const Value.absent(),
    this.lastBackupAt = const Value.absent(),
    this.reminderHour = const Value.absent(),
    required String updatedAt,
  }) : updatedAt = Value(updatedAt);
  static Insertable<BusinessConfigRow> custom({
    Expression<int>? id,
    Expression<bool>? onboardingCompleted,
    Expression<String>? companyName,
    Expression<String>? logoPath,
    Expression<String>? countryName,
    Expression<String>? phoneCountryCode,
    Expression<String>? phoneNumber,
    Expression<String>? currencyCode,
    Expression<String>? address,
    Expression<String>? socialLinks,
    Expression<String>? thankYouMessage,
    Expression<String>? themeMode,
    Expression<String>? themePaletteId,
    Expression<bool>? securityEnabled,
    Expression<bool>? biometricEnabled,
    Expression<String>? securityRecoveryQuestion,
    Expression<int>? autoLockSeconds,
    Expression<bool>? privacyHideAmounts,
    Expression<int>? autoBackupFrequencyDays,
    Expression<String>? lastBackupAt,
    Expression<int>? reminderHour,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (onboardingCompleted != null)
        'onboarding_completed': onboardingCompleted,
      if (companyName != null) 'company_name': companyName,
      if (logoPath != null) 'logo_path': logoPath,
      if (countryName != null) 'country_name': countryName,
      if (phoneCountryCode != null) 'phone_country_code': phoneCountryCode,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (currencyCode != null) 'currency_code': currencyCode,
      if (address != null) 'address': address,
      if (socialLinks != null) 'social_links': socialLinks,
      if (thankYouMessage != null) 'thank_you_message': thankYouMessage,
      if (themeMode != null) 'theme_mode': themeMode,
      if (themePaletteId != null) 'theme_palette_id': themePaletteId,
      if (securityEnabled != null) 'security_enabled': securityEnabled,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
      if (securityRecoveryQuestion != null)
        'security_recovery_question': securityRecoveryQuestion,
      if (autoLockSeconds != null) 'auto_lock_seconds': autoLockSeconds,
      if (privacyHideAmounts != null)
        'privacy_hide_amounts': privacyHideAmounts,
      if (autoBackupFrequencyDays != null)
        'auto_backup_frequency_days': autoBackupFrequencyDays,
      if (lastBackupAt != null) 'last_backup_at': lastBackupAt,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BusinessConfigsCompanion copyWith({
    Value<int>? id,
    Value<bool>? onboardingCompleted,
    Value<String>? companyName,
    Value<String?>? logoPath,
    Value<String>? countryName,
    Value<String>? phoneCountryCode,
    Value<String>? phoneNumber,
    Value<String>? currencyCode,
    Value<String?>? address,
    Value<String?>? socialLinks,
    Value<String>? thankYouMessage,
    Value<String>? themeMode,
    Value<String>? themePaletteId,
    Value<bool>? securityEnabled,
    Value<bool>? biometricEnabled,
    Value<String?>? securityRecoveryQuestion,
    Value<int>? autoLockSeconds,
    Value<bool>? privacyHideAmounts,
    Value<int>? autoBackupFrequencyDays,
    Value<String?>? lastBackupAt,
    Value<int>? reminderHour,
    Value<String>? updatedAt,
  }) {
    return BusinessConfigsCompanion(
      id: id ?? this.id,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      companyName: companyName ?? this.companyName,
      logoPath: logoPath ?? this.logoPath,
      countryName: countryName ?? this.countryName,
      phoneCountryCode: phoneCountryCode ?? this.phoneCountryCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      currencyCode: currencyCode ?? this.currencyCode,
      address: address ?? this.address,
      socialLinks: socialLinks ?? this.socialLinks,
      thankYouMessage: thankYouMessage ?? this.thankYouMessage,
      themeMode: themeMode ?? this.themeMode,
      themePaletteId: themePaletteId ?? this.themePaletteId,
      securityEnabled: securityEnabled ?? this.securityEnabled,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      securityRecoveryQuestion:
          securityRecoveryQuestion ?? this.securityRecoveryQuestion,
      autoLockSeconds: autoLockSeconds ?? this.autoLockSeconds,
      privacyHideAmounts: privacyHideAmounts ?? this.privacyHideAmounts,
      autoBackupFrequencyDays:
          autoBackupFrequencyDays ?? this.autoBackupFrequencyDays,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      reminderHour: reminderHour ?? this.reminderHour,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (onboardingCompleted.present) {
      map['onboarding_completed'] = Variable<bool>(onboardingCompleted.value);
    }
    if (companyName.present) {
      map['company_name'] = Variable<String>(companyName.value);
    }
    if (logoPath.present) {
      map['logo_path'] = Variable<String>(logoPath.value);
    }
    if (countryName.present) {
      map['country_name'] = Variable<String>(countryName.value);
    }
    if (phoneCountryCode.present) {
      map['phone_country_code'] = Variable<String>(phoneCountryCode.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (currencyCode.present) {
      map['currency_code'] = Variable<String>(currencyCode.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (socialLinks.present) {
      map['social_links'] = Variable<String>(socialLinks.value);
    }
    if (thankYouMessage.present) {
      map['thank_you_message'] = Variable<String>(thankYouMessage.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (themePaletteId.present) {
      map['theme_palette_id'] = Variable<String>(themePaletteId.value);
    }
    if (securityEnabled.present) {
      map['security_enabled'] = Variable<bool>(securityEnabled.value);
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    if (securityRecoveryQuestion.present) {
      map['security_recovery_question'] = Variable<String>(
        securityRecoveryQuestion.value,
      );
    }
    if (autoLockSeconds.present) {
      map['auto_lock_seconds'] = Variable<int>(autoLockSeconds.value);
    }
    if (privacyHideAmounts.present) {
      map['privacy_hide_amounts'] = Variable<bool>(privacyHideAmounts.value);
    }
    if (autoBackupFrequencyDays.present) {
      map['auto_backup_frequency_days'] = Variable<int>(
        autoBackupFrequencyDays.value,
      );
    }
    if (lastBackupAt.present) {
      map['last_backup_at'] = Variable<String>(lastBackupAt.value);
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BusinessConfigsCompanion(')
          ..write('id: $id, ')
          ..write('onboardingCompleted: $onboardingCompleted, ')
          ..write('companyName: $companyName, ')
          ..write('logoPath: $logoPath, ')
          ..write('countryName: $countryName, ')
          ..write('phoneCountryCode: $phoneCountryCode, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('currencyCode: $currencyCode, ')
          ..write('address: $address, ')
          ..write('socialLinks: $socialLinks, ')
          ..write('thankYouMessage: $thankYouMessage, ')
          ..write('themeMode: $themeMode, ')
          ..write('themePaletteId: $themePaletteId, ')
          ..write('securityEnabled: $securityEnabled, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('securityRecoveryQuestion: $securityRecoveryQuestion, ')
          ..write('autoLockSeconds: $autoLockSeconds, ')
          ..write('privacyHideAmounts: $privacyHideAmounts, ')
          ..write('autoBackupFrequencyDays: $autoBackupFrequencyDays, ')
          ..write('lastBackupAt: $lastBackupAt, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $BankAccountsTable extends BankAccounts
    with TableInfo<$BankAccountsTable, BankAccountRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $BankAccountsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _bankNameMeta = const VerificationMeta(
    'bankName',
  );
  @override
  late final GeneratedColumn<String> bankName = GeneratedColumn<String>(
    'bank_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _accountTypeMeta = const VerificationMeta(
    'accountType',
  );
  @override
  late final GeneratedColumn<String> accountType = GeneratedColumn<String>(
    'account_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Ahorros'),
  );
  static const VerificationMeta _accountNumberMeta = const VerificationMeta(
    'accountNumber',
  );
  @override
  late final GeneratedColumn<String> accountNumber = GeneratedColumn<String>(
    'account_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _holderNameMeta = const VerificationMeta(
    'holderName',
  );
  @override
  late final GeneratedColumn<String> holderName = GeneratedColumn<String>(
    'holder_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _holderIdDocMeta = const VerificationMeta(
    'holderIdDoc',
  );
  @override
  late final GeneratedColumn<String> holderIdDoc = GeneratedColumn<String>(
    'holder_id_doc',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPrimaryMeta = const VerificationMeta(
    'isPrimary',
  );
  @override
  late final GeneratedColumn<bool> isPrimary = GeneratedColumn<bool>(
    'is_primary',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_primary" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    bankName,
    accountType,
    accountNumber,
    holderName,
    holderIdDoc,
    isPrimary,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'bank_accounts';
  @override
  VerificationContext validateIntegrity(
    Insertable<BankAccountRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('bank_name')) {
      context.handle(
        _bankNameMeta,
        bankName.isAcceptableOrUnknown(data['bank_name']!, _bankNameMeta),
      );
    } else if (isInserting) {
      context.missing(_bankNameMeta);
    }
    if (data.containsKey('account_type')) {
      context.handle(
        _accountTypeMeta,
        accountType.isAcceptableOrUnknown(
          data['account_type']!,
          _accountTypeMeta,
        ),
      );
    }
    if (data.containsKey('account_number')) {
      context.handle(
        _accountNumberMeta,
        accountNumber.isAcceptableOrUnknown(
          data['account_number']!,
          _accountNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_accountNumberMeta);
    }
    if (data.containsKey('holder_name')) {
      context.handle(
        _holderNameMeta,
        holderName.isAcceptableOrUnknown(data['holder_name']!, _holderNameMeta),
      );
    } else if (isInserting) {
      context.missing(_holderNameMeta);
    }
    if (data.containsKey('holder_id_doc')) {
      context.handle(
        _holderIdDocMeta,
        holderIdDoc.isAcceptableOrUnknown(
          data['holder_id_doc']!,
          _holderIdDocMeta,
        ),
      );
    }
    if (data.containsKey('is_primary')) {
      context.handle(
        _isPrimaryMeta,
        isPrimary.isAcceptableOrUnknown(data['is_primary']!, _isPrimaryMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  BankAccountRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return BankAccountRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      bankName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bank_name'],
      )!,
      accountType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_type'],
      )!,
      accountNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_number'],
      )!,
      holderName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}holder_name'],
      )!,
      holderIdDoc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}holder_id_doc'],
      ),
      isPrimary: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_primary'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $BankAccountsTable createAlias(String alias) {
    return $BankAccountsTable(attachedDatabase, alias);
  }
}

class BankAccountRow extends DataClass implements Insertable<BankAccountRow> {
  final int id;
  final String uuid;
  final String bankName;
  final String accountType;
  final String accountNumber;
  final String holderName;
  final String? holderIdDoc;
  final bool isPrimary;
  final bool isDeleted;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  const BankAccountRow({
    required this.id,
    required this.uuid,
    required this.bankName,
    required this.accountType,
    required this.accountNumber,
    required this.holderName,
    this.holderIdDoc,
    required this.isPrimary,
    required this.isDeleted,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['bank_name'] = Variable<String>(bankName);
    map['account_type'] = Variable<String>(accountType);
    map['account_number'] = Variable<String>(accountNumber);
    map['holder_name'] = Variable<String>(holderName);
    if (!nullToAbsent || holderIdDoc != null) {
      map['holder_id_doc'] = Variable<String>(holderIdDoc);
    }
    map['is_primary'] = Variable<bool>(isPrimary);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  BankAccountsCompanion toCompanion(bool nullToAbsent) {
    return BankAccountsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      bankName: Value(bankName),
      accountType: Value(accountType),
      accountNumber: Value(accountNumber),
      holderName: Value(holderName),
      holderIdDoc: holderIdDoc == null && nullToAbsent
          ? const Value.absent()
          : Value(holderIdDoc),
      isPrimary: Value(isPrimary),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory BankAccountRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return BankAccountRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      bankName: serializer.fromJson<String>(json['bankName']),
      accountType: serializer.fromJson<String>(json['accountType']),
      accountNumber: serializer.fromJson<String>(json['accountNumber']),
      holderName: serializer.fromJson<String>(json['holderName']),
      holderIdDoc: serializer.fromJson<String?>(json['holderIdDoc']),
      isPrimary: serializer.fromJson<bool>(json['isPrimary']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'bankName': serializer.toJson<String>(bankName),
      'accountType': serializer.toJson<String>(accountType),
      'accountNumber': serializer.toJson<String>(accountNumber),
      'holderName': serializer.toJson<String>(holderName),
      'holderIdDoc': serializer.toJson<String?>(holderIdDoc),
      'isPrimary': serializer.toJson<bool>(isPrimary),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  BankAccountRow copyWith({
    int? id,
    String? uuid,
    String? bankName,
    String? accountType,
    String? accountNumber,
    String? holderName,
    Value<String?> holderIdDoc = const Value.absent(),
    bool? isPrimary,
    bool? isDeleted,
    Value<String?> deletedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => BankAccountRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    bankName: bankName ?? this.bankName,
    accountType: accountType ?? this.accountType,
    accountNumber: accountNumber ?? this.accountNumber,
    holderName: holderName ?? this.holderName,
    holderIdDoc: holderIdDoc.present ? holderIdDoc.value : this.holderIdDoc,
    isPrimary: isPrimary ?? this.isPrimary,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  BankAccountRow copyWithCompanion(BankAccountsCompanion data) {
    return BankAccountRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      bankName: data.bankName.present ? data.bankName.value : this.bankName,
      accountType: data.accountType.present
          ? data.accountType.value
          : this.accountType,
      accountNumber: data.accountNumber.present
          ? data.accountNumber.value
          : this.accountNumber,
      holderName: data.holderName.present
          ? data.holderName.value
          : this.holderName,
      holderIdDoc: data.holderIdDoc.present
          ? data.holderIdDoc.value
          : this.holderIdDoc,
      isPrimary: data.isPrimary.present ? data.isPrimary.value : this.isPrimary,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('BankAccountRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('bankName: $bankName, ')
          ..write('accountType: $accountType, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('holderName: $holderName, ')
          ..write('holderIdDoc: $holderIdDoc, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    bankName,
    accountType,
    accountNumber,
    holderName,
    holderIdDoc,
    isPrimary,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is BankAccountRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.bankName == this.bankName &&
          other.accountType == this.accountType &&
          other.accountNumber == this.accountNumber &&
          other.holderName == this.holderName &&
          other.holderIdDoc == this.holderIdDoc &&
          other.isPrimary == this.isPrimary &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class BankAccountsCompanion extends UpdateCompanion<BankAccountRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> bankName;
  final Value<String> accountType;
  final Value<String> accountNumber;
  final Value<String> holderName;
  final Value<String?> holderIdDoc;
  final Value<bool> isPrimary;
  final Value<bool> isDeleted;
  final Value<String?> deletedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const BankAccountsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.bankName = const Value.absent(),
    this.accountType = const Value.absent(),
    this.accountNumber = const Value.absent(),
    this.holderName = const Value.absent(),
    this.holderIdDoc = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  BankAccountsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required String bankName,
    this.accountType = const Value.absent(),
    required String accountNumber,
    required String holderName,
    this.holderIdDoc = const Value.absent(),
    this.isPrimary = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       bankName = Value(bankName),
       accountNumber = Value(accountNumber),
       holderName = Value(holderName),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<BankAccountRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? bankName,
    Expression<String>? accountType,
    Expression<String>? accountNumber,
    Expression<String>? holderName,
    Expression<String>? holderIdDoc,
    Expression<bool>? isPrimary,
    Expression<bool>? isDeleted,
    Expression<String>? deletedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (bankName != null) 'bank_name': bankName,
      if (accountType != null) 'account_type': accountType,
      if (accountNumber != null) 'account_number': accountNumber,
      if (holderName != null) 'holder_name': holderName,
      if (holderIdDoc != null) 'holder_id_doc': holderIdDoc,
      if (isPrimary != null) 'is_primary': isPrimary,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  BankAccountsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? bankName,
    Value<String>? accountType,
    Value<String>? accountNumber,
    Value<String>? holderName,
    Value<String?>? holderIdDoc,
    Value<bool>? isPrimary,
    Value<bool>? isDeleted,
    Value<String?>? deletedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return BankAccountsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      bankName: bankName ?? this.bankName,
      accountType: accountType ?? this.accountType,
      accountNumber: accountNumber ?? this.accountNumber,
      holderName: holderName ?? this.holderName,
      holderIdDoc: holderIdDoc ?? this.holderIdDoc,
      isPrimary: isPrimary ?? this.isPrimary,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (bankName.present) {
      map['bank_name'] = Variable<String>(bankName.value);
    }
    if (accountType.present) {
      map['account_type'] = Variable<String>(accountType.value);
    }
    if (accountNumber.present) {
      map['account_number'] = Variable<String>(accountNumber.value);
    }
    if (holderName.present) {
      map['holder_name'] = Variable<String>(holderName.value);
    }
    if (holderIdDoc.present) {
      map['holder_id_doc'] = Variable<String>(holderIdDoc.value);
    }
    if (isPrimary.present) {
      map['is_primary'] = Variable<bool>(isPrimary.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('BankAccountsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('bankName: $bankName, ')
          ..write('accountType: $accountType, ')
          ..write('accountNumber: $accountNumber, ')
          ..write('holderName: $holderName, ')
          ..write('holderIdDoc: $holderIdDoc, ')
          ..write('isPrimary: $isPrimary, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $MessageTemplatesTable extends MessageTemplates
    with TableInfo<$MessageTemplatesTable, MessageTemplateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessageTemplatesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _templateKeyMeta = const VerificationMeta(
    'templateKey',
  );
  @override
  late final GeneratedColumn<String> templateKey = GeneratedColumn<String>(
    'template_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bodyMeta = const VerificationMeta('body');
  @override
  late final GeneratedColumn<String> body = GeneratedColumn<String>(
    'body',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetModuleMeta = const VerificationMeta(
    'targetModule',
  );
  @override
  late final GeneratedColumn<String> targetModule = GeneratedColumn<String>(
    'target_module',
    aliasedName,
    false,
    check: () => targetModule.isIn(const ['VENTAS', 'COBROS', 'AMBOS']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('COBROS'),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    templateKey,
    title,
    body,
    targetModule,
    isActive,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'message_templates';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageTemplateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('template_key')) {
      context.handle(
        _templateKeyMeta,
        templateKey.isAcceptableOrUnknown(
          data['template_key']!,
          _templateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_templateKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('body')) {
      context.handle(
        _bodyMeta,
        body.isAcceptableOrUnknown(data['body']!, _bodyMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyMeta);
    }
    if (data.containsKey('target_module')) {
      context.handle(
        _targetModuleMeta,
        targetModule.isAcceptableOrUnknown(
          data['target_module']!,
          _targetModuleMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageTemplateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageTemplateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      templateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}template_key'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      body: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body'],
      )!,
      targetModule: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_module'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MessageTemplatesTable createAlias(String alias) {
    return $MessageTemplatesTable(attachedDatabase, alias);
  }
}

class MessageTemplateRow extends DataClass
    implements Insertable<MessageTemplateRow> {
  final int id;
  final String templateKey;
  final String title;
  final String body;
  final String targetModule;
  final bool isActive;
  final String updatedAt;
  const MessageTemplateRow({
    required this.id,
    required this.templateKey,
    required this.title,
    required this.body,
    required this.targetModule,
    required this.isActive,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['template_key'] = Variable<String>(templateKey);
    map['title'] = Variable<String>(title);
    map['body'] = Variable<String>(body);
    map['target_module'] = Variable<String>(targetModule);
    map['is_active'] = Variable<bool>(isActive);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  MessageTemplatesCompanion toCompanion(bool nullToAbsent) {
    return MessageTemplatesCompanion(
      id: Value(id),
      templateKey: Value(templateKey),
      title: Value(title),
      body: Value(body),
      targetModule: Value(targetModule),
      isActive: Value(isActive),
      updatedAt: Value(updatedAt),
    );
  }

  factory MessageTemplateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageTemplateRow(
      id: serializer.fromJson<int>(json['id']),
      templateKey: serializer.fromJson<String>(json['templateKey']),
      title: serializer.fromJson<String>(json['title']),
      body: serializer.fromJson<String>(json['body']),
      targetModule: serializer.fromJson<String>(json['targetModule']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'templateKey': serializer.toJson<String>(templateKey),
      'title': serializer.toJson<String>(title),
      'body': serializer.toJson<String>(body),
      'targetModule': serializer.toJson<String>(targetModule),
      'isActive': serializer.toJson<bool>(isActive),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  MessageTemplateRow copyWith({
    int? id,
    String? templateKey,
    String? title,
    String? body,
    String? targetModule,
    bool? isActive,
    String? updatedAt,
  }) => MessageTemplateRow(
    id: id ?? this.id,
    templateKey: templateKey ?? this.templateKey,
    title: title ?? this.title,
    body: body ?? this.body,
    targetModule: targetModule ?? this.targetModule,
    isActive: isActive ?? this.isActive,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MessageTemplateRow copyWithCompanion(MessageTemplatesCompanion data) {
    return MessageTemplateRow(
      id: data.id.present ? data.id.value : this.id,
      templateKey: data.templateKey.present
          ? data.templateKey.value
          : this.templateKey,
      title: data.title.present ? data.title.value : this.title,
      body: data.body.present ? data.body.value : this.body,
      targetModule: data.targetModule.present
          ? data.targetModule.value
          : this.targetModule,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageTemplateRow(')
          ..write('id: $id, ')
          ..write('templateKey: $templateKey, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('targetModule: $targetModule, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    templateKey,
    title,
    body,
    targetModule,
    isActive,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageTemplateRow &&
          other.id == this.id &&
          other.templateKey == this.templateKey &&
          other.title == this.title &&
          other.body == this.body &&
          other.targetModule == this.targetModule &&
          other.isActive == this.isActive &&
          other.updatedAt == this.updatedAt);
}

class MessageTemplatesCompanion extends UpdateCompanion<MessageTemplateRow> {
  final Value<int> id;
  final Value<String> templateKey;
  final Value<String> title;
  final Value<String> body;
  final Value<String> targetModule;
  final Value<bool> isActive;
  final Value<String> updatedAt;
  const MessageTemplatesCompanion({
    this.id = const Value.absent(),
    this.templateKey = const Value.absent(),
    this.title = const Value.absent(),
    this.body = const Value.absent(),
    this.targetModule = const Value.absent(),
    this.isActive = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  MessageTemplatesCompanion.insert({
    this.id = const Value.absent(),
    required String templateKey,
    required String title,
    required String body,
    this.targetModule = const Value.absent(),
    this.isActive = const Value.absent(),
    required String updatedAt,
  }) : templateKey = Value(templateKey),
       title = Value(title),
       body = Value(body),
       updatedAt = Value(updatedAt);
  static Insertable<MessageTemplateRow> custom({
    Expression<int>? id,
    Expression<String>? templateKey,
    Expression<String>? title,
    Expression<String>? body,
    Expression<String>? targetModule,
    Expression<bool>? isActive,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (templateKey != null) 'template_key': templateKey,
      if (title != null) 'title': title,
      if (body != null) 'body': body,
      if (targetModule != null) 'target_module': targetModule,
      if (isActive != null) 'is_active': isActive,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  MessageTemplatesCompanion copyWith({
    Value<int>? id,
    Value<String>? templateKey,
    Value<String>? title,
    Value<String>? body,
    Value<String>? targetModule,
    Value<bool>? isActive,
    Value<String>? updatedAt,
  }) {
    return MessageTemplatesCompanion(
      id: id ?? this.id,
      templateKey: templateKey ?? this.templateKey,
      title: title ?? this.title,
      body: body ?? this.body,
      targetModule: targetModule ?? this.targetModule,
      isActive: isActive ?? this.isActive,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (templateKey.present) {
      map['template_key'] = Variable<String>(templateKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (body.present) {
      map['body'] = Variable<String>(body.value);
    }
    if (targetModule.present) {
      map['target_module'] = Variable<String>(targetModule.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessageTemplatesCompanion(')
          ..write('id: $id, ')
          ..write('templateKey: $templateKey, ')
          ..write('title: $title, ')
          ..write('body: $body, ')
          ..write('targetModule: $targetModule, ')
          ..write('isActive: $isActive, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, CategoryRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    name,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoryRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoryRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoryRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class CategoryRow extends DataClass implements Insertable<CategoryRow> {
  final int id;
  final String uuid;
  final String name;
  final bool isDeleted;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  const CategoryRow({
    required this.id,
    required this.uuid,
    required this.name,
    required this.isDeleted,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      uuid: Value(uuid),
      name: Value(name),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CategoryRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoryRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  CategoryRow copyWith({
    int? id,
    String? uuid,
    String? name,
    bool? isDeleted,
    Value<String?> deletedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => CategoryRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CategoryRow copyWithCompanion(CategoriesCompanion data) {
    return CategoryRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoryRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, uuid, name, isDeleted, deletedAt, createdAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoryRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CategoriesCompanion extends UpdateCompanion<CategoryRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> name;
  final Value<bool> isDeleted;
  final Value<String?> deletedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required String name,
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CategoryRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<bool>? isDeleted,
    Expression<String>? deletedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? name,
    Value<bool>? isDeleted,
    Value<String?>? deletedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return CategoriesCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $PurchasesTable extends Purchases
    with TableInfo<$PurchasesTable, PurchaseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PurchasesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _sequenceNumberMeta = const VerificationMeta(
    'sequenceNumber',
  );
  @override
  late final GeneratedColumn<int> sequenceNumber = GeneratedColumn<int>(
    'sequence_number',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _purchaseDateMeta = const VerificationMeta(
    'purchaseDate',
  );
  @override
  late final GeneratedColumn<String> purchaseDate = GeneratedColumn<String>(
    'purchase_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    check: () => status.isIn(const ['HABILITADA', 'COMPLETADA', 'ANULADA']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('HABILITADA'),
  );
  static const VerificationMeta _allowsPartialPaymentsMeta =
      const VerificationMeta('allowsPartialPayments');
  @override
  late final GeneratedColumn<bool> allowsPartialPayments =
      GeneratedColumn<bool>(
        'allows_partial_payments',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("allows_partial_payments" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _additionalExpensesCentsMeta =
      const VerificationMeta('additionalExpensesCents');
  @override
  late final GeneratedColumn<int> additionalExpensesCents =
      GeneratedColumn<int>(
        'additional_expenses_cents',
        aliasedName,
        false,
        check: () =>
            ComparableExpr(additionalExpensesCents).isBiggerOrEqualValue(0),
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _additionalExpensesNoteMeta =
      const VerificationMeta('additionalExpensesNote');
  @override
  late final GeneratedColumn<String> additionalExpensesNote =
      GeneratedColumn<String>(
        'additional_expenses_note',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    sequenceNumber,
    categoryId,
    name,
    purchaseDate,
    status,
    allowsPartialPayments,
    additionalExpensesCents,
    additionalExpensesNote,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'purchases';
  @override
  VerificationContext validateIntegrity(
    Insertable<PurchaseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('sequence_number')) {
      context.handle(
        _sequenceNumberMeta,
        sequenceNumber.isAcceptableOrUnknown(
          data['sequence_number']!,
          _sequenceNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_sequenceNumberMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('purchase_date')) {
      context.handle(
        _purchaseDateMeta,
        purchaseDate.isAcceptableOrUnknown(
          data['purchase_date']!,
          _purchaseDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_purchaseDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('allows_partial_payments')) {
      context.handle(
        _allowsPartialPaymentsMeta,
        allowsPartialPayments.isAcceptableOrUnknown(
          data['allows_partial_payments']!,
          _allowsPartialPaymentsMeta,
        ),
      );
    }
    if (data.containsKey('additional_expenses_cents')) {
      context.handle(
        _additionalExpensesCentsMeta,
        additionalExpensesCents.isAcceptableOrUnknown(
          data['additional_expenses_cents']!,
          _additionalExpensesCentsMeta,
        ),
      );
    }
    if (data.containsKey('additional_expenses_note')) {
      context.handle(
        _additionalExpensesNoteMeta,
        additionalExpensesNote.isAcceptableOrUnknown(
          data['additional_expenses_note']!,
          _additionalExpensesNoteMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PurchaseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PurchaseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      sequenceNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sequence_number'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      purchaseDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}purchase_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      allowsPartialPayments: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allows_partial_payments'],
      )!,
      additionalExpensesCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}additional_expenses_cents'],
      )!,
      additionalExpensesNote: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}additional_expenses_note'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PurchasesTable createAlias(String alias) {
    return $PurchasesTable(attachedDatabase, alias);
  }
}

class PurchaseRow extends DataClass implements Insertable<PurchaseRow> {
  final int id;
  final String uuid;
  final int sequenceNumber;
  final int categoryId;
  final String name;
  final String purchaseDate;
  final String status;
  final bool allowsPartialPayments;
  final int additionalExpensesCents;
  final String? additionalExpensesNote;
  final String? notes;
  final bool isDeleted;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  const PurchaseRow({
    required this.id,
    required this.uuid,
    required this.sequenceNumber,
    required this.categoryId,
    required this.name,
    required this.purchaseDate,
    required this.status,
    required this.allowsPartialPayments,
    required this.additionalExpensesCents,
    this.additionalExpensesNote,
    this.notes,
    required this.isDeleted,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['sequence_number'] = Variable<int>(sequenceNumber);
    map['category_id'] = Variable<int>(categoryId);
    map['name'] = Variable<String>(name);
    map['purchase_date'] = Variable<String>(purchaseDate);
    map['status'] = Variable<String>(status);
    map['allows_partial_payments'] = Variable<bool>(allowsPartialPayments);
    map['additional_expenses_cents'] = Variable<int>(additionalExpensesCents);
    if (!nullToAbsent || additionalExpensesNote != null) {
      map['additional_expenses_note'] = Variable<String>(
        additionalExpensesNote,
      );
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  PurchasesCompanion toCompanion(bool nullToAbsent) {
    return PurchasesCompanion(
      id: Value(id),
      uuid: Value(uuid),
      sequenceNumber: Value(sequenceNumber),
      categoryId: Value(categoryId),
      name: Value(name),
      purchaseDate: Value(purchaseDate),
      status: Value(status),
      allowsPartialPayments: Value(allowsPartialPayments),
      additionalExpensesCents: Value(additionalExpensesCents),
      additionalExpensesNote: additionalExpensesNote == null && nullToAbsent
          ? const Value.absent()
          : Value(additionalExpensesNote),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory PurchaseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PurchaseRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      sequenceNumber: serializer.fromJson<int>(json['sequenceNumber']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      name: serializer.fromJson<String>(json['name']),
      purchaseDate: serializer.fromJson<String>(json['purchaseDate']),
      status: serializer.fromJson<String>(json['status']),
      allowsPartialPayments: serializer.fromJson<bool>(
        json['allowsPartialPayments'],
      ),
      additionalExpensesCents: serializer.fromJson<int>(
        json['additionalExpensesCents'],
      ),
      additionalExpensesNote: serializer.fromJson<String?>(
        json['additionalExpensesNote'],
      ),
      notes: serializer.fromJson<String?>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'sequenceNumber': serializer.toJson<int>(sequenceNumber),
      'categoryId': serializer.toJson<int>(categoryId),
      'name': serializer.toJson<String>(name),
      'purchaseDate': serializer.toJson<String>(purchaseDate),
      'status': serializer.toJson<String>(status),
      'allowsPartialPayments': serializer.toJson<bool>(allowsPartialPayments),
      'additionalExpensesCents': serializer.toJson<int>(
        additionalExpensesCents,
      ),
      'additionalExpensesNote': serializer.toJson<String?>(
        additionalExpensesNote,
      ),
      'notes': serializer.toJson<String?>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  PurchaseRow copyWith({
    int? id,
    String? uuid,
    int? sequenceNumber,
    int? categoryId,
    String? name,
    String? purchaseDate,
    String? status,
    bool? allowsPartialPayments,
    int? additionalExpensesCents,
    Value<String?> additionalExpensesNote = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isDeleted,
    Value<String?> deletedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => PurchaseRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    sequenceNumber: sequenceNumber ?? this.sequenceNumber,
    categoryId: categoryId ?? this.categoryId,
    name: name ?? this.name,
    purchaseDate: purchaseDate ?? this.purchaseDate,
    status: status ?? this.status,
    allowsPartialPayments: allowsPartialPayments ?? this.allowsPartialPayments,
    additionalExpensesCents:
        additionalExpensesCents ?? this.additionalExpensesCents,
    additionalExpensesNote: additionalExpensesNote.present
        ? additionalExpensesNote.value
        : this.additionalExpensesNote,
    notes: notes.present ? notes.value : this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PurchaseRow copyWithCompanion(PurchasesCompanion data) {
    return PurchaseRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      sequenceNumber: data.sequenceNumber.present
          ? data.sequenceNumber.value
          : this.sequenceNumber,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      name: data.name.present ? data.name.value : this.name,
      purchaseDate: data.purchaseDate.present
          ? data.purchaseDate.value
          : this.purchaseDate,
      status: data.status.present ? data.status.value : this.status,
      allowsPartialPayments: data.allowsPartialPayments.present
          ? data.allowsPartialPayments.value
          : this.allowsPartialPayments,
      additionalExpensesCents: data.additionalExpensesCents.present
          ? data.additionalExpensesCents.value
          : this.additionalExpensesCents,
      additionalExpensesNote: data.additionalExpensesNote.present
          ? data.additionalExpensesNote.value
          : this.additionalExpensesNote,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PurchaseRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('status: $status, ')
          ..write('allowsPartialPayments: $allowsPartialPayments, ')
          ..write('additionalExpensesCents: $additionalExpensesCents, ')
          ..write('additionalExpensesNote: $additionalExpensesNote, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    sequenceNumber,
    categoryId,
    name,
    purchaseDate,
    status,
    allowsPartialPayments,
    additionalExpensesCents,
    additionalExpensesNote,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PurchaseRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.sequenceNumber == this.sequenceNumber &&
          other.categoryId == this.categoryId &&
          other.name == this.name &&
          other.purchaseDate == this.purchaseDate &&
          other.status == this.status &&
          other.allowsPartialPayments == this.allowsPartialPayments &&
          other.additionalExpensesCents == this.additionalExpensesCents &&
          other.additionalExpensesNote == this.additionalExpensesNote &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class PurchasesCompanion extends UpdateCompanion<PurchaseRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> sequenceNumber;
  final Value<int> categoryId;
  final Value<String> name;
  final Value<String> purchaseDate;
  final Value<String> status;
  final Value<bool> allowsPartialPayments;
  final Value<int> additionalExpensesCents;
  final Value<String?> additionalExpensesNote;
  final Value<String?> notes;
  final Value<bool> isDeleted;
  final Value<String?> deletedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const PurchasesCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.sequenceNumber = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.name = const Value.absent(),
    this.purchaseDate = const Value.absent(),
    this.status = const Value.absent(),
    this.allowsPartialPayments = const Value.absent(),
    this.additionalExpensesCents = const Value.absent(),
    this.additionalExpensesNote = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  PurchasesCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int sequenceNumber,
    required int categoryId,
    required String name,
    required String purchaseDate,
    this.status = const Value.absent(),
    this.allowsPartialPayments = const Value.absent(),
    this.additionalExpensesCents = const Value.absent(),
    this.additionalExpensesNote = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       sequenceNumber = Value(sequenceNumber),
       categoryId = Value(categoryId),
       name = Value(name),
       purchaseDate = Value(purchaseDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<PurchaseRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? sequenceNumber,
    Expression<int>? categoryId,
    Expression<String>? name,
    Expression<String>? purchaseDate,
    Expression<String>? status,
    Expression<bool>? allowsPartialPayments,
    Expression<int>? additionalExpensesCents,
    Expression<String>? additionalExpensesNote,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? deletedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (sequenceNumber != null) 'sequence_number': sequenceNumber,
      if (categoryId != null) 'category_id': categoryId,
      if (name != null) 'name': name,
      if (purchaseDate != null) 'purchase_date': purchaseDate,
      if (status != null) 'status': status,
      if (allowsPartialPayments != null)
        'allows_partial_payments': allowsPartialPayments,
      if (additionalExpensesCents != null)
        'additional_expenses_cents': additionalExpensesCents,
      if (additionalExpensesNote != null)
        'additional_expenses_note': additionalExpensesNote,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  PurchasesCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? sequenceNumber,
    Value<int>? categoryId,
    Value<String>? name,
    Value<String>? purchaseDate,
    Value<String>? status,
    Value<bool>? allowsPartialPayments,
    Value<int>? additionalExpensesCents,
    Value<String?>? additionalExpensesNote,
    Value<String?>? notes,
    Value<bool>? isDeleted,
    Value<String?>? deletedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return PurchasesCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      sequenceNumber: sequenceNumber ?? this.sequenceNumber,
      categoryId: categoryId ?? this.categoryId,
      name: name ?? this.name,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      status: status ?? this.status,
      allowsPartialPayments:
          allowsPartialPayments ?? this.allowsPartialPayments,
      additionalExpensesCents:
          additionalExpensesCents ?? this.additionalExpensesCents,
      additionalExpensesNote:
          additionalExpensesNote ?? this.additionalExpensesNote,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (sequenceNumber.present) {
      map['sequence_number'] = Variable<int>(sequenceNumber.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (purchaseDate.present) {
      map['purchase_date'] = Variable<String>(purchaseDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (allowsPartialPayments.present) {
      map['allows_partial_payments'] = Variable<bool>(
        allowsPartialPayments.value,
      );
    }
    if (additionalExpensesCents.present) {
      map['additional_expenses_cents'] = Variable<int>(
        additionalExpensesCents.value,
      );
    }
    if (additionalExpensesNote.present) {
      map['additional_expenses_note'] = Variable<String>(
        additionalExpensesNote.value,
      );
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PurchasesCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('sequenceNumber: $sequenceNumber, ')
          ..write('categoryId: $categoryId, ')
          ..write('name: $name, ')
          ..write('purchaseDate: $purchaseDate, ')
          ..write('status: $status, ')
          ..write('allowsPartialPayments: $allowsPartialPayments, ')
          ..write('additionalExpensesCents: $additionalExpensesCents, ')
          ..write('additionalExpensesNote: $additionalExpensesNote, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $ProductsTable extends Products
    with TableInfo<$ProductsTable, ProductRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProductsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _purchaseIdMeta = const VerificationMeta(
    'purchaseId',
  );
  @override
  late final GeneratedColumn<int> purchaseId = GeneratedColumn<int>(
    'purchase_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchases (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categories (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _skuMeta = const VerificationMeta('sku');
  @override
  late final GeneratedColumn<String> sku = GeneratedColumn<String>(
    'sku',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  @override
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    check: () => gender.isIn(const ['MUJER', 'HOMBRE', 'UNISEX']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('MUJER'),
  );
  static const VerificationMeta _sizeMeta = const VerificationMeta('size');
  @override
  late final GeneratedColumn<String> size = GeneratedColumn<String>(
    'size',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _brandMeta = const VerificationMeta('brand');
  @override
  late final GeneratedColumn<String> brand = GeneratedColumn<String>(
    'brand',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _initialQtyMeta = const VerificationMeta(
    'initialQty',
  );
  @override
  late final GeneratedColumn<int> initialQty = GeneratedColumn<int>(
    'initial_qty',
    aliasedName,
    false,
    check: () => ComparableExpr(initialQty).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _costPriceCentsMeta = const VerificationMeta(
    'costPriceCents',
  );
  @override
  late final GeneratedColumn<int> costPriceCents = GeneratedColumn<int>(
    'cost_price_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(costPriceCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _salePriceCentsMeta = const VerificationMeta(
    'salePriceCents',
  );
  @override
  late final GeneratedColumn<int> salePriceCents = GeneratedColumn<int>(
    'sale_price_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(salePriceCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isPublicCatalogMeta = const VerificationMeta(
    'isPublicCatalog',
  );
  @override
  late final GeneratedColumn<bool> isPublicCatalog = GeneratedColumn<bool>(
    'is_public_catalog',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_public_catalog" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _imagePathMeta = const VerificationMeta(
    'imagePath',
  );
  @override
  late final GeneratedColumn<String> imagePath = GeneratedColumn<String>(
    'image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    purchaseId,
    categoryId,
    sku,
    name,
    gender,
    size,
    color,
    brand,
    initialQty,
    costPriceCents,
    salePriceCents,
    isPublicCatalog,
    imagePath,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'products';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProductRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('purchase_id')) {
      context.handle(
        _purchaseIdMeta,
        purchaseId.isAcceptableOrUnknown(data['purchase_id']!, _purchaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_purchaseIdMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('sku')) {
      context.handle(
        _skuMeta,
        sku.isAcceptableOrUnknown(data['sku']!, _skuMeta),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    }
    if (data.containsKey('size')) {
      context.handle(
        _sizeMeta,
        size.isAcceptableOrUnknown(data['size']!, _sizeMeta),
      );
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    }
    if (data.containsKey('brand')) {
      context.handle(
        _brandMeta,
        brand.isAcceptableOrUnknown(data['brand']!, _brandMeta),
      );
    }
    if (data.containsKey('initial_qty')) {
      context.handle(
        _initialQtyMeta,
        initialQty.isAcceptableOrUnknown(data['initial_qty']!, _initialQtyMeta),
      );
    }
    if (data.containsKey('cost_price_cents')) {
      context.handle(
        _costPriceCentsMeta,
        costPriceCents.isAcceptableOrUnknown(
          data['cost_price_cents']!,
          _costPriceCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_costPriceCentsMeta);
    }
    if (data.containsKey('sale_price_cents')) {
      context.handle(
        _salePriceCentsMeta,
        salePriceCents.isAcceptableOrUnknown(
          data['sale_price_cents']!,
          _salePriceCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_salePriceCentsMeta);
    }
    if (data.containsKey('is_public_catalog')) {
      context.handle(
        _isPublicCatalogMeta,
        isPublicCatalog.isAcceptableOrUnknown(
          data['is_public_catalog']!,
          _isPublicCatalogMeta,
        ),
      );
    }
    if (data.containsKey('image_path')) {
      context.handle(
        _imagePathMeta,
        imagePath.isAcceptableOrUnknown(data['image_path']!, _imagePathMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ProductRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProductRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      purchaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_id'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      sku: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sku'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      size: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}size'],
      ),
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      ),
      brand: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}brand'],
      ),
      initialQty: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}initial_qty'],
      )!,
      costPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cost_price_cents'],
      )!,
      salePriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sale_price_cents'],
      )!,
      isPublicCatalog: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_public_catalog'],
      )!,
      imagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProductsTable createAlias(String alias) {
    return $ProductsTable(attachedDatabase, alias);
  }
}

class ProductRow extends DataClass implements Insertable<ProductRow> {
  final int id;
  final String uuid;
  final int purchaseId;
  final int categoryId;
  final String? sku;
  final String name;
  final String gender;
  final String? size;
  final String? color;
  final String? brand;
  final int initialQty;
  final int costPriceCents;
  final int salePriceCents;
  final bool isPublicCatalog;
  final String? imagePath;
  final String? notes;
  final bool isDeleted;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  const ProductRow({
    required this.id,
    required this.uuid,
    required this.purchaseId,
    required this.categoryId,
    this.sku,
    required this.name,
    required this.gender,
    this.size,
    this.color,
    this.brand,
    required this.initialQty,
    required this.costPriceCents,
    required this.salePriceCents,
    required this.isPublicCatalog,
    this.imagePath,
    this.notes,
    required this.isDeleted,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['purchase_id'] = Variable<int>(purchaseId);
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || sku != null) {
      map['sku'] = Variable<String>(sku);
    }
    map['name'] = Variable<String>(name);
    map['gender'] = Variable<String>(gender);
    if (!nullToAbsent || size != null) {
      map['size'] = Variable<String>(size);
    }
    if (!nullToAbsent || color != null) {
      map['color'] = Variable<String>(color);
    }
    if (!nullToAbsent || brand != null) {
      map['brand'] = Variable<String>(brand);
    }
    map['initial_qty'] = Variable<int>(initialQty);
    map['cost_price_cents'] = Variable<int>(costPriceCents);
    map['sale_price_cents'] = Variable<int>(salePriceCents);
    map['is_public_catalog'] = Variable<bool>(isPublicCatalog);
    if (!nullToAbsent || imagePath != null) {
      map['image_path'] = Variable<String>(imagePath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  ProductsCompanion toCompanion(bool nullToAbsent) {
    return ProductsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      purchaseId: Value(purchaseId),
      categoryId: Value(categoryId),
      sku: sku == null && nullToAbsent ? const Value.absent() : Value(sku),
      name: Value(name),
      gender: Value(gender),
      size: size == null && nullToAbsent ? const Value.absent() : Value(size),
      color: color == null && nullToAbsent
          ? const Value.absent()
          : Value(color),
      brand: brand == null && nullToAbsent
          ? const Value.absent()
          : Value(brand),
      initialQty: Value(initialQty),
      costPriceCents: Value(costPriceCents),
      salePriceCents: Value(salePriceCents),
      isPublicCatalog: Value(isPublicCatalog),
      imagePath: imagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(imagePath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProductRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProductRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      purchaseId: serializer.fromJson<int>(json['purchaseId']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      sku: serializer.fromJson<String?>(json['sku']),
      name: serializer.fromJson<String>(json['name']),
      gender: serializer.fromJson<String>(json['gender']),
      size: serializer.fromJson<String?>(json['size']),
      color: serializer.fromJson<String?>(json['color']),
      brand: serializer.fromJson<String?>(json['brand']),
      initialQty: serializer.fromJson<int>(json['initialQty']),
      costPriceCents: serializer.fromJson<int>(json['costPriceCents']),
      salePriceCents: serializer.fromJson<int>(json['salePriceCents']),
      isPublicCatalog: serializer.fromJson<bool>(json['isPublicCatalog']),
      imagePath: serializer.fromJson<String?>(json['imagePath']),
      notes: serializer.fromJson<String?>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'purchaseId': serializer.toJson<int>(purchaseId),
      'categoryId': serializer.toJson<int>(categoryId),
      'sku': serializer.toJson<String?>(sku),
      'name': serializer.toJson<String>(name),
      'gender': serializer.toJson<String>(gender),
      'size': serializer.toJson<String?>(size),
      'color': serializer.toJson<String?>(color),
      'brand': serializer.toJson<String?>(brand),
      'initialQty': serializer.toJson<int>(initialQty),
      'costPriceCents': serializer.toJson<int>(costPriceCents),
      'salePriceCents': serializer.toJson<int>(salePriceCents),
      'isPublicCatalog': serializer.toJson<bool>(isPublicCatalog),
      'imagePath': serializer.toJson<String?>(imagePath),
      'notes': serializer.toJson<String?>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  ProductRow copyWith({
    int? id,
    String? uuid,
    int? purchaseId,
    int? categoryId,
    Value<String?> sku = const Value.absent(),
    String? name,
    String? gender,
    Value<String?> size = const Value.absent(),
    Value<String?> color = const Value.absent(),
    Value<String?> brand = const Value.absent(),
    int? initialQty,
    int? costPriceCents,
    int? salePriceCents,
    bool? isPublicCatalog,
    Value<String?> imagePath = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isDeleted,
    Value<String?> deletedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => ProductRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    purchaseId: purchaseId ?? this.purchaseId,
    categoryId: categoryId ?? this.categoryId,
    sku: sku.present ? sku.value : this.sku,
    name: name ?? this.name,
    gender: gender ?? this.gender,
    size: size.present ? size.value : this.size,
    color: color.present ? color.value : this.color,
    brand: brand.present ? brand.value : this.brand,
    initialQty: initialQty ?? this.initialQty,
    costPriceCents: costPriceCents ?? this.costPriceCents,
    salePriceCents: salePriceCents ?? this.salePriceCents,
    isPublicCatalog: isPublicCatalog ?? this.isPublicCatalog,
    imagePath: imagePath.present ? imagePath.value : this.imagePath,
    notes: notes.present ? notes.value : this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProductRow copyWithCompanion(ProductsCompanion data) {
    return ProductRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      purchaseId: data.purchaseId.present
          ? data.purchaseId.value
          : this.purchaseId,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      sku: data.sku.present ? data.sku.value : this.sku,
      name: data.name.present ? data.name.value : this.name,
      gender: data.gender.present ? data.gender.value : this.gender,
      size: data.size.present ? data.size.value : this.size,
      color: data.color.present ? data.color.value : this.color,
      brand: data.brand.present ? data.brand.value : this.brand,
      initialQty: data.initialQty.present
          ? data.initialQty.value
          : this.initialQty,
      costPriceCents: data.costPriceCents.present
          ? data.costPriceCents.value
          : this.costPriceCents,
      salePriceCents: data.salePriceCents.present
          ? data.salePriceCents.value
          : this.salePriceCents,
      isPublicCatalog: data.isPublicCatalog.present
          ? data.isPublicCatalog.value
          : this.isPublicCatalog,
      imagePath: data.imagePath.present ? data.imagePath.value : this.imagePath,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProductRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('categoryId: $categoryId, ')
          ..write('sku: $sku, ')
          ..write('name: $name, ')
          ..write('gender: $gender, ')
          ..write('size: $size, ')
          ..write('color: $color, ')
          ..write('brand: $brand, ')
          ..write('initialQty: $initialQty, ')
          ..write('costPriceCents: $costPriceCents, ')
          ..write('salePriceCents: $salePriceCents, ')
          ..write('isPublicCatalog: $isPublicCatalog, ')
          ..write('imagePath: $imagePath, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    purchaseId,
    categoryId,
    sku,
    name,
    gender,
    size,
    color,
    brand,
    initialQty,
    costPriceCents,
    salePriceCents,
    isPublicCatalog,
    imagePath,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProductRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.purchaseId == this.purchaseId &&
          other.categoryId == this.categoryId &&
          other.sku == this.sku &&
          other.name == this.name &&
          other.gender == this.gender &&
          other.size == this.size &&
          other.color == this.color &&
          other.brand == this.brand &&
          other.initialQty == this.initialQty &&
          other.costPriceCents == this.costPriceCents &&
          other.salePriceCents == this.salePriceCents &&
          other.isPublicCatalog == this.isPublicCatalog &&
          other.imagePath == this.imagePath &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ProductsCompanion extends UpdateCompanion<ProductRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> purchaseId;
  final Value<int> categoryId;
  final Value<String?> sku;
  final Value<String> name;
  final Value<String> gender;
  final Value<String?> size;
  final Value<String?> color;
  final Value<String?> brand;
  final Value<int> initialQty;
  final Value<int> costPriceCents;
  final Value<int> salePriceCents;
  final Value<bool> isPublicCatalog;
  final Value<String?> imagePath;
  final Value<String?> notes;
  final Value<bool> isDeleted;
  final Value<String?> deletedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const ProductsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.purchaseId = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.sku = const Value.absent(),
    this.name = const Value.absent(),
    this.gender = const Value.absent(),
    this.size = const Value.absent(),
    this.color = const Value.absent(),
    this.brand = const Value.absent(),
    this.initialQty = const Value.absent(),
    this.costPriceCents = const Value.absent(),
    this.salePriceCents = const Value.absent(),
    this.isPublicCatalog = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  ProductsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int purchaseId,
    required int categoryId,
    this.sku = const Value.absent(),
    required String name,
    this.gender = const Value.absent(),
    this.size = const Value.absent(),
    this.color = const Value.absent(),
    this.brand = const Value.absent(),
    this.initialQty = const Value.absent(),
    required int costPriceCents,
    required int salePriceCents,
    this.isPublicCatalog = const Value.absent(),
    this.imagePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       purchaseId = Value(purchaseId),
       categoryId = Value(categoryId),
       name = Value(name),
       costPriceCents = Value(costPriceCents),
       salePriceCents = Value(salePriceCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ProductRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? purchaseId,
    Expression<int>? categoryId,
    Expression<String>? sku,
    Expression<String>? name,
    Expression<String>? gender,
    Expression<String>? size,
    Expression<String>? color,
    Expression<String>? brand,
    Expression<int>? initialQty,
    Expression<int>? costPriceCents,
    Expression<int>? salePriceCents,
    Expression<bool>? isPublicCatalog,
    Expression<String>? imagePath,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? deletedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (purchaseId != null) 'purchase_id': purchaseId,
      if (categoryId != null) 'category_id': categoryId,
      if (sku != null) 'sku': sku,
      if (name != null) 'name': name,
      if (gender != null) 'gender': gender,
      if (size != null) 'size': size,
      if (color != null) 'color': color,
      if (brand != null) 'brand': brand,
      if (initialQty != null) 'initial_qty': initialQty,
      if (costPriceCents != null) 'cost_price_cents': costPriceCents,
      if (salePriceCents != null) 'sale_price_cents': salePriceCents,
      if (isPublicCatalog != null) 'is_public_catalog': isPublicCatalog,
      if (imagePath != null) 'image_path': imagePath,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  ProductsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? purchaseId,
    Value<int>? categoryId,
    Value<String?>? sku,
    Value<String>? name,
    Value<String>? gender,
    Value<String?>? size,
    Value<String?>? color,
    Value<String?>? brand,
    Value<int>? initialQty,
    Value<int>? costPriceCents,
    Value<int>? salePriceCents,
    Value<bool>? isPublicCatalog,
    Value<String?>? imagePath,
    Value<String?>? notes,
    Value<bool>? isDeleted,
    Value<String?>? deletedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return ProductsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      purchaseId: purchaseId ?? this.purchaseId,
      categoryId: categoryId ?? this.categoryId,
      sku: sku ?? this.sku,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      size: size ?? this.size,
      color: color ?? this.color,
      brand: brand ?? this.brand,
      initialQty: initialQty ?? this.initialQty,
      costPriceCents: costPriceCents ?? this.costPriceCents,
      salePriceCents: salePriceCents ?? this.salePriceCents,
      isPublicCatalog: isPublicCatalog ?? this.isPublicCatalog,
      imagePath: imagePath ?? this.imagePath,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (purchaseId.present) {
      map['purchase_id'] = Variable<int>(purchaseId.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (sku.present) {
      map['sku'] = Variable<String>(sku.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (size.present) {
      map['size'] = Variable<String>(size.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (brand.present) {
      map['brand'] = Variable<String>(brand.value);
    }
    if (initialQty.present) {
      map['initial_qty'] = Variable<int>(initialQty.value);
    }
    if (costPriceCents.present) {
      map['cost_price_cents'] = Variable<int>(costPriceCents.value);
    }
    if (salePriceCents.present) {
      map['sale_price_cents'] = Variable<int>(salePriceCents.value);
    }
    if (isPublicCatalog.present) {
      map['is_public_catalog'] = Variable<bool>(isPublicCatalog.value);
    }
    if (imagePath.present) {
      map['image_path'] = Variable<String>(imagePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProductsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('categoryId: $categoryId, ')
          ..write('sku: $sku, ')
          ..write('name: $name, ')
          ..write('gender: $gender, ')
          ..write('size: $size, ')
          ..write('color: $color, ')
          ..write('brand: $brand, ')
          ..write('initialQty: $initialQty, ')
          ..write('costPriceCents: $costPriceCents, ')
          ..write('salePriceCents: $salePriceCents, ')
          ..write('isPublicCatalog: $isPublicCatalog, ')
          ..write('imagePath: $imagePath, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $StockAdjustmentsTable extends StockAdjustments
    with TableInfo<$StockAdjustmentsTable, StockAdjustmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StockAdjustmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _purchaseIdMeta = const VerificationMeta(
    'purchaseId',
  );
  @override
  late final GeneratedColumn<int> purchaseId = GeneratedColumn<int>(
    'purchase_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchases (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _adjustmentTypeMeta = const VerificationMeta(
    'adjustmentType',
  );
  @override
  late final GeneratedColumn<String> adjustmentType = GeneratedColumn<String>(
    'adjustment_type',
    aliasedName,
    false,
    check: () =>
        adjustmentType.isIn(const ['USO_PROPIO', 'REGALO', 'MERMA_DANADO']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    check: () => ComparableExpr(quantity).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitCostSnapshotCentsMeta =
      const VerificationMeta('unitCostSnapshotCents');
  @override
  late final GeneratedColumn<int> unitCostSnapshotCents = GeneratedColumn<int>(
    'unit_cost_snapshot_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(unitCostSnapshotCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reasonMeta = const VerificationMeta('reason');
  @override
  late final GeneratedColumn<String> reason = GeneratedColumn<String>(
    'reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _adjustmentDateMeta = const VerificationMeta(
    'adjustmentDate',
  );
  @override
  late final GeneratedColumn<String> adjustmentDate = GeneratedColumn<String>(
    'adjustment_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    purchaseId,
    productId,
    adjustmentType,
    quantity,
    unitCostSnapshotCents,
    reason,
    adjustmentDate,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'stock_adjustments';
  @override
  VerificationContext validateIntegrity(
    Insertable<StockAdjustmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('purchase_id')) {
      context.handle(
        _purchaseIdMeta,
        purchaseId.isAcceptableOrUnknown(data['purchase_id']!, _purchaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_purchaseIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('adjustment_type')) {
      context.handle(
        _adjustmentTypeMeta,
        adjustmentType.isAcceptableOrUnknown(
          data['adjustment_type']!,
          _adjustmentTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_adjustmentTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit_cost_snapshot_cents')) {
      context.handle(
        _unitCostSnapshotCentsMeta,
        unitCostSnapshotCents.isAcceptableOrUnknown(
          data['unit_cost_snapshot_cents']!,
          _unitCostSnapshotCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitCostSnapshotCentsMeta);
    }
    if (data.containsKey('reason')) {
      context.handle(
        _reasonMeta,
        reason.isAcceptableOrUnknown(data['reason']!, _reasonMeta),
      );
    }
    if (data.containsKey('adjustment_date')) {
      context.handle(
        _adjustmentDateMeta,
        adjustmentDate.isAcceptableOrUnknown(
          data['adjustment_date']!,
          _adjustmentDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_adjustmentDateMeta);
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StockAdjustmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StockAdjustmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      purchaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      adjustmentType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}adjustment_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      unitCostSnapshotCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_cost_snapshot_cents'],
      )!,
      reason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reason'],
      ),
      adjustmentDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}adjustment_date'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $StockAdjustmentsTable createAlias(String alias) {
    return $StockAdjustmentsTable(attachedDatabase, alias);
  }
}

class StockAdjustmentRow extends DataClass
    implements Insertable<StockAdjustmentRow> {
  final int id;
  final String uuid;
  final int purchaseId;
  final int productId;
  final String adjustmentType;
  final int quantity;
  final int unitCostSnapshotCents;
  final String? reason;
  final String adjustmentDate;
  final bool isDeleted;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  const StockAdjustmentRow({
    required this.id,
    required this.uuid,
    required this.purchaseId,
    required this.productId,
    required this.adjustmentType,
    required this.quantity,
    required this.unitCostSnapshotCents,
    this.reason,
    required this.adjustmentDate,
    required this.isDeleted,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['purchase_id'] = Variable<int>(purchaseId);
    map['product_id'] = Variable<int>(productId);
    map['adjustment_type'] = Variable<String>(adjustmentType);
    map['quantity'] = Variable<int>(quantity);
    map['unit_cost_snapshot_cents'] = Variable<int>(unitCostSnapshotCents);
    if (!nullToAbsent || reason != null) {
      map['reason'] = Variable<String>(reason);
    }
    map['adjustment_date'] = Variable<String>(adjustmentDate);
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  StockAdjustmentsCompanion toCompanion(bool nullToAbsent) {
    return StockAdjustmentsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      purchaseId: Value(purchaseId),
      productId: Value(productId),
      adjustmentType: Value(adjustmentType),
      quantity: Value(quantity),
      unitCostSnapshotCents: Value(unitCostSnapshotCents),
      reason: reason == null && nullToAbsent
          ? const Value.absent()
          : Value(reason),
      adjustmentDate: Value(adjustmentDate),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory StockAdjustmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StockAdjustmentRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      purchaseId: serializer.fromJson<int>(json['purchaseId']),
      productId: serializer.fromJson<int>(json['productId']),
      adjustmentType: serializer.fromJson<String>(json['adjustmentType']),
      quantity: serializer.fromJson<int>(json['quantity']),
      unitCostSnapshotCents: serializer.fromJson<int>(
        json['unitCostSnapshotCents'],
      ),
      reason: serializer.fromJson<String?>(json['reason']),
      adjustmentDate: serializer.fromJson<String>(json['adjustmentDate']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'purchaseId': serializer.toJson<int>(purchaseId),
      'productId': serializer.toJson<int>(productId),
      'adjustmentType': serializer.toJson<String>(adjustmentType),
      'quantity': serializer.toJson<int>(quantity),
      'unitCostSnapshotCents': serializer.toJson<int>(unitCostSnapshotCents),
      'reason': serializer.toJson<String?>(reason),
      'adjustmentDate': serializer.toJson<String>(adjustmentDate),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  StockAdjustmentRow copyWith({
    int? id,
    String? uuid,
    int? purchaseId,
    int? productId,
    String? adjustmentType,
    int? quantity,
    int? unitCostSnapshotCents,
    Value<String?> reason = const Value.absent(),
    String? adjustmentDate,
    bool? isDeleted,
    Value<String?> deletedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => StockAdjustmentRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    purchaseId: purchaseId ?? this.purchaseId,
    productId: productId ?? this.productId,
    adjustmentType: adjustmentType ?? this.adjustmentType,
    quantity: quantity ?? this.quantity,
    unitCostSnapshotCents: unitCostSnapshotCents ?? this.unitCostSnapshotCents,
    reason: reason.present ? reason.value : this.reason,
    adjustmentDate: adjustmentDate ?? this.adjustmentDate,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  StockAdjustmentRow copyWithCompanion(StockAdjustmentsCompanion data) {
    return StockAdjustmentRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      purchaseId: data.purchaseId.present
          ? data.purchaseId.value
          : this.purchaseId,
      productId: data.productId.present ? data.productId.value : this.productId,
      adjustmentType: data.adjustmentType.present
          ? data.adjustmentType.value
          : this.adjustmentType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unitCostSnapshotCents: data.unitCostSnapshotCents.present
          ? data.unitCostSnapshotCents.value
          : this.unitCostSnapshotCents,
      reason: data.reason.present ? data.reason.value : this.reason,
      adjustmentDate: data.adjustmentDate.present
          ? data.adjustmentDate.value
          : this.adjustmentDate,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StockAdjustmentRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('productId: $productId, ')
          ..write('adjustmentType: $adjustmentType, ')
          ..write('quantity: $quantity, ')
          ..write('unitCostSnapshotCents: $unitCostSnapshotCents, ')
          ..write('reason: $reason, ')
          ..write('adjustmentDate: $adjustmentDate, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    purchaseId,
    productId,
    adjustmentType,
    quantity,
    unitCostSnapshotCents,
    reason,
    adjustmentDate,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StockAdjustmentRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.purchaseId == this.purchaseId &&
          other.productId == this.productId &&
          other.adjustmentType == this.adjustmentType &&
          other.quantity == this.quantity &&
          other.unitCostSnapshotCents == this.unitCostSnapshotCents &&
          other.reason == this.reason &&
          other.adjustmentDate == this.adjustmentDate &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class StockAdjustmentsCompanion extends UpdateCompanion<StockAdjustmentRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> purchaseId;
  final Value<int> productId;
  final Value<String> adjustmentType;
  final Value<int> quantity;
  final Value<int> unitCostSnapshotCents;
  final Value<String?> reason;
  final Value<String> adjustmentDate;
  final Value<bool> isDeleted;
  final Value<String?> deletedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const StockAdjustmentsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.purchaseId = const Value.absent(),
    this.productId = const Value.absent(),
    this.adjustmentType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unitCostSnapshotCents = const Value.absent(),
    this.reason = const Value.absent(),
    this.adjustmentDate = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  StockAdjustmentsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int purchaseId,
    required int productId,
    required String adjustmentType,
    required int quantity,
    required int unitCostSnapshotCents,
    this.reason = const Value.absent(),
    required String adjustmentDate,
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       purchaseId = Value(purchaseId),
       productId = Value(productId),
       adjustmentType = Value(adjustmentType),
       quantity = Value(quantity),
       unitCostSnapshotCents = Value(unitCostSnapshotCents),
       adjustmentDate = Value(adjustmentDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<StockAdjustmentRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? purchaseId,
    Expression<int>? productId,
    Expression<String>? adjustmentType,
    Expression<int>? quantity,
    Expression<int>? unitCostSnapshotCents,
    Expression<String>? reason,
    Expression<String>? adjustmentDate,
    Expression<bool>? isDeleted,
    Expression<String>? deletedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (purchaseId != null) 'purchase_id': purchaseId,
      if (productId != null) 'product_id': productId,
      if (adjustmentType != null) 'adjustment_type': adjustmentType,
      if (quantity != null) 'quantity': quantity,
      if (unitCostSnapshotCents != null)
        'unit_cost_snapshot_cents': unitCostSnapshotCents,
      if (reason != null) 'reason': reason,
      if (adjustmentDate != null) 'adjustment_date': adjustmentDate,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  StockAdjustmentsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? purchaseId,
    Value<int>? productId,
    Value<String>? adjustmentType,
    Value<int>? quantity,
    Value<int>? unitCostSnapshotCents,
    Value<String?>? reason,
    Value<String>? adjustmentDate,
    Value<bool>? isDeleted,
    Value<String?>? deletedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return StockAdjustmentsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      purchaseId: purchaseId ?? this.purchaseId,
      productId: productId ?? this.productId,
      adjustmentType: adjustmentType ?? this.adjustmentType,
      quantity: quantity ?? this.quantity,
      unitCostSnapshotCents:
          unitCostSnapshotCents ?? this.unitCostSnapshotCents,
      reason: reason ?? this.reason,
      adjustmentDate: adjustmentDate ?? this.adjustmentDate,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (purchaseId.present) {
      map['purchase_id'] = Variable<int>(purchaseId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (adjustmentType.present) {
      map['adjustment_type'] = Variable<String>(adjustmentType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unitCostSnapshotCents.present) {
      map['unit_cost_snapshot_cents'] = Variable<int>(
        unitCostSnapshotCents.value,
      );
    }
    if (reason.present) {
      map['reason'] = Variable<String>(reason.value);
    }
    if (adjustmentDate.present) {
      map['adjustment_date'] = Variable<String>(adjustmentDate.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StockAdjustmentsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('productId: $productId, ')
          ..write('adjustmentType: $adjustmentType, ')
          ..write('quantity: $quantity, ')
          ..write('unitCostSnapshotCents: $unitCostSnapshotCents, ')
          ..write('reason: $reason, ')
          ..write('adjustmentDate: $adjustmentDate, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $CustomersTable extends Customers
    with TableInfo<$CustomersTable, CustomerRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _phoneCountryCodeMeta = const VerificationMeta(
    'phoneCountryCode',
  );
  @override
  late final GeneratedColumn<String> phoneCountryCode = GeneratedColumn<String>(
    'phone_country_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('+593'),
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  @override
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _addressMeta = const VerificationMeta(
    'address',
  );
  @override
  late final GeneratedColumn<String> address = GeneratedColumn<String>(
    'address',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    name,
    phoneCountryCode,
    phoneNumber,
    email,
    address,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'customers';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomerRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('phone_country_code')) {
      context.handle(
        _phoneCountryCodeMeta,
        phoneCountryCode.isAcceptableOrUnknown(
          data['phone_country_code']!,
          _phoneCountryCodeMeta,
        ),
      );
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('address')) {
      context.handle(
        _addressMeta,
        address.isAcceptableOrUnknown(data['address']!, _addressMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomerRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomerRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      phoneCountryCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_country_code'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      ),
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      address: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}address'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CustomersTable createAlias(String alias) {
    return $CustomersTable(attachedDatabase, alias);
  }
}

class CustomerRow extends DataClass implements Insertable<CustomerRow> {
  final int id;
  final String uuid;
  final String name;
  final String phoneCountryCode;
  final String? phoneNumber;
  final String? email;
  final String? address;
  final String? notes;
  final bool isDeleted;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  const CustomerRow({
    required this.id,
    required this.uuid,
    required this.name,
    required this.phoneCountryCode,
    this.phoneNumber,
    this.email,
    this.address,
    this.notes,
    required this.isDeleted,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['name'] = Variable<String>(name);
    map['phone_country_code'] = Variable<String>(phoneCountryCode);
    if (!nullToAbsent || phoneNumber != null) {
      map['phone_number'] = Variable<String>(phoneNumber);
    }
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || address != null) {
      map['address'] = Variable<String>(address);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  CustomersCompanion toCompanion(bool nullToAbsent) {
    return CustomersCompanion(
      id: Value(id),
      uuid: Value(uuid),
      name: Value(name),
      phoneCountryCode: Value(phoneCountryCode),
      phoneNumber: phoneNumber == null && nullToAbsent
          ? const Value.absent()
          : Value(phoneNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      address: address == null && nullToAbsent
          ? const Value.absent()
          : Value(address),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory CustomerRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomerRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      name: serializer.fromJson<String>(json['name']),
      phoneCountryCode: serializer.fromJson<String>(json['phoneCountryCode']),
      phoneNumber: serializer.fromJson<String?>(json['phoneNumber']),
      email: serializer.fromJson<String?>(json['email']),
      address: serializer.fromJson<String?>(json['address']),
      notes: serializer.fromJson<String?>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'name': serializer.toJson<String>(name),
      'phoneCountryCode': serializer.toJson<String>(phoneCountryCode),
      'phoneNumber': serializer.toJson<String?>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'address': serializer.toJson<String?>(address),
      'notes': serializer.toJson<String?>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  CustomerRow copyWith({
    int? id,
    String? uuid,
    String? name,
    String? phoneCountryCode,
    Value<String?> phoneNumber = const Value.absent(),
    Value<String?> email = const Value.absent(),
    Value<String?> address = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isDeleted,
    Value<String?> deletedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => CustomerRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    name: name ?? this.name,
    phoneCountryCode: phoneCountryCode ?? this.phoneCountryCode,
    phoneNumber: phoneNumber.present ? phoneNumber.value : this.phoneNumber,
    email: email.present ? email.value : this.email,
    address: address.present ? address.value : this.address,
    notes: notes.present ? notes.value : this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CustomerRow copyWithCompanion(CustomersCompanion data) {
    return CustomerRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      name: data.name.present ? data.name.value : this.name,
      phoneCountryCode: data.phoneCountryCode.present
          ? data.phoneCountryCode.value
          : this.phoneCountryCode,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      address: data.address.present ? data.address.value : this.address,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomerRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('phoneCountryCode: $phoneCountryCode, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    name,
    phoneCountryCode,
    phoneNumber,
    email,
    address,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomerRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.name == this.name &&
          other.phoneCountryCode == this.phoneCountryCode &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.address == this.address &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class CustomersCompanion extends UpdateCompanion<CustomerRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> name;
  final Value<String> phoneCountryCode;
  final Value<String?> phoneNumber;
  final Value<String?> email;
  final Value<String?> address;
  final Value<String?> notes;
  final Value<bool> isDeleted;
  final Value<String?> deletedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const CustomersCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.name = const Value.absent(),
    this.phoneCountryCode = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  CustomersCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required String name,
    this.phoneCountryCode = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.address = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<CustomerRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? name,
    Expression<String>? phoneCountryCode,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? address,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? deletedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (name != null) 'name': name,
      if (phoneCountryCode != null) 'phone_country_code': phoneCountryCode,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (address != null) 'address': address,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  CustomersCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? name,
    Value<String>? phoneCountryCode,
    Value<String?>? phoneNumber,
    Value<String?>? email,
    Value<String?>? address,
    Value<String?>? notes,
    Value<bool>? isDeleted,
    Value<String?>? deletedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return CustomersCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      name: name ?? this.name,
      phoneCountryCode: phoneCountryCode ?? this.phoneCountryCode,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      address: address ?? this.address,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (phoneCountryCode.present) {
      map['phone_country_code'] = Variable<String>(phoneCountryCode.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (address.present) {
      map['address'] = Variable<String>(address.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomersCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('name: $name, ')
          ..write('phoneCountryCode: $phoneCountryCode, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('address: $address, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SalesTable extends Sales with TableInfo<$SalesTable, SaleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _saleCodeMeta = const VerificationMeta(
    'saleCode',
  );
  @override
  late final GeneratedColumn<String> saleCode = GeneratedColumn<String>(
    'sale_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _customerIdMeta = const VerificationMeta(
    'customerId',
  );
  @override
  late final GeneratedColumn<int> customerId = GeneratedColumn<int>(
    'customer_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES customers (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _channelMeta = const VerificationMeta(
    'channel',
  );
  @override
  late final GeneratedColumn<String> channel = GeneratedColumn<String>(
    'channel',
    aliasedName,
    false,
    check: () => channel.isIn(const ['ADMIN_LOCAL', 'WEB_STORE']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ADMIN_LOCAL'),
  );
  static const VerificationMeta _saleDateMeta = const VerificationMeta(
    'saleDate',
  );
  @override
  late final GeneratedColumn<String> saleDate = GeneratedColumn<String>(
    'sale_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    check: () =>
        status.isIn(const ['PENDIENTE', 'EN_ABONOS', 'EFECTIVA', 'CANCELADA']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDIENTE'),
  );
  static const VerificationMeta _deliveryStatusMeta = const VerificationMeta(
    'deliveryStatus',
  );
  @override
  late final GeneratedColumn<String> deliveryStatus = GeneratedColumn<String>(
    'delivery_status',
    aliasedName,
    false,
    check: () => deliveryStatus.isIn(const ['POR_ENTREGAR', 'ENTREGADO']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('POR_ENTREGAR'),
  );
  static const VerificationMeta _deliveredAtMeta = const VerificationMeta(
    'deliveredAt',
  );
  @override
  late final GeneratedColumn<String> deliveredAt = GeneratedColumn<String>(
    'delivered_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isInstallmentMeta = const VerificationMeta(
    'isInstallment',
  );
  @override
  late final GeneratedColumn<bool> isInstallment = GeneratedColumn<bool>(
    'is_installment',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_installment" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _nextPaymentDateMeta = const VerificationMeta(
    'nextPaymentDate',
  );
  @override
  late final GeneratedColumn<String> nextPaymentDate = GeneratedColumn<String>(
    'next_payment_date',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _paymentMethodSummaryMeta =
      const VerificationMeta('paymentMethodSummary');
  @override
  late final GeneratedColumn<String> paymentMethodSummary =
      GeneratedColumn<String>(
        'payment_method_summary',
        aliasedName,
        false,
        check: () => paymentMethodSummary.isIn(const [
          'EFECTIVO',
          'TRANSFERENCIA',
          'MIXTO',
          'POR_DEFINIR',
        ]),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('POR_DEFINIR'),
      );
  static const VerificationMeta _orderDiscountTypeMeta = const VerificationMeta(
    'orderDiscountType',
  );
  @override
  late final GeneratedColumn<String> orderDiscountType =
      GeneratedColumn<String>(
        'order_discount_type',
        aliasedName,
        false,
        check: () => orderDiscountType.isIn(const ['NONE', 'FIXED', 'PERCENT']),
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('NONE'),
      );
  static const VerificationMeta _orderDiscountValueMeta =
      const VerificationMeta('orderDiscountValue');
  @override
  late final GeneratedColumn<double> orderDiscountValue =
      GeneratedColumn<double>(
        'order_discount_value',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _productsSubtotalCentsMeta =
      const VerificationMeta('productsSubtotalCents');
  @override
  late final GeneratedColumn<int> productsSubtotalCents = GeneratedColumn<int>(
    'products_subtotal_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(productsSubtotalCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _discountTotalCentsMeta =
      const VerificationMeta('discountTotalCents');
  @override
  late final GeneratedColumn<int> discountTotalCents = GeneratedColumn<int>(
    'discount_total_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(discountTotalCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _productsNetTotalCentsMeta =
      const VerificationMeta('productsNetTotalCents');
  @override
  late final GeneratedColumn<int> productsNetTotalCents = GeneratedColumn<int>(
    'products_net_total_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(productsNetTotalCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _shippingFeeCentsMeta = const VerificationMeta(
    'shippingFeeCents',
  );
  @override
  late final GeneratedColumn<int> shippingFeeCents = GeneratedColumn<int>(
    'shipping_fee_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(shippingFeeCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _grandTotalCentsMeta = const VerificationMeta(
    'grandTotalCents',
  );
  @override
  late final GeneratedColumn<int> grandTotalCents = GeneratedColumn<int>(
    'grand_total_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(grandTotalCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _paidAmountCentsMeta = const VerificationMeta(
    'paidAmountCents',
  );
  @override
  late final GeneratedColumn<int> paidAmountCents = GeneratedColumn<int>(
    'paid_amount_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(paidAmountCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _balanceDueCentsMeta = const VerificationMeta(
    'balanceDueCents',
  );
  @override
  late final GeneratedColumn<int> balanceDueCents = GeneratedColumn<int>(
    'balance_due_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(balanceDueCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confirmedAtMeta = const VerificationMeta(
    'confirmedAt',
  );
  @override
  late final GeneratedColumn<String> confirmedAt = GeneratedColumn<String>(
    'confirmed_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _cancellationReasonMeta =
      const VerificationMeta('cancellationReason');
  @override
  late final GeneratedColumn<String> cancellationReason =
      GeneratedColumn<String>(
        'cancellation_reason',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _cancelledAtMeta = const VerificationMeta(
    'cancelledAt',
  );
  @override
  late final GeneratedColumn<String> cancelledAt = GeneratedColumn<String>(
    'cancelled_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    saleCode,
    customerId,
    channel,
    saleDate,
    status,
    deliveryStatus,
    deliveredAt,
    isInstallment,
    nextPaymentDate,
    paymentMethodSummary,
    orderDiscountType,
    orderDiscountValue,
    productsSubtotalCents,
    discountTotalCents,
    productsNetTotalCents,
    shippingFeeCents,
    grandTotalCents,
    paidAmountCents,
    balanceDueCents,
    notes,
    confirmedAt,
    cancellationReason,
    cancelledAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sales';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('sale_code')) {
      context.handle(
        _saleCodeMeta,
        saleCode.isAcceptableOrUnknown(data['sale_code']!, _saleCodeMeta),
      );
    } else if (isInserting) {
      context.missing(_saleCodeMeta);
    }
    if (data.containsKey('customer_id')) {
      context.handle(
        _customerIdMeta,
        customerId.isAcceptableOrUnknown(data['customer_id']!, _customerIdMeta),
      );
    } else if (isInserting) {
      context.missing(_customerIdMeta);
    }
    if (data.containsKey('channel')) {
      context.handle(
        _channelMeta,
        channel.isAcceptableOrUnknown(data['channel']!, _channelMeta),
      );
    }
    if (data.containsKey('sale_date')) {
      context.handle(
        _saleDateMeta,
        saleDate.isAcceptableOrUnknown(data['sale_date']!, _saleDateMeta),
      );
    } else if (isInserting) {
      context.missing(_saleDateMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('delivery_status')) {
      context.handle(
        _deliveryStatusMeta,
        deliveryStatus.isAcceptableOrUnknown(
          data['delivery_status']!,
          _deliveryStatusMeta,
        ),
      );
    }
    if (data.containsKey('delivered_at')) {
      context.handle(
        _deliveredAtMeta,
        deliveredAt.isAcceptableOrUnknown(
          data['delivered_at']!,
          _deliveredAtMeta,
        ),
      );
    }
    if (data.containsKey('is_installment')) {
      context.handle(
        _isInstallmentMeta,
        isInstallment.isAcceptableOrUnknown(
          data['is_installment']!,
          _isInstallmentMeta,
        ),
      );
    }
    if (data.containsKey('next_payment_date')) {
      context.handle(
        _nextPaymentDateMeta,
        nextPaymentDate.isAcceptableOrUnknown(
          data['next_payment_date']!,
          _nextPaymentDateMeta,
        ),
      );
    }
    if (data.containsKey('payment_method_summary')) {
      context.handle(
        _paymentMethodSummaryMeta,
        paymentMethodSummary.isAcceptableOrUnknown(
          data['payment_method_summary']!,
          _paymentMethodSummaryMeta,
        ),
      );
    }
    if (data.containsKey('order_discount_type')) {
      context.handle(
        _orderDiscountTypeMeta,
        orderDiscountType.isAcceptableOrUnknown(
          data['order_discount_type']!,
          _orderDiscountTypeMeta,
        ),
      );
    }
    if (data.containsKey('order_discount_value')) {
      context.handle(
        _orderDiscountValueMeta,
        orderDiscountValue.isAcceptableOrUnknown(
          data['order_discount_value']!,
          _orderDiscountValueMeta,
        ),
      );
    }
    if (data.containsKey('products_subtotal_cents')) {
      context.handle(
        _productsSubtotalCentsMeta,
        productsSubtotalCents.isAcceptableOrUnknown(
          data['products_subtotal_cents']!,
          _productsSubtotalCentsMeta,
        ),
      );
    }
    if (data.containsKey('discount_total_cents')) {
      context.handle(
        _discountTotalCentsMeta,
        discountTotalCents.isAcceptableOrUnknown(
          data['discount_total_cents']!,
          _discountTotalCentsMeta,
        ),
      );
    }
    if (data.containsKey('products_net_total_cents')) {
      context.handle(
        _productsNetTotalCentsMeta,
        productsNetTotalCents.isAcceptableOrUnknown(
          data['products_net_total_cents']!,
          _productsNetTotalCentsMeta,
        ),
      );
    }
    if (data.containsKey('shipping_fee_cents')) {
      context.handle(
        _shippingFeeCentsMeta,
        shippingFeeCents.isAcceptableOrUnknown(
          data['shipping_fee_cents']!,
          _shippingFeeCentsMeta,
        ),
      );
    }
    if (data.containsKey('grand_total_cents')) {
      context.handle(
        _grandTotalCentsMeta,
        grandTotalCents.isAcceptableOrUnknown(
          data['grand_total_cents']!,
          _grandTotalCentsMeta,
        ),
      );
    }
    if (data.containsKey('paid_amount_cents')) {
      context.handle(
        _paidAmountCentsMeta,
        paidAmountCents.isAcceptableOrUnknown(
          data['paid_amount_cents']!,
          _paidAmountCentsMeta,
        ),
      );
    }
    if (data.containsKey('balance_due_cents')) {
      context.handle(
        _balanceDueCentsMeta,
        balanceDueCents.isAcceptableOrUnknown(
          data['balance_due_cents']!,
          _balanceDueCentsMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('confirmed_at')) {
      context.handle(
        _confirmedAtMeta,
        confirmedAt.isAcceptableOrUnknown(
          data['confirmed_at']!,
          _confirmedAtMeta,
        ),
      );
    }
    if (data.containsKey('cancellation_reason')) {
      context.handle(
        _cancellationReasonMeta,
        cancellationReason.isAcceptableOrUnknown(
          data['cancellation_reason']!,
          _cancellationReasonMeta,
        ),
      );
    }
    if (data.containsKey('cancelled_at')) {
      context.handle(
        _cancelledAtMeta,
        cancelledAt.isAcceptableOrUnknown(
          data['cancelled_at']!,
          _cancelledAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      saleCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_code'],
      )!,
      customerId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}customer_id'],
      )!,
      channel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel'],
      )!,
      saleDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sale_date'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      deliveryStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivery_status'],
      )!,
      deliveredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}delivered_at'],
      ),
      isInstallment: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_installment'],
      )!,
      nextPaymentDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_payment_date'],
      ),
      paymentMethodSummary: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method_summary'],
      )!,
      orderDiscountType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}order_discount_type'],
      )!,
      orderDiscountValue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}order_discount_value'],
      )!,
      productsSubtotalCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}products_subtotal_cents'],
      )!,
      discountTotalCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}discount_total_cents'],
      )!,
      productsNetTotalCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}products_net_total_cents'],
      )!,
      shippingFeeCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}shipping_fee_cents'],
      )!,
      grandTotalCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}grand_total_cents'],
      )!,
      paidAmountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_amount_cents'],
      )!,
      balanceDueCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}balance_due_cents'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      confirmedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confirmed_at'],
      ),
      cancellationReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cancellation_reason'],
      ),
      cancelledAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cancelled_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SalesTable createAlias(String alias) {
    return $SalesTable(attachedDatabase, alias);
  }
}

class SaleRow extends DataClass implements Insertable<SaleRow> {
  final int id;
  final String uuid;
  final String saleCode;
  final int customerId;
  final String channel;
  final String saleDate;
  final String status;
  final String deliveryStatus;
  final String? deliveredAt;
  final bool isInstallment;
  final String? nextPaymentDate;
  final String paymentMethodSummary;
  final String orderDiscountType;
  final double orderDiscountValue;
  final int productsSubtotalCents;
  final int discountTotalCents;
  final int productsNetTotalCents;
  final int shippingFeeCents;
  final int grandTotalCents;
  final int paidAmountCents;
  final int balanceDueCents;
  final String? notes;
  final String? confirmedAt;
  final String? cancellationReason;
  final String? cancelledAt;
  final String createdAt;
  final String updatedAt;
  const SaleRow({
    required this.id,
    required this.uuid,
    required this.saleCode,
    required this.customerId,
    required this.channel,
    required this.saleDate,
    required this.status,
    required this.deliveryStatus,
    this.deliveredAt,
    required this.isInstallment,
    this.nextPaymentDate,
    required this.paymentMethodSummary,
    required this.orderDiscountType,
    required this.orderDiscountValue,
    required this.productsSubtotalCents,
    required this.discountTotalCents,
    required this.productsNetTotalCents,
    required this.shippingFeeCents,
    required this.grandTotalCents,
    required this.paidAmountCents,
    required this.balanceDueCents,
    this.notes,
    this.confirmedAt,
    this.cancellationReason,
    this.cancelledAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['sale_code'] = Variable<String>(saleCode);
    map['customer_id'] = Variable<int>(customerId);
    map['channel'] = Variable<String>(channel);
    map['sale_date'] = Variable<String>(saleDate);
    map['status'] = Variable<String>(status);
    map['delivery_status'] = Variable<String>(deliveryStatus);
    if (!nullToAbsent || deliveredAt != null) {
      map['delivered_at'] = Variable<String>(deliveredAt);
    }
    map['is_installment'] = Variable<bool>(isInstallment);
    if (!nullToAbsent || nextPaymentDate != null) {
      map['next_payment_date'] = Variable<String>(nextPaymentDate);
    }
    map['payment_method_summary'] = Variable<String>(paymentMethodSummary);
    map['order_discount_type'] = Variable<String>(orderDiscountType);
    map['order_discount_value'] = Variable<double>(orderDiscountValue);
    map['products_subtotal_cents'] = Variable<int>(productsSubtotalCents);
    map['discount_total_cents'] = Variable<int>(discountTotalCents);
    map['products_net_total_cents'] = Variable<int>(productsNetTotalCents);
    map['shipping_fee_cents'] = Variable<int>(shippingFeeCents);
    map['grand_total_cents'] = Variable<int>(grandTotalCents);
    map['paid_amount_cents'] = Variable<int>(paidAmountCents);
    map['balance_due_cents'] = Variable<int>(balanceDueCents);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    if (!nullToAbsent || confirmedAt != null) {
      map['confirmed_at'] = Variable<String>(confirmedAt);
    }
    if (!nullToAbsent || cancellationReason != null) {
      map['cancellation_reason'] = Variable<String>(cancellationReason);
    }
    if (!nullToAbsent || cancelledAt != null) {
      map['cancelled_at'] = Variable<String>(cancelledAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SalesCompanion toCompanion(bool nullToAbsent) {
    return SalesCompanion(
      id: Value(id),
      uuid: Value(uuid),
      saleCode: Value(saleCode),
      customerId: Value(customerId),
      channel: Value(channel),
      saleDate: Value(saleDate),
      status: Value(status),
      deliveryStatus: Value(deliveryStatus),
      deliveredAt: deliveredAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deliveredAt),
      isInstallment: Value(isInstallment),
      nextPaymentDate: nextPaymentDate == null && nullToAbsent
          ? const Value.absent()
          : Value(nextPaymentDate),
      paymentMethodSummary: Value(paymentMethodSummary),
      orderDiscountType: Value(orderDiscountType),
      orderDiscountValue: Value(orderDiscountValue),
      productsSubtotalCents: Value(productsSubtotalCents),
      discountTotalCents: Value(discountTotalCents),
      productsNetTotalCents: Value(productsNetTotalCents),
      shippingFeeCents: Value(shippingFeeCents),
      grandTotalCents: Value(grandTotalCents),
      paidAmountCents: Value(paidAmountCents),
      balanceDueCents: Value(balanceDueCents),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      confirmedAt: confirmedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(confirmedAt),
      cancellationReason: cancellationReason == null && nullToAbsent
          ? const Value.absent()
          : Value(cancellationReason),
      cancelledAt: cancelledAt == null && nullToAbsent
          ? const Value.absent()
          : Value(cancelledAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SaleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      saleCode: serializer.fromJson<String>(json['saleCode']),
      customerId: serializer.fromJson<int>(json['customerId']),
      channel: serializer.fromJson<String>(json['channel']),
      saleDate: serializer.fromJson<String>(json['saleDate']),
      status: serializer.fromJson<String>(json['status']),
      deliveryStatus: serializer.fromJson<String>(json['deliveryStatus']),
      deliveredAt: serializer.fromJson<String?>(json['deliveredAt']),
      isInstallment: serializer.fromJson<bool>(json['isInstallment']),
      nextPaymentDate: serializer.fromJson<String?>(json['nextPaymentDate']),
      paymentMethodSummary: serializer.fromJson<String>(
        json['paymentMethodSummary'],
      ),
      orderDiscountType: serializer.fromJson<String>(json['orderDiscountType']),
      orderDiscountValue: serializer.fromJson<double>(
        json['orderDiscountValue'],
      ),
      productsSubtotalCents: serializer.fromJson<int>(
        json['productsSubtotalCents'],
      ),
      discountTotalCents: serializer.fromJson<int>(json['discountTotalCents']),
      productsNetTotalCents: serializer.fromJson<int>(
        json['productsNetTotalCents'],
      ),
      shippingFeeCents: serializer.fromJson<int>(json['shippingFeeCents']),
      grandTotalCents: serializer.fromJson<int>(json['grandTotalCents']),
      paidAmountCents: serializer.fromJson<int>(json['paidAmountCents']),
      balanceDueCents: serializer.fromJson<int>(json['balanceDueCents']),
      notes: serializer.fromJson<String?>(json['notes']),
      confirmedAt: serializer.fromJson<String?>(json['confirmedAt']),
      cancellationReason: serializer.fromJson<String?>(
        json['cancellationReason'],
      ),
      cancelledAt: serializer.fromJson<String?>(json['cancelledAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'saleCode': serializer.toJson<String>(saleCode),
      'customerId': serializer.toJson<int>(customerId),
      'channel': serializer.toJson<String>(channel),
      'saleDate': serializer.toJson<String>(saleDate),
      'status': serializer.toJson<String>(status),
      'deliveryStatus': serializer.toJson<String>(deliveryStatus),
      'deliveredAt': serializer.toJson<String?>(deliveredAt),
      'isInstallment': serializer.toJson<bool>(isInstallment),
      'nextPaymentDate': serializer.toJson<String?>(nextPaymentDate),
      'paymentMethodSummary': serializer.toJson<String>(paymentMethodSummary),
      'orderDiscountType': serializer.toJson<String>(orderDiscountType),
      'orderDiscountValue': serializer.toJson<double>(orderDiscountValue),
      'productsSubtotalCents': serializer.toJson<int>(productsSubtotalCents),
      'discountTotalCents': serializer.toJson<int>(discountTotalCents),
      'productsNetTotalCents': serializer.toJson<int>(productsNetTotalCents),
      'shippingFeeCents': serializer.toJson<int>(shippingFeeCents),
      'grandTotalCents': serializer.toJson<int>(grandTotalCents),
      'paidAmountCents': serializer.toJson<int>(paidAmountCents),
      'balanceDueCents': serializer.toJson<int>(balanceDueCents),
      'notes': serializer.toJson<String?>(notes),
      'confirmedAt': serializer.toJson<String?>(confirmedAt),
      'cancellationReason': serializer.toJson<String?>(cancellationReason),
      'cancelledAt': serializer.toJson<String?>(cancelledAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SaleRow copyWith({
    int? id,
    String? uuid,
    String? saleCode,
    int? customerId,
    String? channel,
    String? saleDate,
    String? status,
    String? deliveryStatus,
    Value<String?> deliveredAt = const Value.absent(),
    bool? isInstallment,
    Value<String?> nextPaymentDate = const Value.absent(),
    String? paymentMethodSummary,
    String? orderDiscountType,
    double? orderDiscountValue,
    int? productsSubtotalCents,
    int? discountTotalCents,
    int? productsNetTotalCents,
    int? shippingFeeCents,
    int? grandTotalCents,
    int? paidAmountCents,
    int? balanceDueCents,
    Value<String?> notes = const Value.absent(),
    Value<String?> confirmedAt = const Value.absent(),
    Value<String?> cancellationReason = const Value.absent(),
    Value<String?> cancelledAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => SaleRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    saleCode: saleCode ?? this.saleCode,
    customerId: customerId ?? this.customerId,
    channel: channel ?? this.channel,
    saleDate: saleDate ?? this.saleDate,
    status: status ?? this.status,
    deliveryStatus: deliveryStatus ?? this.deliveryStatus,
    deliveredAt: deliveredAt.present ? deliveredAt.value : this.deliveredAt,
    isInstallment: isInstallment ?? this.isInstallment,
    nextPaymentDate: nextPaymentDate.present
        ? nextPaymentDate.value
        : this.nextPaymentDate,
    paymentMethodSummary: paymentMethodSummary ?? this.paymentMethodSummary,
    orderDiscountType: orderDiscountType ?? this.orderDiscountType,
    orderDiscountValue: orderDiscountValue ?? this.orderDiscountValue,
    productsSubtotalCents: productsSubtotalCents ?? this.productsSubtotalCents,
    discountTotalCents: discountTotalCents ?? this.discountTotalCents,
    productsNetTotalCents: productsNetTotalCents ?? this.productsNetTotalCents,
    shippingFeeCents: shippingFeeCents ?? this.shippingFeeCents,
    grandTotalCents: grandTotalCents ?? this.grandTotalCents,
    paidAmountCents: paidAmountCents ?? this.paidAmountCents,
    balanceDueCents: balanceDueCents ?? this.balanceDueCents,
    notes: notes.present ? notes.value : this.notes,
    confirmedAt: confirmedAt.present ? confirmedAt.value : this.confirmedAt,
    cancellationReason: cancellationReason.present
        ? cancellationReason.value
        : this.cancellationReason,
    cancelledAt: cancelledAt.present ? cancelledAt.value : this.cancelledAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SaleRow copyWithCompanion(SalesCompanion data) {
    return SaleRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      saleCode: data.saleCode.present ? data.saleCode.value : this.saleCode,
      customerId: data.customerId.present
          ? data.customerId.value
          : this.customerId,
      channel: data.channel.present ? data.channel.value : this.channel,
      saleDate: data.saleDate.present ? data.saleDate.value : this.saleDate,
      status: data.status.present ? data.status.value : this.status,
      deliveryStatus: data.deliveryStatus.present
          ? data.deliveryStatus.value
          : this.deliveryStatus,
      deliveredAt: data.deliveredAt.present
          ? data.deliveredAt.value
          : this.deliveredAt,
      isInstallment: data.isInstallment.present
          ? data.isInstallment.value
          : this.isInstallment,
      nextPaymentDate: data.nextPaymentDate.present
          ? data.nextPaymentDate.value
          : this.nextPaymentDate,
      paymentMethodSummary: data.paymentMethodSummary.present
          ? data.paymentMethodSummary.value
          : this.paymentMethodSummary,
      orderDiscountType: data.orderDiscountType.present
          ? data.orderDiscountType.value
          : this.orderDiscountType,
      orderDiscountValue: data.orderDiscountValue.present
          ? data.orderDiscountValue.value
          : this.orderDiscountValue,
      productsSubtotalCents: data.productsSubtotalCents.present
          ? data.productsSubtotalCents.value
          : this.productsSubtotalCents,
      discountTotalCents: data.discountTotalCents.present
          ? data.discountTotalCents.value
          : this.discountTotalCents,
      productsNetTotalCents: data.productsNetTotalCents.present
          ? data.productsNetTotalCents.value
          : this.productsNetTotalCents,
      shippingFeeCents: data.shippingFeeCents.present
          ? data.shippingFeeCents.value
          : this.shippingFeeCents,
      grandTotalCents: data.grandTotalCents.present
          ? data.grandTotalCents.value
          : this.grandTotalCents,
      paidAmountCents: data.paidAmountCents.present
          ? data.paidAmountCents.value
          : this.paidAmountCents,
      balanceDueCents: data.balanceDueCents.present
          ? data.balanceDueCents.value
          : this.balanceDueCents,
      notes: data.notes.present ? data.notes.value : this.notes,
      confirmedAt: data.confirmedAt.present
          ? data.confirmedAt.value
          : this.confirmedAt,
      cancellationReason: data.cancellationReason.present
          ? data.cancellationReason.value
          : this.cancellationReason,
      cancelledAt: data.cancelledAt.present
          ? data.cancelledAt.value
          : this.cancelledAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleCode: $saleCode, ')
          ..write('customerId: $customerId, ')
          ..write('channel: $channel, ')
          ..write('saleDate: $saleDate, ')
          ..write('status: $status, ')
          ..write('deliveryStatus: $deliveryStatus, ')
          ..write('deliveredAt: $deliveredAt, ')
          ..write('isInstallment: $isInstallment, ')
          ..write('nextPaymentDate: $nextPaymentDate, ')
          ..write('paymentMethodSummary: $paymentMethodSummary, ')
          ..write('orderDiscountType: $orderDiscountType, ')
          ..write('orderDiscountValue: $orderDiscountValue, ')
          ..write('productsSubtotalCents: $productsSubtotalCents, ')
          ..write('discountTotalCents: $discountTotalCents, ')
          ..write('productsNetTotalCents: $productsNetTotalCents, ')
          ..write('shippingFeeCents: $shippingFeeCents, ')
          ..write('grandTotalCents: $grandTotalCents, ')
          ..write('paidAmountCents: $paidAmountCents, ')
          ..write('balanceDueCents: $balanceDueCents, ')
          ..write('notes: $notes, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('cancellationReason: $cancellationReason, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    uuid,
    saleCode,
    customerId,
    channel,
    saleDate,
    status,
    deliveryStatus,
    deliveredAt,
    isInstallment,
    nextPaymentDate,
    paymentMethodSummary,
    orderDiscountType,
    orderDiscountValue,
    productsSubtotalCents,
    discountTotalCents,
    productsNetTotalCents,
    shippingFeeCents,
    grandTotalCents,
    paidAmountCents,
    balanceDueCents,
    notes,
    confirmedAt,
    cancellationReason,
    cancelledAt,
    createdAt,
    updatedAt,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.saleCode == this.saleCode &&
          other.customerId == this.customerId &&
          other.channel == this.channel &&
          other.saleDate == this.saleDate &&
          other.status == this.status &&
          other.deliveryStatus == this.deliveryStatus &&
          other.deliveredAt == this.deliveredAt &&
          other.isInstallment == this.isInstallment &&
          other.nextPaymentDate == this.nextPaymentDate &&
          other.paymentMethodSummary == this.paymentMethodSummary &&
          other.orderDiscountType == this.orderDiscountType &&
          other.orderDiscountValue == this.orderDiscountValue &&
          other.productsSubtotalCents == this.productsSubtotalCents &&
          other.discountTotalCents == this.discountTotalCents &&
          other.productsNetTotalCents == this.productsNetTotalCents &&
          other.shippingFeeCents == this.shippingFeeCents &&
          other.grandTotalCents == this.grandTotalCents &&
          other.paidAmountCents == this.paidAmountCents &&
          other.balanceDueCents == this.balanceDueCents &&
          other.notes == this.notes &&
          other.confirmedAt == this.confirmedAt &&
          other.cancellationReason == this.cancellationReason &&
          other.cancelledAt == this.cancelledAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SalesCompanion extends UpdateCompanion<SaleRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<String> saleCode;
  final Value<int> customerId;
  final Value<String> channel;
  final Value<String> saleDate;
  final Value<String> status;
  final Value<String> deliveryStatus;
  final Value<String?> deliveredAt;
  final Value<bool> isInstallment;
  final Value<String?> nextPaymentDate;
  final Value<String> paymentMethodSummary;
  final Value<String> orderDiscountType;
  final Value<double> orderDiscountValue;
  final Value<int> productsSubtotalCents;
  final Value<int> discountTotalCents;
  final Value<int> productsNetTotalCents;
  final Value<int> shippingFeeCents;
  final Value<int> grandTotalCents;
  final Value<int> paidAmountCents;
  final Value<int> balanceDueCents;
  final Value<String?> notes;
  final Value<String?> confirmedAt;
  final Value<String?> cancellationReason;
  final Value<String?> cancelledAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const SalesCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.saleCode = const Value.absent(),
    this.customerId = const Value.absent(),
    this.channel = const Value.absent(),
    this.saleDate = const Value.absent(),
    this.status = const Value.absent(),
    this.deliveryStatus = const Value.absent(),
    this.deliveredAt = const Value.absent(),
    this.isInstallment = const Value.absent(),
    this.nextPaymentDate = const Value.absent(),
    this.paymentMethodSummary = const Value.absent(),
    this.orderDiscountType = const Value.absent(),
    this.orderDiscountValue = const Value.absent(),
    this.productsSubtotalCents = const Value.absent(),
    this.discountTotalCents = const Value.absent(),
    this.productsNetTotalCents = const Value.absent(),
    this.shippingFeeCents = const Value.absent(),
    this.grandTotalCents = const Value.absent(),
    this.paidAmountCents = const Value.absent(),
    this.balanceDueCents = const Value.absent(),
    this.notes = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.cancellationReason = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SalesCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required String saleCode,
    required int customerId,
    this.channel = const Value.absent(),
    required String saleDate,
    this.status = const Value.absent(),
    this.deliveryStatus = const Value.absent(),
    this.deliveredAt = const Value.absent(),
    this.isInstallment = const Value.absent(),
    this.nextPaymentDate = const Value.absent(),
    this.paymentMethodSummary = const Value.absent(),
    this.orderDiscountType = const Value.absent(),
    this.orderDiscountValue = const Value.absent(),
    this.productsSubtotalCents = const Value.absent(),
    this.discountTotalCents = const Value.absent(),
    this.productsNetTotalCents = const Value.absent(),
    this.shippingFeeCents = const Value.absent(),
    this.grandTotalCents = const Value.absent(),
    this.paidAmountCents = const Value.absent(),
    this.balanceDueCents = const Value.absent(),
    this.notes = const Value.absent(),
    this.confirmedAt = const Value.absent(),
    this.cancellationReason = const Value.absent(),
    this.cancelledAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       saleCode = Value(saleCode),
       customerId = Value(customerId),
       saleDate = Value(saleDate),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SaleRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<String>? saleCode,
    Expression<int>? customerId,
    Expression<String>? channel,
    Expression<String>? saleDate,
    Expression<String>? status,
    Expression<String>? deliveryStatus,
    Expression<String>? deliveredAt,
    Expression<bool>? isInstallment,
    Expression<String>? nextPaymentDate,
    Expression<String>? paymentMethodSummary,
    Expression<String>? orderDiscountType,
    Expression<double>? orderDiscountValue,
    Expression<int>? productsSubtotalCents,
    Expression<int>? discountTotalCents,
    Expression<int>? productsNetTotalCents,
    Expression<int>? shippingFeeCents,
    Expression<int>? grandTotalCents,
    Expression<int>? paidAmountCents,
    Expression<int>? balanceDueCents,
    Expression<String>? notes,
    Expression<String>? confirmedAt,
    Expression<String>? cancellationReason,
    Expression<String>? cancelledAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (saleCode != null) 'sale_code': saleCode,
      if (customerId != null) 'customer_id': customerId,
      if (channel != null) 'channel': channel,
      if (saleDate != null) 'sale_date': saleDate,
      if (status != null) 'status': status,
      if (deliveryStatus != null) 'delivery_status': deliveryStatus,
      if (deliveredAt != null) 'delivered_at': deliveredAt,
      if (isInstallment != null) 'is_installment': isInstallment,
      if (nextPaymentDate != null) 'next_payment_date': nextPaymentDate,
      if (paymentMethodSummary != null)
        'payment_method_summary': paymentMethodSummary,
      if (orderDiscountType != null) 'order_discount_type': orderDiscountType,
      if (orderDiscountValue != null)
        'order_discount_value': orderDiscountValue,
      if (productsSubtotalCents != null)
        'products_subtotal_cents': productsSubtotalCents,
      if (discountTotalCents != null)
        'discount_total_cents': discountTotalCents,
      if (productsNetTotalCents != null)
        'products_net_total_cents': productsNetTotalCents,
      if (shippingFeeCents != null) 'shipping_fee_cents': shippingFeeCents,
      if (grandTotalCents != null) 'grand_total_cents': grandTotalCents,
      if (paidAmountCents != null) 'paid_amount_cents': paidAmountCents,
      if (balanceDueCents != null) 'balance_due_cents': balanceDueCents,
      if (notes != null) 'notes': notes,
      if (confirmedAt != null) 'confirmed_at': confirmedAt,
      if (cancellationReason != null) 'cancellation_reason': cancellationReason,
      if (cancelledAt != null) 'cancelled_at': cancelledAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SalesCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<String>? saleCode,
    Value<int>? customerId,
    Value<String>? channel,
    Value<String>? saleDate,
    Value<String>? status,
    Value<String>? deliveryStatus,
    Value<String?>? deliveredAt,
    Value<bool>? isInstallment,
    Value<String?>? nextPaymentDate,
    Value<String>? paymentMethodSummary,
    Value<String>? orderDiscountType,
    Value<double>? orderDiscountValue,
    Value<int>? productsSubtotalCents,
    Value<int>? discountTotalCents,
    Value<int>? productsNetTotalCents,
    Value<int>? shippingFeeCents,
    Value<int>? grandTotalCents,
    Value<int>? paidAmountCents,
    Value<int>? balanceDueCents,
    Value<String?>? notes,
    Value<String?>? confirmedAt,
    Value<String?>? cancellationReason,
    Value<String?>? cancelledAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return SalesCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      saleCode: saleCode ?? this.saleCode,
      customerId: customerId ?? this.customerId,
      channel: channel ?? this.channel,
      saleDate: saleDate ?? this.saleDate,
      status: status ?? this.status,
      deliveryStatus: deliveryStatus ?? this.deliveryStatus,
      deliveredAt: deliveredAt ?? this.deliveredAt,
      isInstallment: isInstallment ?? this.isInstallment,
      nextPaymentDate: nextPaymentDate ?? this.nextPaymentDate,
      paymentMethodSummary: paymentMethodSummary ?? this.paymentMethodSummary,
      orderDiscountType: orderDiscountType ?? this.orderDiscountType,
      orderDiscountValue: orderDiscountValue ?? this.orderDiscountValue,
      productsSubtotalCents:
          productsSubtotalCents ?? this.productsSubtotalCents,
      discountTotalCents: discountTotalCents ?? this.discountTotalCents,
      productsNetTotalCents:
          productsNetTotalCents ?? this.productsNetTotalCents,
      shippingFeeCents: shippingFeeCents ?? this.shippingFeeCents,
      grandTotalCents: grandTotalCents ?? this.grandTotalCents,
      paidAmountCents: paidAmountCents ?? this.paidAmountCents,
      balanceDueCents: balanceDueCents ?? this.balanceDueCents,
      notes: notes ?? this.notes,
      confirmedAt: confirmedAt ?? this.confirmedAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (saleCode.present) {
      map['sale_code'] = Variable<String>(saleCode.value);
    }
    if (customerId.present) {
      map['customer_id'] = Variable<int>(customerId.value);
    }
    if (channel.present) {
      map['channel'] = Variable<String>(channel.value);
    }
    if (saleDate.present) {
      map['sale_date'] = Variable<String>(saleDate.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (deliveryStatus.present) {
      map['delivery_status'] = Variable<String>(deliveryStatus.value);
    }
    if (deliveredAt.present) {
      map['delivered_at'] = Variable<String>(deliveredAt.value);
    }
    if (isInstallment.present) {
      map['is_installment'] = Variable<bool>(isInstallment.value);
    }
    if (nextPaymentDate.present) {
      map['next_payment_date'] = Variable<String>(nextPaymentDate.value);
    }
    if (paymentMethodSummary.present) {
      map['payment_method_summary'] = Variable<String>(
        paymentMethodSummary.value,
      );
    }
    if (orderDiscountType.present) {
      map['order_discount_type'] = Variable<String>(orderDiscountType.value);
    }
    if (orderDiscountValue.present) {
      map['order_discount_value'] = Variable<double>(orderDiscountValue.value);
    }
    if (productsSubtotalCents.present) {
      map['products_subtotal_cents'] = Variable<int>(
        productsSubtotalCents.value,
      );
    }
    if (discountTotalCents.present) {
      map['discount_total_cents'] = Variable<int>(discountTotalCents.value);
    }
    if (productsNetTotalCents.present) {
      map['products_net_total_cents'] = Variable<int>(
        productsNetTotalCents.value,
      );
    }
    if (shippingFeeCents.present) {
      map['shipping_fee_cents'] = Variable<int>(shippingFeeCents.value);
    }
    if (grandTotalCents.present) {
      map['grand_total_cents'] = Variable<int>(grandTotalCents.value);
    }
    if (paidAmountCents.present) {
      map['paid_amount_cents'] = Variable<int>(paidAmountCents.value);
    }
    if (balanceDueCents.present) {
      map['balance_due_cents'] = Variable<int>(balanceDueCents.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (confirmedAt.present) {
      map['confirmed_at'] = Variable<String>(confirmedAt.value);
    }
    if (cancellationReason.present) {
      map['cancellation_reason'] = Variable<String>(cancellationReason.value);
    }
    if (cancelledAt.present) {
      map['cancelled_at'] = Variable<String>(cancelledAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalesCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleCode: $saleCode, ')
          ..write('customerId: $customerId, ')
          ..write('channel: $channel, ')
          ..write('saleDate: $saleDate, ')
          ..write('status: $status, ')
          ..write('deliveryStatus: $deliveryStatus, ')
          ..write('deliveredAt: $deliveredAt, ')
          ..write('isInstallment: $isInstallment, ')
          ..write('nextPaymentDate: $nextPaymentDate, ')
          ..write('paymentMethodSummary: $paymentMethodSummary, ')
          ..write('orderDiscountType: $orderDiscountType, ')
          ..write('orderDiscountValue: $orderDiscountValue, ')
          ..write('productsSubtotalCents: $productsSubtotalCents, ')
          ..write('discountTotalCents: $discountTotalCents, ')
          ..write('productsNetTotalCents: $productsNetTotalCents, ')
          ..write('shippingFeeCents: $shippingFeeCents, ')
          ..write('grandTotalCents: $grandTotalCents, ')
          ..write('paidAmountCents: $paidAmountCents, ')
          ..write('balanceDueCents: $balanceDueCents, ')
          ..write('notes: $notes, ')
          ..write('confirmedAt: $confirmedAt, ')
          ..write('cancellationReason: $cancellationReason, ')
          ..write('cancelledAt: $cancelledAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SaleItemsTable extends SaleItems
    with TableInfo<$SaleItemsTable, SaleItemRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _saleIdMeta = const VerificationMeta('saleId');
  @override
  late final GeneratedColumn<int> saleId = GeneratedColumn<int>(
    'sale_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sales (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _purchaseIdMeta = const VerificationMeta(
    'purchaseId',
  );
  @override
  late final GeneratedColumn<int> purchaseId = GeneratedColumn<int>(
    'purchase_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES purchases (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _productIdMeta = const VerificationMeta(
    'productId',
  );
  @override
  late final GeneratedColumn<int> productId = GeneratedColumn<int>(
    'product_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES products (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<int> quantity = GeneratedColumn<int>(
    'quantity',
    aliasedName,
    false,
    check: () => ComparableExpr(quantity).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _unitCostSnapshotCentsMeta =
      const VerificationMeta('unitCostSnapshotCents');
  @override
  late final GeneratedColumn<int> unitCostSnapshotCents = GeneratedColumn<int>(
    'unit_cost_snapshot_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(unitCostSnapshotCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _originalUnitPriceCentsMeta =
      const VerificationMeta('originalUnitPriceCents');
  @override
  late final GeneratedColumn<int> originalUnitPriceCents = GeneratedColumn<int>(
    'original_unit_price_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(originalUnitPriceCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _finalUnitPriceCentsMeta =
      const VerificationMeta('finalUnitPriceCents');
  @override
  late final GeneratedColumn<int> finalUnitPriceCents = GeneratedColumn<int>(
    'final_unit_price_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(finalUnitPriceCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _itemDiscountCentsMeta = const VerificationMeta(
    'itemDiscountCents',
  );
  @override
  late final GeneratedColumn<int> itemDiscountCents = GeneratedColumn<int>(
    'item_discount_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(itemDiscountCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _proratedOrderDiscountCentsMeta =
      const VerificationMeta('proratedOrderDiscountCents');
  @override
  late final GeneratedColumn<int> proratedOrderDiscountCents =
      GeneratedColumn<int>(
        'prorated_order_discount_cents',
        aliasedName,
        false,
        check: () =>
            ComparableExpr(proratedOrderDiscountCents).isBiggerOrEqualValue(0),
        type: DriftSqlType.int,
        requiredDuringInsert: false,
        defaultValue: const Constant(0),
      );
  static const VerificationMeta _netLineTotalCentsMeta = const VerificationMeta(
    'netLineTotalCents',
  );
  @override
  late final GeneratedColumn<int> netLineTotalCents = GeneratedColumn<int>(
    'net_line_total_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(netLineTotalCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lineProfitCentsMeta = const VerificationMeta(
    'lineProfitCents',
  );
  @override
  late final GeneratedColumn<int> lineProfitCents = GeneratedColumn<int>(
    'line_profit_cents',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    saleId,
    purchaseId,
    productId,
    quantity,
    unitCostSnapshotCents,
    originalUnitPriceCents,
    finalUnitPriceCents,
    itemDiscountCents,
    proratedOrderDiscountCents,
    netLineTotalCents,
    lineProfitCents,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleItemRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('sale_id')) {
      context.handle(
        _saleIdMeta,
        saleId.isAcceptableOrUnknown(data['sale_id']!, _saleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_saleIdMeta);
    }
    if (data.containsKey('purchase_id')) {
      context.handle(
        _purchaseIdMeta,
        purchaseId.isAcceptableOrUnknown(data['purchase_id']!, _purchaseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_purchaseIdMeta);
    }
    if (data.containsKey('product_id')) {
      context.handle(
        _productIdMeta,
        productId.isAcceptableOrUnknown(data['product_id']!, _productIdMeta),
      );
    } else if (isInserting) {
      context.missing(_productIdMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('unit_cost_snapshot_cents')) {
      context.handle(
        _unitCostSnapshotCentsMeta,
        unitCostSnapshotCents.isAcceptableOrUnknown(
          data['unit_cost_snapshot_cents']!,
          _unitCostSnapshotCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_unitCostSnapshotCentsMeta);
    }
    if (data.containsKey('original_unit_price_cents')) {
      context.handle(
        _originalUnitPriceCentsMeta,
        originalUnitPriceCents.isAcceptableOrUnknown(
          data['original_unit_price_cents']!,
          _originalUnitPriceCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_originalUnitPriceCentsMeta);
    }
    if (data.containsKey('final_unit_price_cents')) {
      context.handle(
        _finalUnitPriceCentsMeta,
        finalUnitPriceCents.isAcceptableOrUnknown(
          data['final_unit_price_cents']!,
          _finalUnitPriceCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_finalUnitPriceCentsMeta);
    }
    if (data.containsKey('item_discount_cents')) {
      context.handle(
        _itemDiscountCentsMeta,
        itemDiscountCents.isAcceptableOrUnknown(
          data['item_discount_cents']!,
          _itemDiscountCentsMeta,
        ),
      );
    }
    if (data.containsKey('prorated_order_discount_cents')) {
      context.handle(
        _proratedOrderDiscountCentsMeta,
        proratedOrderDiscountCents.isAcceptableOrUnknown(
          data['prorated_order_discount_cents']!,
          _proratedOrderDiscountCentsMeta,
        ),
      );
    }
    if (data.containsKey('net_line_total_cents')) {
      context.handle(
        _netLineTotalCentsMeta,
        netLineTotalCents.isAcceptableOrUnknown(
          data['net_line_total_cents']!,
          _netLineTotalCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_netLineTotalCentsMeta);
    }
    if (data.containsKey('line_profit_cents')) {
      context.handle(
        _lineProfitCentsMeta,
        lineProfitCents.isAcceptableOrUnknown(
          data['line_profit_cents']!,
          _lineProfitCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lineProfitCentsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleItemRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleItemRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      saleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sale_id'],
      )!,
      purchaseId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}purchase_id'],
      )!,
      productId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}product_id'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quantity'],
      )!,
      unitCostSnapshotCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unit_cost_snapshot_cents'],
      )!,
      originalUnitPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}original_unit_price_cents'],
      )!,
      finalUnitPriceCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}final_unit_price_cents'],
      )!,
      itemDiscountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}item_discount_cents'],
      )!,
      proratedOrderDiscountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}prorated_order_discount_cents'],
      )!,
      netLineTotalCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}net_line_total_cents'],
      )!,
      lineProfitCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}line_profit_cents'],
      )!,
    );
  }

  @override
  $SaleItemsTable createAlias(String alias) {
    return $SaleItemsTable(attachedDatabase, alias);
  }
}

class SaleItemRow extends DataClass implements Insertable<SaleItemRow> {
  final int id;
  final String uuid;
  final int saleId;
  final int purchaseId;
  final int productId;
  final int quantity;
  final int unitCostSnapshotCents;
  final int originalUnitPriceCents;
  final int finalUnitPriceCents;
  final int itemDiscountCents;
  final int proratedOrderDiscountCents;
  final int netLineTotalCents;
  final int lineProfitCents;
  const SaleItemRow({
    required this.id,
    required this.uuid,
    required this.saleId,
    required this.purchaseId,
    required this.productId,
    required this.quantity,
    required this.unitCostSnapshotCents,
    required this.originalUnitPriceCents,
    required this.finalUnitPriceCents,
    required this.itemDiscountCents,
    required this.proratedOrderDiscountCents,
    required this.netLineTotalCents,
    required this.lineProfitCents,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['sale_id'] = Variable<int>(saleId);
    map['purchase_id'] = Variable<int>(purchaseId);
    map['product_id'] = Variable<int>(productId);
    map['quantity'] = Variable<int>(quantity);
    map['unit_cost_snapshot_cents'] = Variable<int>(unitCostSnapshotCents);
    map['original_unit_price_cents'] = Variable<int>(originalUnitPriceCents);
    map['final_unit_price_cents'] = Variable<int>(finalUnitPriceCents);
    map['item_discount_cents'] = Variable<int>(itemDiscountCents);
    map['prorated_order_discount_cents'] = Variable<int>(
      proratedOrderDiscountCents,
    );
    map['net_line_total_cents'] = Variable<int>(netLineTotalCents);
    map['line_profit_cents'] = Variable<int>(lineProfitCents);
    return map;
  }

  SaleItemsCompanion toCompanion(bool nullToAbsent) {
    return SaleItemsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      saleId: Value(saleId),
      purchaseId: Value(purchaseId),
      productId: Value(productId),
      quantity: Value(quantity),
      unitCostSnapshotCents: Value(unitCostSnapshotCents),
      originalUnitPriceCents: Value(originalUnitPriceCents),
      finalUnitPriceCents: Value(finalUnitPriceCents),
      itemDiscountCents: Value(itemDiscountCents),
      proratedOrderDiscountCents: Value(proratedOrderDiscountCents),
      netLineTotalCents: Value(netLineTotalCents),
      lineProfitCents: Value(lineProfitCents),
    );
  }

  factory SaleItemRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleItemRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      saleId: serializer.fromJson<int>(json['saleId']),
      purchaseId: serializer.fromJson<int>(json['purchaseId']),
      productId: serializer.fromJson<int>(json['productId']),
      quantity: serializer.fromJson<int>(json['quantity']),
      unitCostSnapshotCents: serializer.fromJson<int>(
        json['unitCostSnapshotCents'],
      ),
      originalUnitPriceCents: serializer.fromJson<int>(
        json['originalUnitPriceCents'],
      ),
      finalUnitPriceCents: serializer.fromJson<int>(
        json['finalUnitPriceCents'],
      ),
      itemDiscountCents: serializer.fromJson<int>(json['itemDiscountCents']),
      proratedOrderDiscountCents: serializer.fromJson<int>(
        json['proratedOrderDiscountCents'],
      ),
      netLineTotalCents: serializer.fromJson<int>(json['netLineTotalCents']),
      lineProfitCents: serializer.fromJson<int>(json['lineProfitCents']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'saleId': serializer.toJson<int>(saleId),
      'purchaseId': serializer.toJson<int>(purchaseId),
      'productId': serializer.toJson<int>(productId),
      'quantity': serializer.toJson<int>(quantity),
      'unitCostSnapshotCents': serializer.toJson<int>(unitCostSnapshotCents),
      'originalUnitPriceCents': serializer.toJson<int>(originalUnitPriceCents),
      'finalUnitPriceCents': serializer.toJson<int>(finalUnitPriceCents),
      'itemDiscountCents': serializer.toJson<int>(itemDiscountCents),
      'proratedOrderDiscountCents': serializer.toJson<int>(
        proratedOrderDiscountCents,
      ),
      'netLineTotalCents': serializer.toJson<int>(netLineTotalCents),
      'lineProfitCents': serializer.toJson<int>(lineProfitCents),
    };
  }

  SaleItemRow copyWith({
    int? id,
    String? uuid,
    int? saleId,
    int? purchaseId,
    int? productId,
    int? quantity,
    int? unitCostSnapshotCents,
    int? originalUnitPriceCents,
    int? finalUnitPriceCents,
    int? itemDiscountCents,
    int? proratedOrderDiscountCents,
    int? netLineTotalCents,
    int? lineProfitCents,
  }) => SaleItemRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    saleId: saleId ?? this.saleId,
    purchaseId: purchaseId ?? this.purchaseId,
    productId: productId ?? this.productId,
    quantity: quantity ?? this.quantity,
    unitCostSnapshotCents: unitCostSnapshotCents ?? this.unitCostSnapshotCents,
    originalUnitPriceCents:
        originalUnitPriceCents ?? this.originalUnitPriceCents,
    finalUnitPriceCents: finalUnitPriceCents ?? this.finalUnitPriceCents,
    itemDiscountCents: itemDiscountCents ?? this.itemDiscountCents,
    proratedOrderDiscountCents:
        proratedOrderDiscountCents ?? this.proratedOrderDiscountCents,
    netLineTotalCents: netLineTotalCents ?? this.netLineTotalCents,
    lineProfitCents: lineProfitCents ?? this.lineProfitCents,
  );
  SaleItemRow copyWithCompanion(SaleItemsCompanion data) {
    return SaleItemRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      saleId: data.saleId.present ? data.saleId.value : this.saleId,
      purchaseId: data.purchaseId.present
          ? data.purchaseId.value
          : this.purchaseId,
      productId: data.productId.present ? data.productId.value : this.productId,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      unitCostSnapshotCents: data.unitCostSnapshotCents.present
          ? data.unitCostSnapshotCents.value
          : this.unitCostSnapshotCents,
      originalUnitPriceCents: data.originalUnitPriceCents.present
          ? data.originalUnitPriceCents.value
          : this.originalUnitPriceCents,
      finalUnitPriceCents: data.finalUnitPriceCents.present
          ? data.finalUnitPriceCents.value
          : this.finalUnitPriceCents,
      itemDiscountCents: data.itemDiscountCents.present
          ? data.itemDiscountCents.value
          : this.itemDiscountCents,
      proratedOrderDiscountCents: data.proratedOrderDiscountCents.present
          ? data.proratedOrderDiscountCents.value
          : this.proratedOrderDiscountCents,
      netLineTotalCents: data.netLineTotalCents.present
          ? data.netLineTotalCents.value
          : this.netLineTotalCents,
      lineProfitCents: data.lineProfitCents.present
          ? data.lineProfitCents.value
          : this.lineProfitCents,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleItemRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleId: $saleId, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('productId: $productId, ')
          ..write('quantity: $quantity, ')
          ..write('unitCostSnapshotCents: $unitCostSnapshotCents, ')
          ..write('originalUnitPriceCents: $originalUnitPriceCents, ')
          ..write('finalUnitPriceCents: $finalUnitPriceCents, ')
          ..write('itemDiscountCents: $itemDiscountCents, ')
          ..write('proratedOrderDiscountCents: $proratedOrderDiscountCents, ')
          ..write('netLineTotalCents: $netLineTotalCents, ')
          ..write('lineProfitCents: $lineProfitCents')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    saleId,
    purchaseId,
    productId,
    quantity,
    unitCostSnapshotCents,
    originalUnitPriceCents,
    finalUnitPriceCents,
    itemDiscountCents,
    proratedOrderDiscountCents,
    netLineTotalCents,
    lineProfitCents,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleItemRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.saleId == this.saleId &&
          other.purchaseId == this.purchaseId &&
          other.productId == this.productId &&
          other.quantity == this.quantity &&
          other.unitCostSnapshotCents == this.unitCostSnapshotCents &&
          other.originalUnitPriceCents == this.originalUnitPriceCents &&
          other.finalUnitPriceCents == this.finalUnitPriceCents &&
          other.itemDiscountCents == this.itemDiscountCents &&
          other.proratedOrderDiscountCents == this.proratedOrderDiscountCents &&
          other.netLineTotalCents == this.netLineTotalCents &&
          other.lineProfitCents == this.lineProfitCents);
}

class SaleItemsCompanion extends UpdateCompanion<SaleItemRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> saleId;
  final Value<int> purchaseId;
  final Value<int> productId;
  final Value<int> quantity;
  final Value<int> unitCostSnapshotCents;
  final Value<int> originalUnitPriceCents;
  final Value<int> finalUnitPriceCents;
  final Value<int> itemDiscountCents;
  final Value<int> proratedOrderDiscountCents;
  final Value<int> netLineTotalCents;
  final Value<int> lineProfitCents;
  const SaleItemsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.saleId = const Value.absent(),
    this.purchaseId = const Value.absent(),
    this.productId = const Value.absent(),
    this.quantity = const Value.absent(),
    this.unitCostSnapshotCents = const Value.absent(),
    this.originalUnitPriceCents = const Value.absent(),
    this.finalUnitPriceCents = const Value.absent(),
    this.itemDiscountCents = const Value.absent(),
    this.proratedOrderDiscountCents = const Value.absent(),
    this.netLineTotalCents = const Value.absent(),
    this.lineProfitCents = const Value.absent(),
  });
  SaleItemsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int saleId,
    required int purchaseId,
    required int productId,
    required int quantity,
    required int unitCostSnapshotCents,
    required int originalUnitPriceCents,
    required int finalUnitPriceCents,
    this.itemDiscountCents = const Value.absent(),
    this.proratedOrderDiscountCents = const Value.absent(),
    required int netLineTotalCents,
    required int lineProfitCents,
  }) : uuid = Value(uuid),
       saleId = Value(saleId),
       purchaseId = Value(purchaseId),
       productId = Value(productId),
       quantity = Value(quantity),
       unitCostSnapshotCents = Value(unitCostSnapshotCents),
       originalUnitPriceCents = Value(originalUnitPriceCents),
       finalUnitPriceCents = Value(finalUnitPriceCents),
       netLineTotalCents = Value(netLineTotalCents),
       lineProfitCents = Value(lineProfitCents);
  static Insertable<SaleItemRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? saleId,
    Expression<int>? purchaseId,
    Expression<int>? productId,
    Expression<int>? quantity,
    Expression<int>? unitCostSnapshotCents,
    Expression<int>? originalUnitPriceCents,
    Expression<int>? finalUnitPriceCents,
    Expression<int>? itemDiscountCents,
    Expression<int>? proratedOrderDiscountCents,
    Expression<int>? netLineTotalCents,
    Expression<int>? lineProfitCents,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (saleId != null) 'sale_id': saleId,
      if (purchaseId != null) 'purchase_id': purchaseId,
      if (productId != null) 'product_id': productId,
      if (quantity != null) 'quantity': quantity,
      if (unitCostSnapshotCents != null)
        'unit_cost_snapshot_cents': unitCostSnapshotCents,
      if (originalUnitPriceCents != null)
        'original_unit_price_cents': originalUnitPriceCents,
      if (finalUnitPriceCents != null)
        'final_unit_price_cents': finalUnitPriceCents,
      if (itemDiscountCents != null) 'item_discount_cents': itemDiscountCents,
      if (proratedOrderDiscountCents != null)
        'prorated_order_discount_cents': proratedOrderDiscountCents,
      if (netLineTotalCents != null) 'net_line_total_cents': netLineTotalCents,
      if (lineProfitCents != null) 'line_profit_cents': lineProfitCents,
    });
  }

  SaleItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? saleId,
    Value<int>? purchaseId,
    Value<int>? productId,
    Value<int>? quantity,
    Value<int>? unitCostSnapshotCents,
    Value<int>? originalUnitPriceCents,
    Value<int>? finalUnitPriceCents,
    Value<int>? itemDiscountCents,
    Value<int>? proratedOrderDiscountCents,
    Value<int>? netLineTotalCents,
    Value<int>? lineProfitCents,
  }) {
    return SaleItemsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      saleId: saleId ?? this.saleId,
      purchaseId: purchaseId ?? this.purchaseId,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitCostSnapshotCents:
          unitCostSnapshotCents ?? this.unitCostSnapshotCents,
      originalUnitPriceCents:
          originalUnitPriceCents ?? this.originalUnitPriceCents,
      finalUnitPriceCents: finalUnitPriceCents ?? this.finalUnitPriceCents,
      itemDiscountCents: itemDiscountCents ?? this.itemDiscountCents,
      proratedOrderDiscountCents:
          proratedOrderDiscountCents ?? this.proratedOrderDiscountCents,
      netLineTotalCents: netLineTotalCents ?? this.netLineTotalCents,
      lineProfitCents: lineProfitCents ?? this.lineProfitCents,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (saleId.present) {
      map['sale_id'] = Variable<int>(saleId.value);
    }
    if (purchaseId.present) {
      map['purchase_id'] = Variable<int>(purchaseId.value);
    }
    if (productId.present) {
      map['product_id'] = Variable<int>(productId.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<int>(quantity.value);
    }
    if (unitCostSnapshotCents.present) {
      map['unit_cost_snapshot_cents'] = Variable<int>(
        unitCostSnapshotCents.value,
      );
    }
    if (originalUnitPriceCents.present) {
      map['original_unit_price_cents'] = Variable<int>(
        originalUnitPriceCents.value,
      );
    }
    if (finalUnitPriceCents.present) {
      map['final_unit_price_cents'] = Variable<int>(finalUnitPriceCents.value);
    }
    if (itemDiscountCents.present) {
      map['item_discount_cents'] = Variable<int>(itemDiscountCents.value);
    }
    if (proratedOrderDiscountCents.present) {
      map['prorated_order_discount_cents'] = Variable<int>(
        proratedOrderDiscountCents.value,
      );
    }
    if (netLineTotalCents.present) {
      map['net_line_total_cents'] = Variable<int>(netLineTotalCents.value);
    }
    if (lineProfitCents.present) {
      map['line_profit_cents'] = Variable<int>(lineProfitCents.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleItemsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleId: $saleId, ')
          ..write('purchaseId: $purchaseId, ')
          ..write('productId: $productId, ')
          ..write('quantity: $quantity, ')
          ..write('unitCostSnapshotCents: $unitCostSnapshotCents, ')
          ..write('originalUnitPriceCents: $originalUnitPriceCents, ')
          ..write('finalUnitPriceCents: $finalUnitPriceCents, ')
          ..write('itemDiscountCents: $itemDiscountCents, ')
          ..write('proratedOrderDiscountCents: $proratedOrderDiscountCents, ')
          ..write('netLineTotalCents: $netLineTotalCents, ')
          ..write('lineProfitCents: $lineProfitCents')
          ..write(')'))
        .toString();
  }
}

class $SalePaymentsTable extends SalePayments
    with TableInfo<$SalePaymentsTable, SalePaymentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SalePaymentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _saleIdMeta = const VerificationMeta('saleId');
  @override
  late final GeneratedColumn<int> saleId = GeneratedColumn<int>(
    'sale_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sales (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _bankAccountIdMeta = const VerificationMeta(
    'bankAccountId',
  );
  @override
  late final GeneratedColumn<int> bankAccountId = GeneratedColumn<int>(
    'bank_account_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES bank_accounts (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _paymentDateMeta = const VerificationMeta(
    'paymentDate',
  );
  @override
  late final GeneratedColumn<String> paymentDate = GeneratedColumn<String>(
    'payment_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(amountCents).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paymentMethodMeta = const VerificationMeta(
    'paymentMethod',
  );
  @override
  late final GeneratedColumn<String> paymentMethod = GeneratedColumn<String>(
    'payment_method',
    aliasedName,
    false,
    check: () => paymentMethod.isIn(const ['EFECTIVO', 'TRANSFERENCIA']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _receiptImagePathMeta = const VerificationMeta(
    'receiptImagePath',
  );
  @override
  late final GeneratedColumn<String> receiptImagePath = GeneratedColumn<String>(
    'receipt_image_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  @override
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isDeletedMeta = const VerificationMeta(
    'isDeleted',
  );
  @override
  late final GeneratedColumn<bool> isDeleted = GeneratedColumn<bool>(
    'is_deleted',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_deleted" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<String> deletedAt = GeneratedColumn<String>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    saleId,
    bankAccountId,
    paymentDate,
    amountCents,
    paymentMethod,
    receiptImagePath,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_payments';
  @override
  VerificationContext validateIntegrity(
    Insertable<SalePaymentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('sale_id')) {
      context.handle(
        _saleIdMeta,
        saleId.isAcceptableOrUnknown(data['sale_id']!, _saleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_saleIdMeta);
    }
    if (data.containsKey('bank_account_id')) {
      context.handle(
        _bankAccountIdMeta,
        bankAccountId.isAcceptableOrUnknown(
          data['bank_account_id']!,
          _bankAccountIdMeta,
        ),
      );
    }
    if (data.containsKey('payment_date')) {
      context.handle(
        _paymentDateMeta,
        paymentDate.isAcceptableOrUnknown(
          data['payment_date']!,
          _paymentDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentDateMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('payment_method')) {
      context.handle(
        _paymentMethodMeta,
        paymentMethod.isAcceptableOrUnknown(
          data['payment_method']!,
          _paymentMethodMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_paymentMethodMeta);
    }
    if (data.containsKey('receipt_image_path')) {
      context.handle(
        _receiptImagePathMeta,
        receiptImagePath.isAcceptableOrUnknown(
          data['receipt_image_path']!,
          _receiptImagePathMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SalePaymentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SalePaymentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      saleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sale_id'],
      )!,
      bankAccountId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bank_account_id'],
      ),
      paymentDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_date'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      paymentMethod: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_method'],
      )!,
      receiptImagePath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}receipt_image_path'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SalePaymentsTable createAlias(String alias) {
    return $SalePaymentsTable(attachedDatabase, alias);
  }
}

class SalePaymentRow extends DataClass implements Insertable<SalePaymentRow> {
  final int id;
  final String uuid;
  final int saleId;
  final int? bankAccountId;
  final String paymentDate;
  final int amountCents;
  final String paymentMethod;
  final String? receiptImagePath;
  final String? notes;
  final bool isDeleted;
  final String? deletedAt;
  final String createdAt;
  final String updatedAt;
  const SalePaymentRow({
    required this.id,
    required this.uuid,
    required this.saleId,
    this.bankAccountId,
    required this.paymentDate,
    required this.amountCents,
    required this.paymentMethod,
    this.receiptImagePath,
    this.notes,
    required this.isDeleted,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['sale_id'] = Variable<int>(saleId);
    if (!nullToAbsent || bankAccountId != null) {
      map['bank_account_id'] = Variable<int>(bankAccountId);
    }
    map['payment_date'] = Variable<String>(paymentDate);
    map['amount_cents'] = Variable<int>(amountCents);
    map['payment_method'] = Variable<String>(paymentMethod);
    if (!nullToAbsent || receiptImagePath != null) {
      map['receipt_image_path'] = Variable<String>(receiptImagePath);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_deleted'] = Variable<bool>(isDeleted);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<String>(deletedAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SalePaymentsCompanion toCompanion(bool nullToAbsent) {
    return SalePaymentsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      saleId: Value(saleId),
      bankAccountId: bankAccountId == null && nullToAbsent
          ? const Value.absent()
          : Value(bankAccountId),
      paymentDate: Value(paymentDate),
      amountCents: Value(amountCents),
      paymentMethod: Value(paymentMethod),
      receiptImagePath: receiptImagePath == null && nullToAbsent
          ? const Value.absent()
          : Value(receiptImagePath),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isDeleted: Value(isDeleted),
      deletedAt: deletedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(deletedAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SalePaymentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SalePaymentRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      saleId: serializer.fromJson<int>(json['saleId']),
      bankAccountId: serializer.fromJson<int?>(json['bankAccountId']),
      paymentDate: serializer.fromJson<String>(json['paymentDate']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      paymentMethod: serializer.fromJson<String>(json['paymentMethod']),
      receiptImagePath: serializer.fromJson<String?>(json['receiptImagePath']),
      notes: serializer.fromJson<String?>(json['notes']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      deletedAt: serializer.fromJson<String?>(json['deletedAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'saleId': serializer.toJson<int>(saleId),
      'bankAccountId': serializer.toJson<int?>(bankAccountId),
      'paymentDate': serializer.toJson<String>(paymentDate),
      'amountCents': serializer.toJson<int>(amountCents),
      'paymentMethod': serializer.toJson<String>(paymentMethod),
      'receiptImagePath': serializer.toJson<String?>(receiptImagePath),
      'notes': serializer.toJson<String?>(notes),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'deletedAt': serializer.toJson<String?>(deletedAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SalePaymentRow copyWith({
    int? id,
    String? uuid,
    int? saleId,
    Value<int?> bankAccountId = const Value.absent(),
    String? paymentDate,
    int? amountCents,
    String? paymentMethod,
    Value<String?> receiptImagePath = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isDeleted,
    Value<String?> deletedAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => SalePaymentRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    saleId: saleId ?? this.saleId,
    bankAccountId: bankAccountId.present
        ? bankAccountId.value
        : this.bankAccountId,
    paymentDate: paymentDate ?? this.paymentDate,
    amountCents: amountCents ?? this.amountCents,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    receiptImagePath: receiptImagePath.present
        ? receiptImagePath.value
        : this.receiptImagePath,
    notes: notes.present ? notes.value : this.notes,
    isDeleted: isDeleted ?? this.isDeleted,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SalePaymentRow copyWithCompanion(SalePaymentsCompanion data) {
    return SalePaymentRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      saleId: data.saleId.present ? data.saleId.value : this.saleId,
      bankAccountId: data.bankAccountId.present
          ? data.bankAccountId.value
          : this.bankAccountId,
      paymentDate: data.paymentDate.present
          ? data.paymentDate.value
          : this.paymentDate,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      paymentMethod: data.paymentMethod.present
          ? data.paymentMethod.value
          : this.paymentMethod,
      receiptImagePath: data.receiptImagePath.present
          ? data.receiptImagePath.value
          : this.receiptImagePath,
      notes: data.notes.present ? data.notes.value : this.notes,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SalePaymentRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleId: $saleId, ')
          ..write('bankAccountId: $bankAccountId, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('amountCents: $amountCents, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('receiptImagePath: $receiptImagePath, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    saleId,
    bankAccountId,
    paymentDate,
    amountCents,
    paymentMethod,
    receiptImagePath,
    notes,
    isDeleted,
    deletedAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SalePaymentRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.saleId == this.saleId &&
          other.bankAccountId == this.bankAccountId &&
          other.paymentDate == this.paymentDate &&
          other.amountCents == this.amountCents &&
          other.paymentMethod == this.paymentMethod &&
          other.receiptImagePath == this.receiptImagePath &&
          other.notes == this.notes &&
          other.isDeleted == this.isDeleted &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SalePaymentsCompanion extends UpdateCompanion<SalePaymentRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> saleId;
  final Value<int?> bankAccountId;
  final Value<String> paymentDate;
  final Value<int> amountCents;
  final Value<String> paymentMethod;
  final Value<String?> receiptImagePath;
  final Value<String?> notes;
  final Value<bool> isDeleted;
  final Value<String?> deletedAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const SalePaymentsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.saleId = const Value.absent(),
    this.bankAccountId = const Value.absent(),
    this.paymentDate = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.paymentMethod = const Value.absent(),
    this.receiptImagePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SalePaymentsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int saleId,
    this.bankAccountId = const Value.absent(),
    required String paymentDate,
    required int amountCents,
    required String paymentMethod,
    this.receiptImagePath = const Value.absent(),
    this.notes = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.deletedAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       saleId = Value(saleId),
       paymentDate = Value(paymentDate),
       amountCents = Value(amountCents),
       paymentMethod = Value(paymentMethod),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SalePaymentRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? saleId,
    Expression<int>? bankAccountId,
    Expression<String>? paymentDate,
    Expression<int>? amountCents,
    Expression<String>? paymentMethod,
    Expression<String>? receiptImagePath,
    Expression<String>? notes,
    Expression<bool>? isDeleted,
    Expression<String>? deletedAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (saleId != null) 'sale_id': saleId,
      if (bankAccountId != null) 'bank_account_id': bankAccountId,
      if (paymentDate != null) 'payment_date': paymentDate,
      if (amountCents != null) 'amount_cents': amountCents,
      if (paymentMethod != null) 'payment_method': paymentMethod,
      if (receiptImagePath != null) 'receipt_image_path': receiptImagePath,
      if (notes != null) 'notes': notes,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SalePaymentsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? saleId,
    Value<int?>? bankAccountId,
    Value<String>? paymentDate,
    Value<int>? amountCents,
    Value<String>? paymentMethod,
    Value<String?>? receiptImagePath,
    Value<String?>? notes,
    Value<bool>? isDeleted,
    Value<String?>? deletedAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return SalePaymentsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      saleId: saleId ?? this.saleId,
      bankAccountId: bankAccountId ?? this.bankAccountId,
      paymentDate: paymentDate ?? this.paymentDate,
      amountCents: amountCents ?? this.amountCents,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      receiptImagePath: receiptImagePath ?? this.receiptImagePath,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (saleId.present) {
      map['sale_id'] = Variable<int>(saleId.value);
    }
    if (bankAccountId.present) {
      map['bank_account_id'] = Variable<int>(bankAccountId.value);
    }
    if (paymentDate.present) {
      map['payment_date'] = Variable<String>(paymentDate.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (paymentMethod.present) {
      map['payment_method'] = Variable<String>(paymentMethod.value);
    }
    if (receiptImagePath.present) {
      map['receipt_image_path'] = Variable<String>(receiptImagePath.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<String>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SalePaymentsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleId: $saleId, ')
          ..write('bankAccountId: $bankAccountId, ')
          ..write('paymentDate: $paymentDate, ')
          ..write('amountCents: $amountCents, ')
          ..write('paymentMethod: $paymentMethod, ')
          ..write('receiptImagePath: $receiptImagePath, ')
          ..write('notes: $notes, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SaleInstallmentsTable extends SaleInstallments
    with TableInfo<$SaleInstallmentsTable, SaleInstallmentRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SaleInstallmentsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _uuidMeta = const VerificationMeta('uuid');
  @override
  late final GeneratedColumn<String> uuid = GeneratedColumn<String>(
    'uuid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _saleIdMeta = const VerificationMeta('saleId');
  @override
  late final GeneratedColumn<int> saleId = GeneratedColumn<int>(
    'sale_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sales (id) ON DELETE RESTRICT',
    ),
  );
  static const VerificationMeta _installmentNumberMeta = const VerificationMeta(
    'installmentNumber',
  );
  @override
  late final GeneratedColumn<int> installmentNumber = GeneratedColumn<int>(
    'installment_number',
    aliasedName,
    false,
    check: () => ComparableExpr(installmentNumber).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dueDateMeta = const VerificationMeta(
    'dueDate',
  );
  @override
  late final GeneratedColumn<String> dueDate = GeneratedColumn<String>(
    'due_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountCentsMeta = const VerificationMeta(
    'amountCents',
  );
  @override
  late final GeneratedColumn<int> amountCents = GeneratedColumn<int>(
    'amount_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(amountCents).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _paidCentsMeta = const VerificationMeta(
    'paidCents',
  );
  @override
  late final GeneratedColumn<int> paidCents = GeneratedColumn<int>(
    'paid_cents',
    aliasedName,
    false,
    check: () => ComparableExpr(paidCents).isBiggerOrEqualValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    check: () => status.isIn(const ['PENDIENTE', 'PAGADO']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('PENDIENTE'),
  );
  static const VerificationMeta _paidAtMeta = const VerificationMeta('paidAt');
  @override
  late final GeneratedColumn<String> paidAt = GeneratedColumn<String>(
    'paid_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<String> createdAt = GeneratedColumn<String>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<String> updatedAt = GeneratedColumn<String>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    uuid,
    saleId,
    installmentNumber,
    dueDate,
    amountCents,
    paidCents,
    status,
    paidAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sale_installments';
  @override
  VerificationContext validateIntegrity(
    Insertable<SaleInstallmentRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('uuid')) {
      context.handle(
        _uuidMeta,
        uuid.isAcceptableOrUnknown(data['uuid']!, _uuidMeta),
      );
    } else if (isInserting) {
      context.missing(_uuidMeta);
    }
    if (data.containsKey('sale_id')) {
      context.handle(
        _saleIdMeta,
        saleId.isAcceptableOrUnknown(data['sale_id']!, _saleIdMeta),
      );
    } else if (isInserting) {
      context.missing(_saleIdMeta);
    }
    if (data.containsKey('installment_number')) {
      context.handle(
        _installmentNumberMeta,
        installmentNumber.isAcceptableOrUnknown(
          data['installment_number']!,
          _installmentNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_installmentNumberMeta);
    }
    if (data.containsKey('due_date')) {
      context.handle(
        _dueDateMeta,
        dueDate.isAcceptableOrUnknown(data['due_date']!, _dueDateMeta),
      );
    } else if (isInserting) {
      context.missing(_dueDateMeta);
    }
    if (data.containsKey('amount_cents')) {
      context.handle(
        _amountCentsMeta,
        amountCents.isAcceptableOrUnknown(
          data['amount_cents']!,
          _amountCentsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_amountCentsMeta);
    }
    if (data.containsKey('paid_cents')) {
      context.handle(
        _paidCentsMeta,
        paidCents.isAcceptableOrUnknown(data['paid_cents']!, _paidCentsMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('paid_at')) {
      context.handle(
        _paidAtMeta,
        paidAt.isAcceptableOrUnknown(data['paid_at']!, _paidAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SaleInstallmentRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SaleInstallmentRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      uuid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}uuid'],
      )!,
      saleId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sale_id'],
      )!,
      installmentNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}installment_number'],
      )!,
      dueDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}due_date'],
      )!,
      amountCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_cents'],
      )!,
      paidCents: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}paid_cents'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      paidAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}paid_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SaleInstallmentsTable createAlias(String alias) {
    return $SaleInstallmentsTable(attachedDatabase, alias);
  }
}

class SaleInstallmentRow extends DataClass
    implements Insertable<SaleInstallmentRow> {
  final int id;
  final String uuid;
  final int saleId;
  final int installmentNumber;
  final String dueDate;
  final int amountCents;
  final int paidCents;
  final String status;
  final String? paidAt;
  final String createdAt;
  final String updatedAt;
  const SaleInstallmentRow({
    required this.id,
    required this.uuid,
    required this.saleId,
    required this.installmentNumber,
    required this.dueDate,
    required this.amountCents,
    required this.paidCents,
    required this.status,
    this.paidAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['uuid'] = Variable<String>(uuid);
    map['sale_id'] = Variable<int>(saleId);
    map['installment_number'] = Variable<int>(installmentNumber);
    map['due_date'] = Variable<String>(dueDate);
    map['amount_cents'] = Variable<int>(amountCents);
    map['paid_cents'] = Variable<int>(paidCents);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || paidAt != null) {
      map['paid_at'] = Variable<String>(paidAt);
    }
    map['created_at'] = Variable<String>(createdAt);
    map['updated_at'] = Variable<String>(updatedAt);
    return map;
  }

  SaleInstallmentsCompanion toCompanion(bool nullToAbsent) {
    return SaleInstallmentsCompanion(
      id: Value(id),
      uuid: Value(uuid),
      saleId: Value(saleId),
      installmentNumber: Value(installmentNumber),
      dueDate: Value(dueDate),
      amountCents: Value(amountCents),
      paidCents: Value(paidCents),
      status: Value(status),
      paidAt: paidAt == null && nullToAbsent
          ? const Value.absent()
          : Value(paidAt),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SaleInstallmentRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SaleInstallmentRow(
      id: serializer.fromJson<int>(json['id']),
      uuid: serializer.fromJson<String>(json['uuid']),
      saleId: serializer.fromJson<int>(json['saleId']),
      installmentNumber: serializer.fromJson<int>(json['installmentNumber']),
      dueDate: serializer.fromJson<String>(json['dueDate']),
      amountCents: serializer.fromJson<int>(json['amountCents']),
      paidCents: serializer.fromJson<int>(json['paidCents']),
      status: serializer.fromJson<String>(json['status']),
      paidAt: serializer.fromJson<String?>(json['paidAt']),
      createdAt: serializer.fromJson<String>(json['createdAt']),
      updatedAt: serializer.fromJson<String>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'uuid': serializer.toJson<String>(uuid),
      'saleId': serializer.toJson<int>(saleId),
      'installmentNumber': serializer.toJson<int>(installmentNumber),
      'dueDate': serializer.toJson<String>(dueDate),
      'amountCents': serializer.toJson<int>(amountCents),
      'paidCents': serializer.toJson<int>(paidCents),
      'status': serializer.toJson<String>(status),
      'paidAt': serializer.toJson<String?>(paidAt),
      'createdAt': serializer.toJson<String>(createdAt),
      'updatedAt': serializer.toJson<String>(updatedAt),
    };
  }

  SaleInstallmentRow copyWith({
    int? id,
    String? uuid,
    int? saleId,
    int? installmentNumber,
    String? dueDate,
    int? amountCents,
    int? paidCents,
    String? status,
    Value<String?> paidAt = const Value.absent(),
    String? createdAt,
    String? updatedAt,
  }) => SaleInstallmentRow(
    id: id ?? this.id,
    uuid: uuid ?? this.uuid,
    saleId: saleId ?? this.saleId,
    installmentNumber: installmentNumber ?? this.installmentNumber,
    dueDate: dueDate ?? this.dueDate,
    amountCents: amountCents ?? this.amountCents,
    paidCents: paidCents ?? this.paidCents,
    status: status ?? this.status,
    paidAt: paidAt.present ? paidAt.value : this.paidAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SaleInstallmentRow copyWithCompanion(SaleInstallmentsCompanion data) {
    return SaleInstallmentRow(
      id: data.id.present ? data.id.value : this.id,
      uuid: data.uuid.present ? data.uuid.value : this.uuid,
      saleId: data.saleId.present ? data.saleId.value : this.saleId,
      installmentNumber: data.installmentNumber.present
          ? data.installmentNumber.value
          : this.installmentNumber,
      dueDate: data.dueDate.present ? data.dueDate.value : this.dueDate,
      amountCents: data.amountCents.present
          ? data.amountCents.value
          : this.amountCents,
      paidCents: data.paidCents.present ? data.paidCents.value : this.paidCents,
      status: data.status.present ? data.status.value : this.status,
      paidAt: data.paidAt.present ? data.paidAt.value : this.paidAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SaleInstallmentRow(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleId: $saleId, ')
          ..write('installmentNumber: $installmentNumber, ')
          ..write('dueDate: $dueDate, ')
          ..write('amountCents: $amountCents, ')
          ..write('paidCents: $paidCents, ')
          ..write('status: $status, ')
          ..write('paidAt: $paidAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    uuid,
    saleId,
    installmentNumber,
    dueDate,
    amountCents,
    paidCents,
    status,
    paidAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SaleInstallmentRow &&
          other.id == this.id &&
          other.uuid == this.uuid &&
          other.saleId == this.saleId &&
          other.installmentNumber == this.installmentNumber &&
          other.dueDate == this.dueDate &&
          other.amountCents == this.amountCents &&
          other.paidCents == this.paidCents &&
          other.status == this.status &&
          other.paidAt == this.paidAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SaleInstallmentsCompanion extends UpdateCompanion<SaleInstallmentRow> {
  final Value<int> id;
  final Value<String> uuid;
  final Value<int> saleId;
  final Value<int> installmentNumber;
  final Value<String> dueDate;
  final Value<int> amountCents;
  final Value<int> paidCents;
  final Value<String> status;
  final Value<String?> paidAt;
  final Value<String> createdAt;
  final Value<String> updatedAt;
  const SaleInstallmentsCompanion({
    this.id = const Value.absent(),
    this.uuid = const Value.absent(),
    this.saleId = const Value.absent(),
    this.installmentNumber = const Value.absent(),
    this.dueDate = const Value.absent(),
    this.amountCents = const Value.absent(),
    this.paidCents = const Value.absent(),
    this.status = const Value.absent(),
    this.paidAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SaleInstallmentsCompanion.insert({
    this.id = const Value.absent(),
    required String uuid,
    required int saleId,
    required int installmentNumber,
    required String dueDate,
    required int amountCents,
    this.paidCents = const Value.absent(),
    this.status = const Value.absent(),
    this.paidAt = const Value.absent(),
    required String createdAt,
    required String updatedAt,
  }) : uuid = Value(uuid),
       saleId = Value(saleId),
       installmentNumber = Value(installmentNumber),
       dueDate = Value(dueDate),
       amountCents = Value(amountCents),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SaleInstallmentRow> custom({
    Expression<int>? id,
    Expression<String>? uuid,
    Expression<int>? saleId,
    Expression<int>? installmentNumber,
    Expression<String>? dueDate,
    Expression<int>? amountCents,
    Expression<int>? paidCents,
    Expression<String>? status,
    Expression<String>? paidAt,
    Expression<String>? createdAt,
    Expression<String>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (uuid != null) 'uuid': uuid,
      if (saleId != null) 'sale_id': saleId,
      if (installmentNumber != null) 'installment_number': installmentNumber,
      if (dueDate != null) 'due_date': dueDate,
      if (amountCents != null) 'amount_cents': amountCents,
      if (paidCents != null) 'paid_cents': paidCents,
      if (status != null) 'status': status,
      if (paidAt != null) 'paid_at': paidAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SaleInstallmentsCompanion copyWith({
    Value<int>? id,
    Value<String>? uuid,
    Value<int>? saleId,
    Value<int>? installmentNumber,
    Value<String>? dueDate,
    Value<int>? amountCents,
    Value<int>? paidCents,
    Value<String>? status,
    Value<String?>? paidAt,
    Value<String>? createdAt,
    Value<String>? updatedAt,
  }) {
    return SaleInstallmentsCompanion(
      id: id ?? this.id,
      uuid: uuid ?? this.uuid,
      saleId: saleId ?? this.saleId,
      installmentNumber: installmentNumber ?? this.installmentNumber,
      dueDate: dueDate ?? this.dueDate,
      amountCents: amountCents ?? this.amountCents,
      paidCents: paidCents ?? this.paidCents,
      status: status ?? this.status,
      paidAt: paidAt ?? this.paidAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (uuid.present) {
      map['uuid'] = Variable<String>(uuid.value);
    }
    if (saleId.present) {
      map['sale_id'] = Variable<int>(saleId.value);
    }
    if (installmentNumber.present) {
      map['installment_number'] = Variable<int>(installmentNumber.value);
    }
    if (dueDate.present) {
      map['due_date'] = Variable<String>(dueDate.value);
    }
    if (amountCents.present) {
      map['amount_cents'] = Variable<int>(amountCents.value);
    }
    if (paidCents.present) {
      map['paid_cents'] = Variable<int>(paidCents.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (paidAt.present) {
      map['paid_at'] = Variable<String>(paidAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<String>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<String>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SaleInstallmentsCompanion(')
          ..write('id: $id, ')
          ..write('uuid: $uuid, ')
          ..write('saleId: $saleId, ')
          ..write('installmentNumber: $installmentNumber, ')
          ..write('dueDate: $dueDate, ')
          ..write('amountCents: $amountCents, ')
          ..write('paidCents: $paidCents, ')
          ..write('status: $status, ')
          ..write('paidAt: $paidAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $BusinessConfigsTable businessConfigs = $BusinessConfigsTable(
    this,
  );
  late final $BankAccountsTable bankAccounts = $BankAccountsTable(this);
  late final $MessageTemplatesTable messageTemplates = $MessageTemplatesTable(
    this,
  );
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $PurchasesTable purchases = $PurchasesTable(this);
  late final $ProductsTable products = $ProductsTable(this);
  late final $StockAdjustmentsTable stockAdjustments = $StockAdjustmentsTable(
    this,
  );
  late final $CustomersTable customers = $CustomersTable(this);
  late final $SalesTable sales = $SalesTable(this);
  late final $SaleItemsTable saleItems = $SaleItemsTable(this);
  late final $SalePaymentsTable salePayments = $SalePaymentsTable(this);
  late final $SaleInstallmentsTable saleInstallments = $SaleInstallmentsTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    businessConfigs,
    bankAccounts,
    messageTemplates,
    categories,
    purchases,
    products,
    stockAdjustments,
    customers,
    sales,
    saleItems,
    salePayments,
    saleInstallments,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'bank_accounts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sale_payments', kind: UpdateKind.update)],
    ),
  ]);
}

typedef $$BusinessConfigsTableCreateCompanionBuilder =
    BusinessConfigsCompanion Function({
      Value<int> id,
      Value<bool> onboardingCompleted,
      Value<String> companyName,
      Value<String?> logoPath,
      Value<String> countryName,
      Value<String> phoneCountryCode,
      Value<String> phoneNumber,
      Value<String> currencyCode,
      Value<String?> address,
      Value<String?> socialLinks,
      Value<String> thankYouMessage,
      Value<String> themeMode,
      Value<String> themePaletteId,
      Value<bool> securityEnabled,
      Value<bool> biometricEnabled,
      Value<String?> securityRecoveryQuestion,
      Value<int> autoLockSeconds,
      Value<bool> privacyHideAmounts,
      Value<int> autoBackupFrequencyDays,
      Value<String?> lastBackupAt,
      Value<int> reminderHour,
      required String updatedAt,
    });
typedef $$BusinessConfigsTableUpdateCompanionBuilder =
    BusinessConfigsCompanion Function({
      Value<int> id,
      Value<bool> onboardingCompleted,
      Value<String> companyName,
      Value<String?> logoPath,
      Value<String> countryName,
      Value<String> phoneCountryCode,
      Value<String> phoneNumber,
      Value<String> currencyCode,
      Value<String?> address,
      Value<String?> socialLinks,
      Value<String> thankYouMessage,
      Value<String> themeMode,
      Value<String> themePaletteId,
      Value<bool> securityEnabled,
      Value<bool> biometricEnabled,
      Value<String?> securityRecoveryQuestion,
      Value<int> autoLockSeconds,
      Value<bool> privacyHideAmounts,
      Value<int> autoBackupFrequencyDays,
      Value<String?> lastBackupAt,
      Value<int> reminderHour,
      Value<String> updatedAt,
    });

class $$BusinessConfigsTableFilterComposer
    extends Composer<_$AppDatabase, $BusinessConfigsTable> {
  $$BusinessConfigsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneCountryCode => $composableBuilder(
    column: $table.phoneCountryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get socialLinks => $composableBuilder(
    column: $table.socialLinks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get thankYouMessage => $composableBuilder(
    column: $table.thankYouMessage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themePaletteId => $composableBuilder(
    column: $table.themePaletteId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get securityEnabled => $composableBuilder(
    column: $table.securityEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get securityRecoveryQuestion => $composableBuilder(
    column: $table.securityRecoveryQuestion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get autoLockSeconds => $composableBuilder(
    column: $table.autoLockSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get privacyHideAmounts => $composableBuilder(
    column: $table.privacyHideAmounts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get autoBackupFrequencyDays => $composableBuilder(
    column: $table.autoBackupFrequencyDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$BusinessConfigsTableOrderingComposer
    extends Composer<_$AppDatabase, $BusinessConfigsTable> {
  $$BusinessConfigsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get logoPath => $composableBuilder(
    column: $table.logoPath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneCountryCode => $composableBuilder(
    column: $table.phoneCountryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get socialLinks => $composableBuilder(
    column: $table.socialLinks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get thankYouMessage => $composableBuilder(
    column: $table.thankYouMessage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themePaletteId => $composableBuilder(
    column: $table.themePaletteId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get securityEnabled => $composableBuilder(
    column: $table.securityEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get securityRecoveryQuestion => $composableBuilder(
    column: $table.securityRecoveryQuestion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get autoLockSeconds => $composableBuilder(
    column: $table.autoLockSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get privacyHideAmounts => $composableBuilder(
    column: $table.privacyHideAmounts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get autoBackupFrequencyDays => $composableBuilder(
    column: $table.autoBackupFrequencyDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BusinessConfigsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BusinessConfigsTable> {
  $$BusinessConfigsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<bool> get onboardingCompleted => $composableBuilder(
    column: $table.onboardingCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get companyName => $composableBuilder(
    column: $table.companyName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get logoPath =>
      $composableBuilder(column: $table.logoPath, builder: (column) => column);

  GeneratedColumn<String> get countryName => $composableBuilder(
    column: $table.countryName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneCountryCode => $composableBuilder(
    column: $table.phoneCountryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get currencyCode => $composableBuilder(
    column: $table.currencyCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get socialLinks => $composableBuilder(
    column: $table.socialLinks,
    builder: (column) => column,
  );

  GeneratedColumn<String> get thankYouMessage => $composableBuilder(
    column: $table.thankYouMessage,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get themePaletteId => $composableBuilder(
    column: $table.themePaletteId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get securityEnabled => $composableBuilder(
    column: $table.securityEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get securityRecoveryQuestion => $composableBuilder(
    column: $table.securityRecoveryQuestion,
    builder: (column) => column,
  );

  GeneratedColumn<int> get autoLockSeconds => $composableBuilder(
    column: $table.autoLockSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get privacyHideAmounts => $composableBuilder(
    column: $table.privacyHideAmounts,
    builder: (column) => column,
  );

  GeneratedColumn<int> get autoBackupFrequencyDays => $composableBuilder(
    column: $table.autoBackupFrequencyDays,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastBackupAt => $composableBuilder(
    column: $table.lastBackupAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$BusinessConfigsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BusinessConfigsTable,
          BusinessConfigRow,
          $$BusinessConfigsTableFilterComposer,
          $$BusinessConfigsTableOrderingComposer,
          $$BusinessConfigsTableAnnotationComposer,
          $$BusinessConfigsTableCreateCompanionBuilder,
          $$BusinessConfigsTableUpdateCompanionBuilder,
          (
            BusinessConfigRow,
            BaseReferences<
              _$AppDatabase,
              $BusinessConfigsTable,
              BusinessConfigRow
            >,
          ),
          BusinessConfigRow,
          PrefetchHooks Function()
        > {
  $$BusinessConfigsTableTableManager(
    _$AppDatabase db,
    $BusinessConfigsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BusinessConfigsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BusinessConfigsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BusinessConfigsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<String> companyName = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<String> countryName = const Value.absent(),
                Value<String> phoneCountryCode = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> socialLinks = const Value.absent(),
                Value<String> thankYouMessage = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> themePaletteId = const Value.absent(),
                Value<bool> securityEnabled = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<String?> securityRecoveryQuestion = const Value.absent(),
                Value<int> autoLockSeconds = const Value.absent(),
                Value<bool> privacyHideAmounts = const Value.absent(),
                Value<int> autoBackupFrequencyDays = const Value.absent(),
                Value<String?> lastBackupAt = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => BusinessConfigsCompanion(
                id: id,
                onboardingCompleted: onboardingCompleted,
                companyName: companyName,
                logoPath: logoPath,
                countryName: countryName,
                phoneCountryCode: phoneCountryCode,
                phoneNumber: phoneNumber,
                currencyCode: currencyCode,
                address: address,
                socialLinks: socialLinks,
                thankYouMessage: thankYouMessage,
                themeMode: themeMode,
                themePaletteId: themePaletteId,
                securityEnabled: securityEnabled,
                biometricEnabled: biometricEnabled,
                securityRecoveryQuestion: securityRecoveryQuestion,
                autoLockSeconds: autoLockSeconds,
                privacyHideAmounts: privacyHideAmounts,
                autoBackupFrequencyDays: autoBackupFrequencyDays,
                lastBackupAt: lastBackupAt,
                reminderHour: reminderHour,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<bool> onboardingCompleted = const Value.absent(),
                Value<String> companyName = const Value.absent(),
                Value<String?> logoPath = const Value.absent(),
                Value<String> countryName = const Value.absent(),
                Value<String> phoneCountryCode = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<String> currencyCode = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> socialLinks = const Value.absent(),
                Value<String> thankYouMessage = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> themePaletteId = const Value.absent(),
                Value<bool> securityEnabled = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<String?> securityRecoveryQuestion = const Value.absent(),
                Value<int> autoLockSeconds = const Value.absent(),
                Value<bool> privacyHideAmounts = const Value.absent(),
                Value<int> autoBackupFrequencyDays = const Value.absent(),
                Value<String?> lastBackupAt = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                required String updatedAt,
              }) => BusinessConfigsCompanion.insert(
                id: id,
                onboardingCompleted: onboardingCompleted,
                companyName: companyName,
                logoPath: logoPath,
                countryName: countryName,
                phoneCountryCode: phoneCountryCode,
                phoneNumber: phoneNumber,
                currencyCode: currencyCode,
                address: address,
                socialLinks: socialLinks,
                thankYouMessage: thankYouMessage,
                themeMode: themeMode,
                themePaletteId: themePaletteId,
                securityEnabled: securityEnabled,
                biometricEnabled: biometricEnabled,
                securityRecoveryQuestion: securityRecoveryQuestion,
                autoLockSeconds: autoLockSeconds,
                privacyHideAmounts: privacyHideAmounts,
                autoBackupFrequencyDays: autoBackupFrequencyDays,
                lastBackupAt: lastBackupAt,
                reminderHour: reminderHour,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BusinessConfigsTable, BusinessConfigRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $BusinessConfigsTable,
                    BusinessConfigRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$BusinessConfigsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BusinessConfigsTable,
      BusinessConfigRow,
      $$BusinessConfigsTableFilterComposer,
      $$BusinessConfigsTableOrderingComposer,
      $$BusinessConfigsTableAnnotationComposer,
      $$BusinessConfigsTableCreateCompanionBuilder,
      $$BusinessConfigsTableUpdateCompanionBuilder,
      (
        BusinessConfigRow,
        BaseReferences<_$AppDatabase, $BusinessConfigsTable, BusinessConfigRow>,
      ),
      BusinessConfigRow,
      PrefetchHooks Function()
    >;
typedef $$BankAccountsTableCreateCompanionBuilder =
    BankAccountsCompanion Function({
      Value<int> id,
      required String uuid,
      required String bankName,
      Value<String> accountType,
      required String accountNumber,
      required String holderName,
      Value<String?> holderIdDoc,
      Value<bool> isPrimary,
      Value<bool> isDeleted,
      Value<String?> deletedAt,
      required String createdAt,
      required String updatedAt,
    });
typedef $$BankAccountsTableUpdateCompanionBuilder =
    BankAccountsCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<String> bankName,
      Value<String> accountType,
      Value<String> accountNumber,
      Value<String> holderName,
      Value<String?> holderIdDoc,
      Value<bool> isPrimary,
      Value<bool> isDeleted,
      Value<String?> deletedAt,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$BankAccountsTableReferences
    extends BaseReferences<_$AppDatabase, $BankAccountsTable, BankAccountRow> {
  $$BankAccountsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SalePaymentsTable, List<SalePaymentRow>>
  _salePaymentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.salePayments,
    aliasName: 'bank_accounts__id__sale_payments__bank_account_id',
  );

  $$SalePaymentsTableProcessedTableManager get salePaymentsRefs {
    final manager = $$SalePaymentsTableTableManager(
      $_db,
      $_db.salePayments,
    ).filter((f) => f.bankAccountId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_salePaymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$BankAccountsTableFilterComposer
    extends Composer<_$AppDatabase, $BankAccountsTable> {
  $$BankAccountsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get holderName => $composableBuilder(
    column: $table.holderName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get holderIdDoc => $composableBuilder(
    column: $table.holderIdDoc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> salePaymentsRefs(
    Expression<bool> Function($$SalePaymentsTableFilterComposer f) f,
  ) {
    final $$SalePaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salePayments,
      getReferencedColumn: (t) => t.bankAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalePaymentsTableFilterComposer(
            $db: $db,
            $table: $db.salePayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BankAccountsTableOrderingComposer
    extends Composer<_$AppDatabase, $BankAccountsTable> {
  $$BankAccountsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bankName => $composableBuilder(
    column: $table.bankName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get holderName => $composableBuilder(
    column: $table.holderName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get holderIdDoc => $composableBuilder(
    column: $table.holderIdDoc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPrimary => $composableBuilder(
    column: $table.isPrimary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$BankAccountsTableAnnotationComposer
    extends Composer<_$AppDatabase, $BankAccountsTable> {
  $$BankAccountsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get bankName =>
      $composableBuilder(column: $table.bankName, builder: (column) => column);

  GeneratedColumn<String> get accountType => $composableBuilder(
    column: $table.accountType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get accountNumber => $composableBuilder(
    column: $table.accountNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get holderName => $composableBuilder(
    column: $table.holderName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get holderIdDoc => $composableBuilder(
    column: $table.holderIdDoc,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPrimary =>
      $composableBuilder(column: $table.isPrimary, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> salePaymentsRefs<T extends Object>(
    Expression<T> Function($$SalePaymentsTableAnnotationComposer a) f,
  ) {
    final $$SalePaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salePayments,
      getReferencedColumn: (t) => t.bankAccountId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalePaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.salePayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$BankAccountsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $BankAccountsTable,
          BankAccountRow,
          $$BankAccountsTableFilterComposer,
          $$BankAccountsTableOrderingComposer,
          $$BankAccountsTableAnnotationComposer,
          $$BankAccountsTableCreateCompanionBuilder,
          $$BankAccountsTableUpdateCompanionBuilder,
          (BankAccountRow, $$BankAccountsTableReferences),
          BankAccountRow,
          PrefetchHooks Function({bool salePaymentsRefs})
        > {
  $$BankAccountsTableTableManager(_$AppDatabase db, $BankAccountsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$BankAccountsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$BankAccountsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$BankAccountsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> bankName = const Value.absent(),
                Value<String> accountType = const Value.absent(),
                Value<String> accountNumber = const Value.absent(),
                Value<String> holderName = const Value.absent(),
                Value<String?> holderIdDoc = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => BankAccountsCompanion(
                id: id,
                uuid: uuid,
                bankName: bankName,
                accountType: accountType,
                accountNumber: accountNumber,
                holderName: holderName,
                holderIdDoc: holderIdDoc,
                isPrimary: isPrimary,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required String bankName,
                Value<String> accountType = const Value.absent(),
                required String accountNumber,
                required String holderName,
                Value<String?> holderIdDoc = const Value.absent(),
                Value<bool> isPrimary = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => BankAccountsCompanion.insert(
                id: id,
                uuid: uuid,
                bankName: bankName,
                accountType: accountType,
                accountNumber: accountNumber,
                holderName: holderName,
                holderIdDoc: holderIdDoc,
                isPrimary: isPrimary,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$BankAccountsTable, BankAccountRow>(table),
                  $$BankAccountsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({salePaymentsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (salePaymentsRefs) db.salePayments],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (salePaymentsRefs)
                    await $_getPrefetchedDataByColumns<
                      BankAccountRow,
                      $BankAccountsTable,
                      SalePaymentRow,
                      $SalePaymentsTable
                    >(
                      currentTable: table,
                      referencedTable: $$BankAccountsTableReferences
                          ._salePaymentsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$BankAccountsTableReferences(
                            db,
                            table,
                            p0,
                          ).salePaymentsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'bank_account_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$BankAccountsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $BankAccountsTable,
      BankAccountRow,
      $$BankAccountsTableFilterComposer,
      $$BankAccountsTableOrderingComposer,
      $$BankAccountsTableAnnotationComposer,
      $$BankAccountsTableCreateCompanionBuilder,
      $$BankAccountsTableUpdateCompanionBuilder,
      (BankAccountRow, $$BankAccountsTableReferences),
      BankAccountRow,
      PrefetchHooks Function({bool salePaymentsRefs})
    >;
typedef $$MessageTemplatesTableCreateCompanionBuilder =
    MessageTemplatesCompanion Function({
      Value<int> id,
      required String templateKey,
      required String title,
      required String body,
      Value<String> targetModule,
      Value<bool> isActive,
      required String updatedAt,
    });
typedef $$MessageTemplatesTableUpdateCompanionBuilder =
    MessageTemplatesCompanion Function({
      Value<int> id,
      Value<String> templateKey,
      Value<String> title,
      Value<String> body,
      Value<String> targetModule,
      Value<bool> isActive,
      Value<String> updatedAt,
    });

class $$MessageTemplatesTableFilterComposer
    extends Composer<_$AppDatabase, $MessageTemplatesTable> {
  $$MessageTemplatesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetModule => $composableBuilder(
    column: $table.targetModule,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MessageTemplatesTableOrderingComposer
    extends Composer<_$AppDatabase, $MessageTemplatesTable> {
  $$MessageTemplatesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get body => $composableBuilder(
    column: $table.body,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetModule => $composableBuilder(
    column: $table.targetModule,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MessageTemplatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MessageTemplatesTable> {
  $$MessageTemplatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get templateKey => $composableBuilder(
    column: $table.templateKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get body =>
      $composableBuilder(column: $table.body, builder: (column) => column);

  GeneratedColumn<String> get targetModule => $composableBuilder(
    column: $table.targetModule,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$MessageTemplatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MessageTemplatesTable,
          MessageTemplateRow,
          $$MessageTemplatesTableFilterComposer,
          $$MessageTemplatesTableOrderingComposer,
          $$MessageTemplatesTableAnnotationComposer,
          $$MessageTemplatesTableCreateCompanionBuilder,
          $$MessageTemplatesTableUpdateCompanionBuilder,
          (
            MessageTemplateRow,
            BaseReferences<
              _$AppDatabase,
              $MessageTemplatesTable,
              MessageTemplateRow
            >,
          ),
          MessageTemplateRow,
          PrefetchHooks Function()
        > {
  $$MessageTemplatesTableTableManager(
    _$AppDatabase db,
    $MessageTemplatesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MessageTemplatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MessageTemplatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MessageTemplatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> templateKey = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> body = const Value.absent(),
                Value<String> targetModule = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => MessageTemplatesCompanion(
                id: id,
                templateKey: templateKey,
                title: title,
                body: body,
                targetModule: targetModule,
                isActive: isActive,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String templateKey,
                required String title,
                required String body,
                Value<String> targetModule = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required String updatedAt,
              }) => MessageTemplatesCompanion.insert(
                id: id,
                templateKey: templateKey,
                title: title,
                body: body,
                targetModule: targetModule,
                isActive: isActive,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MessageTemplatesTable, MessageTemplateRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $MessageTemplatesTable,
                    MessageTemplateRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MessageTemplatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MessageTemplatesTable,
      MessageTemplateRow,
      $$MessageTemplatesTableFilterComposer,
      $$MessageTemplatesTableOrderingComposer,
      $$MessageTemplatesTableAnnotationComposer,
      $$MessageTemplatesTableCreateCompanionBuilder,
      $$MessageTemplatesTableUpdateCompanionBuilder,
      (
        MessageTemplateRow,
        BaseReferences<
          _$AppDatabase,
          $MessageTemplatesTable,
          MessageTemplateRow
        >,
      ),
      MessageTemplateRow,
      PrefetchHooks Function()
    >;
typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String uuid,
  required String name,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  required String createdAt,
  required String updatedAt,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> uuid,
  Value<String> name,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  Value<String> createdAt,
  Value<String> updatedAt,
});

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, CategoryRow> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PurchasesTable, List<PurchaseRow>>
  _purchasesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.purchases,
    aliasName: 'categories__id__purchases__category_id',
  );

  $$PurchasesTableProcessedTableManager get purchasesRefs {
    final manager = $$PurchasesTableTableManager(
      $_db,
      $_db.purchases,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_purchasesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ProductsTable, List<ProductRow>>
  _productsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.products,
    aliasName: 'categories__id__products__category_id',
  );

  $$ProductsTableProcessedTableManager get productsRefs {
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> purchasesRefs(
    Expression<bool> Function($$PurchasesTableFilterComposer f) f,
  ) {
    final $$PurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableFilterComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> productsRefs(
    Expression<bool> Function($$ProductsTableFilterComposer f) f,
  ) {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> purchasesRefs<T extends Object>(
    Expression<T> Function($$PurchasesTableAnnotationComposer a) f,
  ) {
    final $$PurchasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> productsRefs<T extends Object>(
    Expression<T> Function($$ProductsTableAnnotationComposer a) f,
  ) {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriesTable,
          CategoryRow,
          $$CategoriesTableFilterComposer,
          $$CategoriesTableOrderingComposer,
          $$CategoriesTableAnnotationComposer,
          $$CategoriesTableCreateCompanionBuilder,
          $$CategoriesTableUpdateCompanionBuilder,
          (CategoryRow, $$CategoriesTableReferences),
          CategoryRow,
          PrefetchHooks Function({bool purchasesRefs, bool productsRefs})
        > {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => CategoriesCompanion(
                id: id,
                uuid: uuid,
                name: name,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required String name,
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => CategoriesCompanion.insert(
                id: id,
                uuid: uuid,
                name: name,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CategoriesTable, CategoryRow>(table),
                  $$CategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({purchasesRefs = false, productsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (purchasesRefs) db.purchases,
                    if (productsRefs) db.products,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (purchasesRefs)
                        await $_getPrefetchedDataByColumns<
                          CategoryRow,
                          $CategoriesTable,
                          PurchaseRow,
                          $PurchasesTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._purchasesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).purchasesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                      if (productsRefs)
                        await $_getPrefetchedDataByColumns<
                          CategoryRow,
                          $CategoriesTable,
                          ProductRow,
                          $ProductsTable
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriesTableReferences
                              ._productsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriesTableReferences(
                                db,
                                table,
                                p0,
                              ).productsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'category_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriesTable,
      CategoryRow,
      $$CategoriesTableFilterComposer,
      $$CategoriesTableOrderingComposer,
      $$CategoriesTableAnnotationComposer,
      $$CategoriesTableCreateCompanionBuilder,
      $$CategoriesTableUpdateCompanionBuilder,
      (CategoryRow, $$CategoriesTableReferences),
      CategoryRow,
      PrefetchHooks Function({bool purchasesRefs, bool productsRefs})
    >;
typedef $$PurchasesTableCreateCompanionBuilder = PurchasesCompanion Function({
  Value<int> id,
  required String uuid,
  required int sequenceNumber,
  required int categoryId,
  required String name,
  required String purchaseDate,
  Value<String> status,
  Value<bool> allowsPartialPayments,
  Value<int> additionalExpensesCents,
  Value<String?> additionalExpensesNote,
  Value<String?> notes,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  required String createdAt,
  required String updatedAt,
});
typedef $$PurchasesTableUpdateCompanionBuilder = PurchasesCompanion Function({
  Value<int> id,
  Value<String> uuid,
  Value<int> sequenceNumber,
  Value<int> categoryId,
  Value<String> name,
  Value<String> purchaseDate,
  Value<String> status,
  Value<bool> allowsPartialPayments,
  Value<int> additionalExpensesCents,
  Value<String?> additionalExpensesNote,
  Value<String?> notes,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  Value<String> createdAt,
  Value<String> updatedAt,
});

final class $$PurchasesTableReferences
    extends BaseReferences<_$AppDatabase, $PurchasesTable, PurchaseRow> {
  $$PurchasesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('purchases__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ProductsTable, List<ProductRow>>
  _productsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.products,
    aliasName: 'purchases__id__products__purchase_id',
  );

  $$ProductsTableProcessedTableManager get productsRefs {
    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.purchaseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_productsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$StockAdjustmentsTable, List<StockAdjustmentRow>>
  _stockAdjustmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.stockAdjustments,
    aliasName: 'purchases__id__stock_adjustments__purchase_id',
  );

  $$StockAdjustmentsTableProcessedTableManager get stockAdjustmentsRefs {
    final manager = $$StockAdjustmentsTableTableManager(
      $_db,
      $_db.stockAdjustments,
    ).filter((f) => f.purchaseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stockAdjustmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItemRow>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: 'purchases__id__sale_items__purchase_id',
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.purchaseId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PurchasesTableFilterComposer
    extends Composer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowsPartialPayments => $composableBuilder(
    column: $table.allowsPartialPayments,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get additionalExpensesCents => $composableBuilder(
    column: $table.additionalExpensesCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get additionalExpensesNote => $composableBuilder(
    column: $table.additionalExpensesNote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> productsRefs(
    Expression<bool> Function($$ProductsTableFilterComposer f) f,
  ) {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> stockAdjustmentsRefs(
    Expression<bool> Function($$StockAdjustmentsTableFilterComposer f) f,
  ) {
    final $$StockAdjustmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockAdjustments,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockAdjustmentsTableFilterComposer(
            $db: $db,
            $table: $db.stockAdjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchasesTableOrderingComposer
    extends Composer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowsPartialPayments => $composableBuilder(
    column: $table.allowsPartialPayments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get additionalExpensesCents => $composableBuilder(
    column: $table.additionalExpensesCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get additionalExpensesNote => $composableBuilder(
    column: $table.additionalExpensesNote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PurchasesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PurchasesTable> {
  $$PurchasesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<int> get sequenceNumber => $composableBuilder(
    column: $table.sequenceNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get purchaseDate => $composableBuilder(
    column: $table.purchaseDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get allowsPartialPayments => $composableBuilder(
    column: $table.allowsPartialPayments,
    builder: (column) => column,
  );

  GeneratedColumn<int> get additionalExpensesCents => $composableBuilder(
    column: $table.additionalExpensesCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get additionalExpensesNote => $composableBuilder(
    column: $table.additionalExpensesNote,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> productsRefs<T extends Object>(
    Expression<T> Function($$ProductsTableAnnotationComposer a) f,
  ) {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> stockAdjustmentsRefs<T extends Object>(
    Expression<T> Function($$StockAdjustmentsTableAnnotationComposer a) f,
  ) {
    final $$StockAdjustmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockAdjustments,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockAdjustmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.stockAdjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.purchaseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PurchasesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PurchasesTable,
          PurchaseRow,
          $$PurchasesTableFilterComposer,
          $$PurchasesTableOrderingComposer,
          $$PurchasesTableAnnotationComposer,
          $$PurchasesTableCreateCompanionBuilder,
          $$PurchasesTableUpdateCompanionBuilder,
          (PurchaseRow, $$PurchasesTableReferences),
          PurchaseRow,
          PrefetchHooks Function({
            bool categoryId,
            bool productsRefs,
            bool stockAdjustmentsRefs,
            bool saleItemsRefs,
          })
        > {
  $$PurchasesTableTableManager(_$AppDatabase db, $PurchasesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PurchasesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PurchasesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PurchasesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> sequenceNumber = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> purchaseDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<bool> allowsPartialPayments = const Value.absent(),
                Value<int> additionalExpensesCents = const Value.absent(),
                Value<String?> additionalExpensesNote = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => PurchasesCompanion(
                id: id,
                uuid: uuid,
                sequenceNumber: sequenceNumber,
                categoryId: categoryId,
                name: name,
                purchaseDate: purchaseDate,
                status: status,
                allowsPartialPayments: allowsPartialPayments,
                additionalExpensesCents: additionalExpensesCents,
                additionalExpensesNote: additionalExpensesNote,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int sequenceNumber,
                required int categoryId,
                required String name,
                required String purchaseDate,
                Value<String> status = const Value.absent(),
                Value<bool> allowsPartialPayments = const Value.absent(),
                Value<int> additionalExpensesCents = const Value.absent(),
                Value<String?> additionalExpensesNote = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => PurchasesCompanion.insert(
                id: id,
                uuid: uuid,
                sequenceNumber: sequenceNumber,
                categoryId: categoryId,
                name: name,
                purchaseDate: purchaseDate,
                status: status,
                allowsPartialPayments: allowsPartialPayments,
                additionalExpensesCents: additionalExpensesCents,
                additionalExpensesNote: additionalExpensesNote,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PurchasesTable, PurchaseRow>(table),
                  $$PurchasesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoryId = false,
                productsRefs = false,
                stockAdjustmentsRefs = false,
                saleItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (productsRefs) db.products,
                    if (stockAdjustmentsRefs) db.stockAdjustments,
                    if (saleItemsRefs) db.saleItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$PurchasesTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$PurchasesTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (productsRefs)
                        await $_getPrefetchedDataByColumns<
                          PurchaseRow,
                          $PurchasesTable,
                          ProductRow,
                          $ProductsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PurchasesTableReferences
                              ._productsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchasesTableReferences(
                                db,
                                table,
                                p0,
                              ).productsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'purchase_id',
                          typedResults: items,
                        ),
                      if (stockAdjustmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          PurchaseRow,
                          $PurchasesTable,
                          StockAdjustmentRow,
                          $StockAdjustmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PurchasesTableReferences
                              ._stockAdjustmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchasesTableReferences(
                                db,
                                table,
                                p0,
                              ).stockAdjustmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'purchase_id',
                          typedResults: items,
                        ),
                      if (saleItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          PurchaseRow,
                          $PurchasesTable,
                          SaleItemRow,
                          $SaleItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$PurchasesTableReferences
                              ._saleItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PurchasesTableReferences(
                                db,
                                table,
                                p0,
                              ).saleItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'purchase_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PurchasesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PurchasesTable,
      PurchaseRow,
      $$PurchasesTableFilterComposer,
      $$PurchasesTableOrderingComposer,
      $$PurchasesTableAnnotationComposer,
      $$PurchasesTableCreateCompanionBuilder,
      $$PurchasesTableUpdateCompanionBuilder,
      (PurchaseRow, $$PurchasesTableReferences),
      PurchaseRow,
      PrefetchHooks Function({
        bool categoryId,
        bool productsRefs,
        bool stockAdjustmentsRefs,
        bool saleItemsRefs,
      })
    >;
typedef $$ProductsTableCreateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  required String uuid,
  required int purchaseId,
  required int categoryId,
  Value<String?> sku,
  required String name,
  Value<String> gender,
  Value<String?> size,
  Value<String?> color,
  Value<String?> brand,
  Value<int> initialQty,
  required int costPriceCents,
  required int salePriceCents,
  Value<bool> isPublicCatalog,
  Value<String?> imagePath,
  Value<String?> notes,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  required String createdAt,
  required String updatedAt,
});
typedef $$ProductsTableUpdateCompanionBuilder = ProductsCompanion Function({
  Value<int> id,
  Value<String> uuid,
  Value<int> purchaseId,
  Value<int> categoryId,
  Value<String?> sku,
  Value<String> name,
  Value<String> gender,
  Value<String?> size,
  Value<String?> color,
  Value<String?> brand,
  Value<int> initialQty,
  Value<int> costPriceCents,
  Value<int> salePriceCents,
  Value<bool> isPublicCatalog,
  Value<String?> imagePath,
  Value<String?> notes,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  Value<String> createdAt,
  Value<String> updatedAt,
});

final class $$ProductsTableReferences
    extends BaseReferences<_$AppDatabase, $ProductsTable, ProductRow> {
  $$ProductsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PurchasesTable _purchaseIdTable(_$AppDatabase db) =>
      db.purchases.createAlias('products__purchase_id__purchases__id');

  $$PurchasesTableProcessedTableManager get purchaseId {
    final $_column = $_itemColumn<int>('purchase_id')!;

    final manager = $$PurchasesTableTableManager(
      $_db,
      $_db.purchases,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_purchaseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('products__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager(
      $_db,
      $_db.categories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$StockAdjustmentsTable, List<StockAdjustmentRow>>
  _stockAdjustmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.stockAdjustments,
    aliasName: 'products__id__stock_adjustments__product_id',
  );

  $$StockAdjustmentsTableProcessedTableManager get stockAdjustmentsRefs {
    final manager = $$StockAdjustmentsTableTableManager(
      $_db,
      $_db.stockAdjustments,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _stockAdjustmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItemRow>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: 'products__id__sale_items__product_id',
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.productId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProductsTableFilterComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sku => $composableBuilder(
    column: $table.sku,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get initialQty => $composableBuilder(
    column: $table.initialQty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get costPriceCents => $composableBuilder(
    column: $table.costPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get salePriceCents => $composableBuilder(
    column: $table.salePriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPublicCatalog => $composableBuilder(
    column: $table.isPublicCatalog,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PurchasesTableFilterComposer get purchaseId {
    final $$PurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableFilterComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableFilterComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> stockAdjustmentsRefs(
    Expression<bool> Function($$StockAdjustmentsTableFilterComposer f) f,
  ) {
    final $$StockAdjustmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockAdjustments,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockAdjustmentsTableFilterComposer(
            $db: $db,
            $table: $db.stockAdjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sku => $composableBuilder(
    column: $table.sku,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get size => $composableBuilder(
    column: $table.size,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get brand => $composableBuilder(
    column: $table.brand,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get initialQty => $composableBuilder(
    column: $table.initialQty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get costPriceCents => $composableBuilder(
    column: $table.costPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get salePriceCents => $composableBuilder(
    column: $table.salePriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPublicCatalog => $composableBuilder(
    column: $table.isPublicCatalog,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get imagePath => $composableBuilder(
    column: $table.imagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PurchasesTableOrderingComposer get purchaseId {
    final $$PurchasesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableOrderingComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProductsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProductsTable> {
  $$ProductsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get sku =>
      $composableBuilder(column: $table.sku, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get size =>
      $composableBuilder(column: $table.size, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<String> get brand =>
      $composableBuilder(column: $table.brand, builder: (column) => column);

  GeneratedColumn<int> get initialQty => $composableBuilder(
    column: $table.initialQty,
    builder: (column) => column,
  );

  GeneratedColumn<int> get costPriceCents => $composableBuilder(
    column: $table.costPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get salePriceCents => $composableBuilder(
    column: $table.salePriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPublicCatalog => $composableBuilder(
    column: $table.isPublicCatalog,
    builder: (column) => column,
  );

  GeneratedColumn<String> get imagePath =>
      $composableBuilder(column: $table.imagePath, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PurchasesTableAnnotationComposer get purchaseId {
    final $$PurchasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.categories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.categories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> stockAdjustmentsRefs<T extends Object>(
    Expression<T> Function($$StockAdjustmentsTableAnnotationComposer a) f,
  ) {
    final $$StockAdjustmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.stockAdjustments,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$StockAdjustmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.stockAdjustments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.productId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ProductsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProductsTable,
          ProductRow,
          $$ProductsTableFilterComposer,
          $$ProductsTableOrderingComposer,
          $$ProductsTableAnnotationComposer,
          $$ProductsTableCreateCompanionBuilder,
          $$ProductsTableUpdateCompanionBuilder,
          (ProductRow, $$ProductsTableReferences),
          ProductRow,
          PrefetchHooks Function({
            bool purchaseId,
            bool categoryId,
            bool stockAdjustmentsRefs,
            bool saleItemsRefs,
          })
        > {
  $$ProductsTableTableManager(_$AppDatabase db, $ProductsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProductsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProductsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProductsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> purchaseId = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String?> sku = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String?> size = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<int> initialQty = const Value.absent(),
                Value<int> costPriceCents = const Value.absent(),
                Value<int> salePriceCents = const Value.absent(),
                Value<bool> isPublicCatalog = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => ProductsCompanion(
                id: id,
                uuid: uuid,
                purchaseId: purchaseId,
                categoryId: categoryId,
                sku: sku,
                name: name,
                gender: gender,
                size: size,
                color: color,
                brand: brand,
                initialQty: initialQty,
                costPriceCents: costPriceCents,
                salePriceCents: salePriceCents,
                isPublicCatalog: isPublicCatalog,
                imagePath: imagePath,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int purchaseId,
                required int categoryId,
                Value<String?> sku = const Value.absent(),
                required String name,
                Value<String> gender = const Value.absent(),
                Value<String?> size = const Value.absent(),
                Value<String?> color = const Value.absent(),
                Value<String?> brand = const Value.absent(),
                Value<int> initialQty = const Value.absent(),
                required int costPriceCents,
                required int salePriceCents,
                Value<bool> isPublicCatalog = const Value.absent(),
                Value<String?> imagePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => ProductsCompanion.insert(
                id: id,
                uuid: uuid,
                purchaseId: purchaseId,
                categoryId: categoryId,
                sku: sku,
                name: name,
                gender: gender,
                size: size,
                color: color,
                brand: brand,
                initialQty: initialQty,
                costPriceCents: costPriceCents,
                salePriceCents: salePriceCents,
                isPublicCatalog: isPublicCatalog,
                imagePath: imagePath,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProductsTable, ProductRow>(table),
                  $$ProductsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                purchaseId = false,
                categoryId = false,
                stockAdjustmentsRefs = false,
                saleItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stockAdjustmentsRefs) db.stockAdjustments,
                    if (saleItemsRefs) db.saleItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (purchaseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.purchaseId,
                            referencedTable: $$ProductsTableReferences
                                ._purchaseIdTable(db),
                            referencedColumn: $$ProductsTableReferences
                                ._purchaseIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (categoryId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.categoryId,
                            referencedTable: $$ProductsTableReferences
                                ._categoryIdTable(db),
                            referencedColumn: $$ProductsTableReferences
                                ._categoryIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (stockAdjustmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProductRow,
                          $ProductsTable,
                          StockAdjustmentRow,
                          $StockAdjustmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._stockAdjustmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).stockAdjustmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                      if (saleItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          ProductRow,
                          $ProductsTable,
                          SaleItemRow,
                          $SaleItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProductsTableReferences
                              ._saleItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProductsTableReferences(
                                db,
                                table,
                                p0,
                              ).saleItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'product_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProductsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProductsTable,
      ProductRow,
      $$ProductsTableFilterComposer,
      $$ProductsTableOrderingComposer,
      $$ProductsTableAnnotationComposer,
      $$ProductsTableCreateCompanionBuilder,
      $$ProductsTableUpdateCompanionBuilder,
      (ProductRow, $$ProductsTableReferences),
      ProductRow,
      PrefetchHooks Function({
        bool purchaseId,
        bool categoryId,
        bool stockAdjustmentsRefs,
        bool saleItemsRefs,
      })
    >;
typedef $$StockAdjustmentsTableCreateCompanionBuilder =
    StockAdjustmentsCompanion Function({
      Value<int> id,
      required String uuid,
      required int purchaseId,
      required int productId,
      required String adjustmentType,
      required int quantity,
      required int unitCostSnapshotCents,
      Value<String?> reason,
      required String adjustmentDate,
      Value<bool> isDeleted,
      Value<String?> deletedAt,
      required String createdAt,
      required String updatedAt,
    });
typedef $$StockAdjustmentsTableUpdateCompanionBuilder =
    StockAdjustmentsCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<int> purchaseId,
      Value<int> productId,
      Value<String> adjustmentType,
      Value<int> quantity,
      Value<int> unitCostSnapshotCents,
      Value<String?> reason,
      Value<String> adjustmentDate,
      Value<bool> isDeleted,
      Value<String?> deletedAt,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$StockAdjustmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $StockAdjustmentsTable,
          StockAdjustmentRow
        > {
  $$StockAdjustmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PurchasesTable _purchaseIdTable(_$AppDatabase db) =>
      db.purchases.createAlias('stock_adjustments__purchase_id__purchases__id');

  $$PurchasesTableProcessedTableManager get purchaseId {
    final $_column = $_itemColumn<int>('purchase_id')!;

    final manager = $$PurchasesTableTableManager(
      $_db,
      $_db.purchases,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_purchaseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('stock_adjustments__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$StockAdjustmentsTableFilterComposer
    extends Composer<_$AppDatabase, $StockAdjustmentsTable> {
  $$StockAdjustmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adjustmentType => $composableBuilder(
    column: $table.adjustmentType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitCostSnapshotCents => $composableBuilder(
    column: $table.unitCostSnapshotCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get adjustmentDate => $composableBuilder(
    column: $table.adjustmentDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PurchasesTableFilterComposer get purchaseId {
    final $$PurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableFilterComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockAdjustmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $StockAdjustmentsTable> {
  $$StockAdjustmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adjustmentType => $composableBuilder(
    column: $table.adjustmentType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitCostSnapshotCents => $composableBuilder(
    column: $table.unitCostSnapshotCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reason => $composableBuilder(
    column: $table.reason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get adjustmentDate => $composableBuilder(
    column: $table.adjustmentDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PurchasesTableOrderingComposer get purchaseId {
    final $$PurchasesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableOrderingComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockAdjustmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $StockAdjustmentsTable> {
  $$StockAdjustmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get adjustmentType => $composableBuilder(
    column: $table.adjustmentType,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get unitCostSnapshotCents => $composableBuilder(
    column: $table.unitCostSnapshotCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get reason =>
      $composableBuilder(column: $table.reason, builder: (column) => column);

  GeneratedColumn<String> get adjustmentDate => $composableBuilder(
    column: $table.adjustmentDate,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PurchasesTableAnnotationComposer get purchaseId {
    final $$PurchasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$StockAdjustmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StockAdjustmentsTable,
          StockAdjustmentRow,
          $$StockAdjustmentsTableFilterComposer,
          $$StockAdjustmentsTableOrderingComposer,
          $$StockAdjustmentsTableAnnotationComposer,
          $$StockAdjustmentsTableCreateCompanionBuilder,
          $$StockAdjustmentsTableUpdateCompanionBuilder,
          (StockAdjustmentRow, $$StockAdjustmentsTableReferences),
          StockAdjustmentRow,
          PrefetchHooks Function({bool purchaseId, bool productId})
        > {
  $$StockAdjustmentsTableTableManager(
    _$AppDatabase db,
    $StockAdjustmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StockAdjustmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StockAdjustmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StockAdjustmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> purchaseId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<String> adjustmentType = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> unitCostSnapshotCents = const Value.absent(),
                Value<String?> reason = const Value.absent(),
                Value<String> adjustmentDate = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => StockAdjustmentsCompanion(
                id: id,
                uuid: uuid,
                purchaseId: purchaseId,
                productId: productId,
                adjustmentType: adjustmentType,
                quantity: quantity,
                unitCostSnapshotCents: unitCostSnapshotCents,
                reason: reason,
                adjustmentDate: adjustmentDate,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int purchaseId,
                required int productId,
                required String adjustmentType,
                required int quantity,
                required int unitCostSnapshotCents,
                Value<String?> reason = const Value.absent(),
                required String adjustmentDate,
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => StockAdjustmentsCompanion.insert(
                id: id,
                uuid: uuid,
                purchaseId: purchaseId,
                productId: productId,
                adjustmentType: adjustmentType,
                quantity: quantity,
                unitCostSnapshotCents: unitCostSnapshotCents,
                reason: reason,
                adjustmentDate: adjustmentDate,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$StockAdjustmentsTable, StockAdjustmentRow>(
                    table,
                  ),
                  $$StockAdjustmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({purchaseId = false, productId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (purchaseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.purchaseId,
                        referencedTable: $$StockAdjustmentsTableReferences
                            ._purchaseIdTable(db),
                        referencedColumn: $$StockAdjustmentsTableReferences
                            ._purchaseIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (productId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.productId,
                        referencedTable: $$StockAdjustmentsTableReferences
                            ._productIdTable(db),
                        referencedColumn: $$StockAdjustmentsTableReferences
                            ._productIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$StockAdjustmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StockAdjustmentsTable,
      StockAdjustmentRow,
      $$StockAdjustmentsTableFilterComposer,
      $$StockAdjustmentsTableOrderingComposer,
      $$StockAdjustmentsTableAnnotationComposer,
      $$StockAdjustmentsTableCreateCompanionBuilder,
      $$StockAdjustmentsTableUpdateCompanionBuilder,
      (StockAdjustmentRow, $$StockAdjustmentsTableReferences),
      StockAdjustmentRow,
      PrefetchHooks Function({bool purchaseId, bool productId})
    >;
typedef $$CustomersTableCreateCompanionBuilder = CustomersCompanion Function({
  Value<int> id,
  required String uuid,
  required String name,
  Value<String> phoneCountryCode,
  Value<String?> phoneNumber,
  Value<String?> email,
  Value<String?> address,
  Value<String?> notes,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  required String createdAt,
  required String updatedAt,
});
typedef $$CustomersTableUpdateCompanionBuilder = CustomersCompanion Function({
  Value<int> id,
  Value<String> uuid,
  Value<String> name,
  Value<String> phoneCountryCode,
  Value<String?> phoneNumber,
  Value<String?> email,
  Value<String?> address,
  Value<String?> notes,
  Value<bool> isDeleted,
  Value<String?> deletedAt,
  Value<String> createdAt,
  Value<String> updatedAt,
});

final class $$CustomersTableReferences
    extends BaseReferences<_$AppDatabase, $CustomersTable, CustomerRow> {
  $$CustomersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SalesTable, List<SaleRow>> _salesRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.sales,
    aliasName: 'customers__id__sales__customer_id',
  );

  $$SalesTableProcessedTableManager get salesRefs {
    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.customerId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_salesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CustomersTableFilterComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneCountryCode => $composableBuilder(
    column: $table.phoneCountryCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> salesRefs(
    Expression<bool> Function($$SalesTableFilterComposer f) f,
  ) {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomersTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneCountryCode => $composableBuilder(
    column: $table.phoneCountryCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get address => $composableBuilder(
    column: $table.address,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomersTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomersTable> {
  $$CustomersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get phoneCountryCode => $composableBuilder(
    column: $table.phoneCountryCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get address =>
      $composableBuilder(column: $table.address, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> salesRefs<T extends Object>(
    Expression<T> Function($$SalesTableAnnotationComposer a) f,
  ) {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.customerId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CustomersTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomersTable,
          CustomerRow,
          $$CustomersTableFilterComposer,
          $$CustomersTableOrderingComposer,
          $$CustomersTableAnnotationComposer,
          $$CustomersTableCreateCompanionBuilder,
          $$CustomersTableUpdateCompanionBuilder,
          (CustomerRow, $$CustomersTableReferences),
          CustomerRow,
          PrefetchHooks Function({bool salesRefs})
        > {
  $$CustomersTableTableManager(_$AppDatabase db, $CustomersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> phoneCountryCode = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => CustomersCompanion(
                id: id,
                uuid: uuid,
                name: name,
                phoneCountryCode: phoneCountryCode,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required String name,
                Value<String> phoneCountryCode = const Value.absent(),
                Value<String?> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> address = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => CustomersCompanion.insert(
                id: id,
                uuid: uuid,
                name: name,
                phoneCountryCode: phoneCountryCode,
                phoneNumber: phoneNumber,
                email: email,
                address: address,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$CustomersTable, CustomerRow>(table),
                  $$CustomersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({salesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (salesRefs) db.sales],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (salesRefs)
                    await $_getPrefetchedDataByColumns<
                      CustomerRow,
                      $CustomersTable,
                      SaleRow,
                      $SalesTable
                    >(
                      currentTable: table,
                      referencedTable: $$CustomersTableReferences
                          ._salesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$CustomersTableReferences(db, table, p0).salesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'customer_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$CustomersTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomersTable,
      CustomerRow,
      $$CustomersTableFilterComposer,
      $$CustomersTableOrderingComposer,
      $$CustomersTableAnnotationComposer,
      $$CustomersTableCreateCompanionBuilder,
      $$CustomersTableUpdateCompanionBuilder,
      (CustomerRow, $$CustomersTableReferences),
      CustomerRow,
      PrefetchHooks Function({bool salesRefs})
    >;
typedef $$SalesTableCreateCompanionBuilder = SalesCompanion Function({
  Value<int> id,
  required String uuid,
  required String saleCode,
  required int customerId,
  Value<String> channel,
  required String saleDate,
  Value<String> status,
  Value<String> deliveryStatus,
  Value<String?> deliveredAt,
  Value<bool> isInstallment,
  Value<String?> nextPaymentDate,
  Value<String> paymentMethodSummary,
  Value<String> orderDiscountType,
  Value<double> orderDiscountValue,
  Value<int> productsSubtotalCents,
  Value<int> discountTotalCents,
  Value<int> productsNetTotalCents,
  Value<int> shippingFeeCents,
  Value<int> grandTotalCents,
  Value<int> paidAmountCents,
  Value<int> balanceDueCents,
  Value<String?> notes,
  Value<String?> confirmedAt,
  Value<String?> cancellationReason,
  Value<String?> cancelledAt,
  required String createdAt,
  required String updatedAt,
});
typedef $$SalesTableUpdateCompanionBuilder = SalesCompanion Function({
  Value<int> id,
  Value<String> uuid,
  Value<String> saleCode,
  Value<int> customerId,
  Value<String> channel,
  Value<String> saleDate,
  Value<String> status,
  Value<String> deliveryStatus,
  Value<String?> deliveredAt,
  Value<bool> isInstallment,
  Value<String?> nextPaymentDate,
  Value<String> paymentMethodSummary,
  Value<String> orderDiscountType,
  Value<double> orderDiscountValue,
  Value<int> productsSubtotalCents,
  Value<int> discountTotalCents,
  Value<int> productsNetTotalCents,
  Value<int> shippingFeeCents,
  Value<int> grandTotalCents,
  Value<int> paidAmountCents,
  Value<int> balanceDueCents,
  Value<String?> notes,
  Value<String?> confirmedAt,
  Value<String?> cancellationReason,
  Value<String?> cancelledAt,
  Value<String> createdAt,
  Value<String> updatedAt,
});

final class $$SalesTableReferences
    extends BaseReferences<_$AppDatabase, $SalesTable, SaleRow> {
  $$SalesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $CustomersTable _customerIdTable(_$AppDatabase db) =>
      db.customers.createAlias('sales__customer_id__customers__id');

  $$CustomersTableProcessedTableManager get customerId {
    final $_column = $_itemColumn<int>('customer_id')!;

    final manager = $$CustomersTableTableManager(
      $_db,
      $_db.customers,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_customerIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$SaleItemsTable, List<SaleItemRow>>
  _saleItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleItems,
    aliasName: 'sales__id__sale_items__sale_id',
  );

  $$SaleItemsTableProcessedTableManager get saleItemsRefs {
    final manager = $$SaleItemsTableTableManager(
      $_db,
      $_db.saleItems,
    ).filter((f) => f.saleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_saleItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SalePaymentsTable, List<SalePaymentRow>>
  _salePaymentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.salePayments,
    aliasName: 'sales__id__sale_payments__sale_id',
  );

  $$SalePaymentsTableProcessedTableManager get salePaymentsRefs {
    final manager = $$SalePaymentsTableTableManager(
      $_db,
      $_db.salePayments,
    ).filter((f) => f.saleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_salePaymentsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SaleInstallmentsTable, List<SaleInstallmentRow>>
  _saleInstallmentsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.saleInstallments,
    aliasName: 'sales__id__sale_installments__sale_id',
  );

  $$SaleInstallmentsTableProcessedTableManager get saleInstallmentsRefs {
    final manager = $$SaleInstallmentsTableTableManager(
      $_db,
      $_db.saleInstallments,
    ).filter((f) => f.saleId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _saleInstallmentsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SalesTableFilterComposer extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleCode => $composableBuilder(
    column: $table.saleCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get saleDate => $composableBuilder(
    column: $table.saleDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveryStatus => $composableBuilder(
    column: $table.deliveryStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deliveredAt => $composableBuilder(
    column: $table.deliveredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isInstallment => $composableBuilder(
    column: $table.isInstallment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextPaymentDate => $composableBuilder(
    column: $table.nextPaymentDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethodSummary => $composableBuilder(
    column: $table.paymentMethodSummary,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get orderDiscountType => $composableBuilder(
    column: $table.orderDiscountType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get orderDiscountValue => $composableBuilder(
    column: $table.orderDiscountValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productsSubtotalCents => $composableBuilder(
    column: $table.productsSubtotalCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get discountTotalCents => $composableBuilder(
    column: $table.discountTotalCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get productsNetTotalCents => $composableBuilder(
    column: $table.productsNetTotalCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get shippingFeeCents => $composableBuilder(
    column: $table.shippingFeeCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get grandTotalCents => $composableBuilder(
    column: $table.grandTotalCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidAmountCents => $composableBuilder(
    column: $table.paidAmountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get balanceDueCents => $composableBuilder(
    column: $table.balanceDueCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confirmedAt => $composableBuilder(
    column: $table.confirmedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cancellationReason => $composableBuilder(
    column: $table.cancellationReason,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$CustomersTableFilterComposer get customerId {
    final $$CustomersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableFilterComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> saleItemsRefs(
    Expression<bool> Function($$SaleItemsTableFilterComposer f) f,
  ) {
    final $$SaleItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableFilterComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> salePaymentsRefs(
    Expression<bool> Function($$SalePaymentsTableFilterComposer f) f,
  ) {
    final $$SalePaymentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salePayments,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalePaymentsTableFilterComposer(
            $db: $db,
            $table: $db.salePayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> saleInstallmentsRefs(
    Expression<bool> Function($$SaleInstallmentsTableFilterComposer f) f,
  ) {
    final $$SaleInstallmentsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleInstallments,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleInstallmentsTableFilterComposer(
            $db: $db,
            $table: $db.saleInstallments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalesTableOrderingComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleCode => $composableBuilder(
    column: $table.saleCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channel => $composableBuilder(
    column: $table.channel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get saleDate => $composableBuilder(
    column: $table.saleDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveryStatus => $composableBuilder(
    column: $table.deliveryStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deliveredAt => $composableBuilder(
    column: $table.deliveredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isInstallment => $composableBuilder(
    column: $table.isInstallment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextPaymentDate => $composableBuilder(
    column: $table.nextPaymentDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethodSummary => $composableBuilder(
    column: $table.paymentMethodSummary,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get orderDiscountType => $composableBuilder(
    column: $table.orderDiscountType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get orderDiscountValue => $composableBuilder(
    column: $table.orderDiscountValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productsSubtotalCents => $composableBuilder(
    column: $table.productsSubtotalCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get discountTotalCents => $composableBuilder(
    column: $table.discountTotalCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get productsNetTotalCents => $composableBuilder(
    column: $table.productsNetTotalCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get shippingFeeCents => $composableBuilder(
    column: $table.shippingFeeCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get grandTotalCents => $composableBuilder(
    column: $table.grandTotalCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidAmountCents => $composableBuilder(
    column: $table.paidAmountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get balanceDueCents => $composableBuilder(
    column: $table.balanceDueCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confirmedAt => $composableBuilder(
    column: $table.confirmedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cancellationReason => $composableBuilder(
    column: $table.cancellationReason,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$CustomersTableOrderingComposer get customerId {
    final $$CustomersTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableOrderingComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalesTable> {
  $$SalesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get saleCode =>
      $composableBuilder(column: $table.saleCode, builder: (column) => column);

  GeneratedColumn<String> get channel =>
      $composableBuilder(column: $table.channel, builder: (column) => column);

  GeneratedColumn<String> get saleDate =>
      $composableBuilder(column: $table.saleDate, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get deliveryStatus => $composableBuilder(
    column: $table.deliveryStatus,
    builder: (column) => column,
  );

  GeneratedColumn<String> get deliveredAt => $composableBuilder(
    column: $table.deliveredAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isInstallment => $composableBuilder(
    column: $table.isInstallment,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextPaymentDate => $composableBuilder(
    column: $table.nextPaymentDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethodSummary => $composableBuilder(
    column: $table.paymentMethodSummary,
    builder: (column) => column,
  );

  GeneratedColumn<String> get orderDiscountType => $composableBuilder(
    column: $table.orderDiscountType,
    builder: (column) => column,
  );

  GeneratedColumn<double> get orderDiscountValue => $composableBuilder(
    column: $table.orderDiscountValue,
    builder: (column) => column,
  );

  GeneratedColumn<int> get productsSubtotalCents => $composableBuilder(
    column: $table.productsSubtotalCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get discountTotalCents => $composableBuilder(
    column: $table.discountTotalCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get productsNetTotalCents => $composableBuilder(
    column: $table.productsNetTotalCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get shippingFeeCents => $composableBuilder(
    column: $table.shippingFeeCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get grandTotalCents => $composableBuilder(
    column: $table.grandTotalCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidAmountCents => $composableBuilder(
    column: $table.paidAmountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get balanceDueCents => $composableBuilder(
    column: $table.balanceDueCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<String> get confirmedAt => $composableBuilder(
    column: $table.confirmedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cancellationReason => $composableBuilder(
    column: $table.cancellationReason,
    builder: (column) => column,
  );

  GeneratedColumn<String> get cancelledAt => $composableBuilder(
    column: $table.cancelledAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$CustomersTableAnnotationComposer get customerId {
    final $$CustomersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.customerId,
      referencedTable: $db.customers,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CustomersTableAnnotationComposer(
            $db: $db,
            $table: $db.customers,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> saleItemsRefs<T extends Object>(
    Expression<T> Function($$SaleItemsTableAnnotationComposer a) f,
  ) {
    final $$SaleItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleItems,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> salePaymentsRefs<T extends Object>(
    Expression<T> Function($$SalePaymentsTableAnnotationComposer a) f,
  ) {
    final $$SalePaymentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.salePayments,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalePaymentsTableAnnotationComposer(
            $db: $db,
            $table: $db.salePayments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> saleInstallmentsRefs<T extends Object>(
    Expression<T> Function($$SaleInstallmentsTableAnnotationComposer a) f,
  ) {
    final $$SaleInstallmentsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.saleInstallments,
      getReferencedColumn: (t) => t.saleId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SaleInstallmentsTableAnnotationComposer(
            $db: $db,
            $table: $db.saleInstallments,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SalesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalesTable,
          SaleRow,
          $$SalesTableFilterComposer,
          $$SalesTableOrderingComposer,
          $$SalesTableAnnotationComposer,
          $$SalesTableCreateCompanionBuilder,
          $$SalesTableUpdateCompanionBuilder,
          (SaleRow, $$SalesTableReferences),
          SaleRow,
          PrefetchHooks Function({
            bool customerId,
            bool saleItemsRefs,
            bool salePaymentsRefs,
            bool saleInstallmentsRefs,
          })
        > {
  $$SalesTableTableManager(_$AppDatabase db, $SalesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<String> saleCode = const Value.absent(),
                Value<int> customerId = const Value.absent(),
                Value<String> channel = const Value.absent(),
                Value<String> saleDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String> deliveryStatus = const Value.absent(),
                Value<String?> deliveredAt = const Value.absent(),
                Value<bool> isInstallment = const Value.absent(),
                Value<String?> nextPaymentDate = const Value.absent(),
                Value<String> paymentMethodSummary = const Value.absent(),
                Value<String> orderDiscountType = const Value.absent(),
                Value<double> orderDiscountValue = const Value.absent(),
                Value<int> productsSubtotalCents = const Value.absent(),
                Value<int> discountTotalCents = const Value.absent(),
                Value<int> productsNetTotalCents = const Value.absent(),
                Value<int> shippingFeeCents = const Value.absent(),
                Value<int> grandTotalCents = const Value.absent(),
                Value<int> paidAmountCents = const Value.absent(),
                Value<int> balanceDueCents = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> confirmedAt = const Value.absent(),
                Value<String?> cancellationReason = const Value.absent(),
                Value<String?> cancelledAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => SalesCompanion(
                id: id,
                uuid: uuid,
                saleCode: saleCode,
                customerId: customerId,
                channel: channel,
                saleDate: saleDate,
                status: status,
                deliveryStatus: deliveryStatus,
                deliveredAt: deliveredAt,
                isInstallment: isInstallment,
                nextPaymentDate: nextPaymentDate,
                paymentMethodSummary: paymentMethodSummary,
                orderDiscountType: orderDiscountType,
                orderDiscountValue: orderDiscountValue,
                productsSubtotalCents: productsSubtotalCents,
                discountTotalCents: discountTotalCents,
                productsNetTotalCents: productsNetTotalCents,
                shippingFeeCents: shippingFeeCents,
                grandTotalCents: grandTotalCents,
                paidAmountCents: paidAmountCents,
                balanceDueCents: balanceDueCents,
                notes: notes,
                confirmedAt: confirmedAt,
                cancellationReason: cancellationReason,
                cancelledAt: cancelledAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required String saleCode,
                required int customerId,
                Value<String> channel = const Value.absent(),
                required String saleDate,
                Value<String> status = const Value.absent(),
                Value<String> deliveryStatus = const Value.absent(),
                Value<String?> deliveredAt = const Value.absent(),
                Value<bool> isInstallment = const Value.absent(),
                Value<String?> nextPaymentDate = const Value.absent(),
                Value<String> paymentMethodSummary = const Value.absent(),
                Value<String> orderDiscountType = const Value.absent(),
                Value<double> orderDiscountValue = const Value.absent(),
                Value<int> productsSubtotalCents = const Value.absent(),
                Value<int> discountTotalCents = const Value.absent(),
                Value<int> productsNetTotalCents = const Value.absent(),
                Value<int> shippingFeeCents = const Value.absent(),
                Value<int> grandTotalCents = const Value.absent(),
                Value<int> paidAmountCents = const Value.absent(),
                Value<int> balanceDueCents = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<String?> confirmedAt = const Value.absent(),
                Value<String?> cancellationReason = const Value.absent(),
                Value<String?> cancelledAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => SalesCompanion.insert(
                id: id,
                uuid: uuid,
                saleCode: saleCode,
                customerId: customerId,
                channel: channel,
                saleDate: saleDate,
                status: status,
                deliveryStatus: deliveryStatus,
                deliveredAt: deliveredAt,
                isInstallment: isInstallment,
                nextPaymentDate: nextPaymentDate,
                paymentMethodSummary: paymentMethodSummary,
                orderDiscountType: orderDiscountType,
                orderDiscountValue: orderDiscountValue,
                productsSubtotalCents: productsSubtotalCents,
                discountTotalCents: discountTotalCents,
                productsNetTotalCents: productsNetTotalCents,
                shippingFeeCents: shippingFeeCents,
                grandTotalCents: grandTotalCents,
                paidAmountCents: paidAmountCents,
                balanceDueCents: balanceDueCents,
                notes: notes,
                confirmedAt: confirmedAt,
                cancellationReason: cancellationReason,
                cancelledAt: cancelledAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalesTable, SaleRow>(table),
                  $$SalesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                customerId = false,
                saleItemsRefs = false,
                salePaymentsRefs = false,
                saleInstallmentsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (saleItemsRefs) db.saleItems,
                    if (salePaymentsRefs) db.salePayments,
                    if (saleInstallmentsRefs) db.saleInstallments,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (customerId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.customerId,
                            referencedTable: $$SalesTableReferences
                                ._customerIdTable(db),
                            referencedColumn: $$SalesTableReferences
                                ._customerIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (saleItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          SaleRow,
                          $SalesTable,
                          SaleItemRow,
                          $SaleItemsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalesTableReferences
                              ._saleItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalesTableReferences(
                                db,
                                table,
                                p0,
                              ).saleItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sale_id',
                          typedResults: items,
                        ),
                      if (salePaymentsRefs)
                        await $_getPrefetchedDataByColumns<
                          SaleRow,
                          $SalesTable,
                          SalePaymentRow,
                          $SalePaymentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalesTableReferences
                              ._salePaymentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalesTableReferences(
                                db,
                                table,
                                p0,
                              ).salePaymentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sale_id',
                          typedResults: items,
                        ),
                      if (saleInstallmentsRefs)
                        await $_getPrefetchedDataByColumns<
                          SaleRow,
                          $SalesTable,
                          SaleInstallmentRow,
                          $SaleInstallmentsTable
                        >(
                          currentTable: table,
                          referencedTable: $$SalesTableReferences
                              ._saleInstallmentsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$SalesTableReferences(
                                db,
                                table,
                                p0,
                              ).saleInstallmentsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'sale_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$SalesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalesTable,
      SaleRow,
      $$SalesTableFilterComposer,
      $$SalesTableOrderingComposer,
      $$SalesTableAnnotationComposer,
      $$SalesTableCreateCompanionBuilder,
      $$SalesTableUpdateCompanionBuilder,
      (SaleRow, $$SalesTableReferences),
      SaleRow,
      PrefetchHooks Function({
        bool customerId,
        bool saleItemsRefs,
        bool salePaymentsRefs,
        bool saleInstallmentsRefs,
      })
    >;
typedef $$SaleItemsTableCreateCompanionBuilder = SaleItemsCompanion Function({
  Value<int> id,
  required String uuid,
  required int saleId,
  required int purchaseId,
  required int productId,
  required int quantity,
  required int unitCostSnapshotCents,
  required int originalUnitPriceCents,
  required int finalUnitPriceCents,
  Value<int> itemDiscountCents,
  Value<int> proratedOrderDiscountCents,
  required int netLineTotalCents,
  required int lineProfitCents,
});
typedef $$SaleItemsTableUpdateCompanionBuilder = SaleItemsCompanion Function({
  Value<int> id,
  Value<String> uuid,
  Value<int> saleId,
  Value<int> purchaseId,
  Value<int> productId,
  Value<int> quantity,
  Value<int> unitCostSnapshotCents,
  Value<int> originalUnitPriceCents,
  Value<int> finalUnitPriceCents,
  Value<int> itemDiscountCents,
  Value<int> proratedOrderDiscountCents,
  Value<int> netLineTotalCents,
  Value<int> lineProfitCents,
});

final class $$SaleItemsTableReferences
    extends BaseReferences<_$AppDatabase, $SaleItemsTable, SaleItemRow> {
  $$SaleItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SalesTable _saleIdTable(_$AppDatabase db) =>
      db.sales.createAlias('sale_items__sale_id__sales__id');

  $$SalesTableProcessedTableManager get saleId {
    final $_column = $_itemColumn<int>('sale_id')!;

    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_saleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PurchasesTable _purchaseIdTable(_$AppDatabase db) =>
      db.purchases.createAlias('sale_items__purchase_id__purchases__id');

  $$PurchasesTableProcessedTableManager get purchaseId {
    final $_column = $_itemColumn<int>('purchase_id')!;

    final manager = $$PurchasesTableTableManager(
      $_db,
      $_db.purchases,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_purchaseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ProductsTable _productIdTable(_$AppDatabase db) =>
      db.products.createAlias('sale_items__product_id__products__id');

  $$ProductsTableProcessedTableManager get productId {
    final $_column = $_itemColumn<int>('product_id')!;

    final manager = $$ProductsTableTableManager(
      $_db,
      $_db.products,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_productIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SaleItemsTableFilterComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unitCostSnapshotCents => $composableBuilder(
    column: $table.unitCostSnapshotCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get originalUnitPriceCents => $composableBuilder(
    column: $table.originalUnitPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get finalUnitPriceCents => $composableBuilder(
    column: $table.finalUnitPriceCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get itemDiscountCents => $composableBuilder(
    column: $table.itemDiscountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proratedOrderDiscountCents => $composableBuilder(
    column: $table.proratedOrderDiscountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get netLineTotalCents => $composableBuilder(
    column: $table.netLineTotalCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lineProfitCents => $composableBuilder(
    column: $table.lineProfitCents,
    builder: (column) => ColumnFilters(column),
  );

  $$SalesTableFilterComposer get saleId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchasesTableFilterComposer get purchaseId {
    final $$PurchasesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableFilterComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableFilterComposer get productId {
    final $$ProductsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableFilterComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unitCostSnapshotCents => $composableBuilder(
    column: $table.unitCostSnapshotCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get originalUnitPriceCents => $composableBuilder(
    column: $table.originalUnitPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get finalUnitPriceCents => $composableBuilder(
    column: $table.finalUnitPriceCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get itemDiscountCents => $composableBuilder(
    column: $table.itemDiscountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proratedOrderDiscountCents => $composableBuilder(
    column: $table.proratedOrderDiscountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get netLineTotalCents => $composableBuilder(
    column: $table.netLineTotalCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lineProfitCents => $composableBuilder(
    column: $table.lineProfitCents,
    builder: (column) => ColumnOrderings(column),
  );

  $$SalesTableOrderingComposer get saleId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchasesTableOrderingComposer get purchaseId {
    final $$PurchasesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableOrderingComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableOrderingComposer get productId {
    final $$ProductsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableOrderingComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleItemsTable> {
  $$SaleItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<int> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<int> get unitCostSnapshotCents => $composableBuilder(
    column: $table.unitCostSnapshotCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get originalUnitPriceCents => $composableBuilder(
    column: $table.originalUnitPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get finalUnitPriceCents => $composableBuilder(
    column: $table.finalUnitPriceCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get itemDiscountCents => $composableBuilder(
    column: $table.itemDiscountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get proratedOrderDiscountCents => $composableBuilder(
    column: $table.proratedOrderDiscountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get netLineTotalCents => $composableBuilder(
    column: $table.netLineTotalCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lineProfitCents => $composableBuilder(
    column: $table.lineProfitCents,
    builder: (column) => column,
  );

  $$SalesTableAnnotationComposer get saleId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PurchasesTableAnnotationComposer get purchaseId {
    final $$PurchasesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.purchaseId,
      referencedTable: $db.purchases,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PurchasesTableAnnotationComposer(
            $db: $db,
            $table: $db.purchases,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ProductsTableAnnotationComposer get productId {
    final $$ProductsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.productId,
      referencedTable: $db.products,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProductsTableAnnotationComposer(
            $db: $db,
            $table: $db.products,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleItemsTable,
          SaleItemRow,
          $$SaleItemsTableFilterComposer,
          $$SaleItemsTableOrderingComposer,
          $$SaleItemsTableAnnotationComposer,
          $$SaleItemsTableCreateCompanionBuilder,
          $$SaleItemsTableUpdateCompanionBuilder,
          (SaleItemRow, $$SaleItemsTableReferences),
          SaleItemRow,
          PrefetchHooks Function({bool saleId, bool purchaseId, bool productId})
        > {
  $$SaleItemsTableTableManager(_$AppDatabase db, $SaleItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> saleId = const Value.absent(),
                Value<int> purchaseId = const Value.absent(),
                Value<int> productId = const Value.absent(),
                Value<int> quantity = const Value.absent(),
                Value<int> unitCostSnapshotCents = const Value.absent(),
                Value<int> originalUnitPriceCents = const Value.absent(),
                Value<int> finalUnitPriceCents = const Value.absent(),
                Value<int> itemDiscountCents = const Value.absent(),
                Value<int> proratedOrderDiscountCents = const Value.absent(),
                Value<int> netLineTotalCents = const Value.absent(),
                Value<int> lineProfitCents = const Value.absent(),
              }) => SaleItemsCompanion(
                id: id,
                uuid: uuid,
                saleId: saleId,
                purchaseId: purchaseId,
                productId: productId,
                quantity: quantity,
                unitCostSnapshotCents: unitCostSnapshotCents,
                originalUnitPriceCents: originalUnitPriceCents,
                finalUnitPriceCents: finalUnitPriceCents,
                itemDiscountCents: itemDiscountCents,
                proratedOrderDiscountCents: proratedOrderDiscountCents,
                netLineTotalCents: netLineTotalCents,
                lineProfitCents: lineProfitCents,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int saleId,
                required int purchaseId,
                required int productId,
                required int quantity,
                required int unitCostSnapshotCents,
                required int originalUnitPriceCents,
                required int finalUnitPriceCents,
                Value<int> itemDiscountCents = const Value.absent(),
                Value<int> proratedOrderDiscountCents = const Value.absent(),
                required int netLineTotalCents,
                required int lineProfitCents,
              }) => SaleItemsCompanion.insert(
                id: id,
                uuid: uuid,
                saleId: saleId,
                purchaseId: purchaseId,
                productId: productId,
                quantity: quantity,
                unitCostSnapshotCents: unitCostSnapshotCents,
                originalUnitPriceCents: originalUnitPriceCents,
                finalUnitPriceCents: finalUnitPriceCents,
                itemDiscountCents: itemDiscountCents,
                proratedOrderDiscountCents: proratedOrderDiscountCents,
                netLineTotalCents: netLineTotalCents,
                lineProfitCents: lineProfitCents,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SaleItemsTable, SaleItemRow>(table),
                  $$SaleItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({saleId = false, purchaseId = false, productId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (saleId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.saleId,
                            referencedTable: $$SaleItemsTableReferences
                                ._saleIdTable(db),
                            referencedColumn: $$SaleItemsTableReferences
                                ._saleIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (purchaseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.purchaseId,
                            referencedTable: $$SaleItemsTableReferences
                                ._purchaseIdTable(db),
                            referencedColumn: $$SaleItemsTableReferences
                                ._purchaseIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (productId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.productId,
                            referencedTable: $$SaleItemsTableReferences
                                ._productIdTable(db),
                            referencedColumn: $$SaleItemsTableReferences
                                ._productIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $$SaleItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleItemsTable,
      SaleItemRow,
      $$SaleItemsTableFilterComposer,
      $$SaleItemsTableOrderingComposer,
      $$SaleItemsTableAnnotationComposer,
      $$SaleItemsTableCreateCompanionBuilder,
      $$SaleItemsTableUpdateCompanionBuilder,
      (SaleItemRow, $$SaleItemsTableReferences),
      SaleItemRow,
      PrefetchHooks Function({bool saleId, bool purchaseId, bool productId})
    >;
typedef $$SalePaymentsTableCreateCompanionBuilder =
    SalePaymentsCompanion Function({
      Value<int> id,
      required String uuid,
      required int saleId,
      Value<int?> bankAccountId,
      required String paymentDate,
      required int amountCents,
      required String paymentMethod,
      Value<String?> receiptImagePath,
      Value<String?> notes,
      Value<bool> isDeleted,
      Value<String?> deletedAt,
      required String createdAt,
      required String updatedAt,
    });
typedef $$SalePaymentsTableUpdateCompanionBuilder =
    SalePaymentsCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<int> saleId,
      Value<int?> bankAccountId,
      Value<String> paymentDate,
      Value<int> amountCents,
      Value<String> paymentMethod,
      Value<String?> receiptImagePath,
      Value<String?> notes,
      Value<bool> isDeleted,
      Value<String?> deletedAt,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$SalePaymentsTableReferences
    extends BaseReferences<_$AppDatabase, $SalePaymentsTable, SalePaymentRow> {
  $$SalePaymentsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $SalesTable _saleIdTable(_$AppDatabase db) =>
      db.sales.createAlias('sale_payments__sale_id__sales__id');

  $$SalesTableProcessedTableManager get saleId {
    final $_column = $_itemColumn<int>('sale_id')!;

    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_saleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $BankAccountsTable _bankAccountIdTable(_$AppDatabase db) => db
      .bankAccounts
      .createAlias('sale_payments__bank_account_id__bank_accounts__id');

  $$BankAccountsTableProcessedTableManager? get bankAccountId {
    final $_column = $_itemColumn<int>('bank_account_id');
    if ($_column == null) return null;
    final manager = $$BankAccountsTableTableManager(
      $_db,
      $_db.bankAccounts,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_bankAccountIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SalePaymentsTableFilterComposer
    extends Composer<_$AppDatabase, $SalePaymentsTable> {
  $$SalePaymentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentDate => $composableBuilder(
    column: $table.paymentDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get receiptImagePath => $composableBuilder(
    column: $table.receiptImagePath,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SalesTableFilterComposer get saleId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BankAccountsTableFilterComposer get bankAccountId {
    final $$BankAccountsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bankAccountId,
      referencedTable: $db.bankAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BankAccountsTableFilterComposer(
            $db: $db,
            $table: $db.bankAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalePaymentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SalePaymentsTable> {
  $$SalePaymentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentDate => $composableBuilder(
    column: $table.paymentDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get receiptImagePath => $composableBuilder(
    column: $table.receiptImagePath,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SalesTableOrderingComposer get saleId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BankAccountsTableOrderingComposer get bankAccountId {
    final $$BankAccountsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bankAccountId,
      referencedTable: $db.bankAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BankAccountsTableOrderingComposer(
            $db: $db,
            $table: $db.bankAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalePaymentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SalePaymentsTable> {
  $$SalePaymentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<String> get paymentDate => $composableBuilder(
    column: $table.paymentDate,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<String> get paymentMethod => $composableBuilder(
    column: $table.paymentMethod,
    builder: (column) => column,
  );

  GeneratedColumn<String> get receiptImagePath => $composableBuilder(
    column: $table.receiptImagePath,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<String> get deletedAt =>
      $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SalesTableAnnotationComposer get saleId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$BankAccountsTableAnnotationComposer get bankAccountId {
    final $$BankAccountsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.bankAccountId,
      referencedTable: $db.bankAccounts,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$BankAccountsTableAnnotationComposer(
            $db: $db,
            $table: $db.bankAccounts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SalePaymentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SalePaymentsTable,
          SalePaymentRow,
          $$SalePaymentsTableFilterComposer,
          $$SalePaymentsTableOrderingComposer,
          $$SalePaymentsTableAnnotationComposer,
          $$SalePaymentsTableCreateCompanionBuilder,
          $$SalePaymentsTableUpdateCompanionBuilder,
          (SalePaymentRow, $$SalePaymentsTableReferences),
          SalePaymentRow,
          PrefetchHooks Function({bool saleId, bool bankAccountId})
        > {
  $$SalePaymentsTableTableManager(_$AppDatabase db, $SalePaymentsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SalePaymentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SalePaymentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SalePaymentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> saleId = const Value.absent(),
                Value<int?> bankAccountId = const Value.absent(),
                Value<String> paymentDate = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<String> paymentMethod = const Value.absent(),
                Value<String?> receiptImagePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => SalePaymentsCompanion(
                id: id,
                uuid: uuid,
                saleId: saleId,
                bankAccountId: bankAccountId,
                paymentDate: paymentDate,
                amountCents: amountCents,
                paymentMethod: paymentMethod,
                receiptImagePath: receiptImagePath,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int saleId,
                Value<int?> bankAccountId = const Value.absent(),
                required String paymentDate,
                required int amountCents,
                required String paymentMethod,
                Value<String?> receiptImagePath = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<String?> deletedAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => SalePaymentsCompanion.insert(
                id: id,
                uuid: uuid,
                saleId: saleId,
                bankAccountId: bankAccountId,
                paymentDate: paymentDate,
                amountCents: amountCents,
                paymentMethod: paymentMethod,
                receiptImagePath: receiptImagePath,
                notes: notes,
                isDeleted: isDeleted,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SalePaymentsTable, SalePaymentRow>(table),
                  $$SalePaymentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({saleId = false, bankAccountId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (saleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.saleId,
                        referencedTable: $$SalePaymentsTableReferences
                            ._saleIdTable(db),
                        referencedColumn: $$SalePaymentsTableReferences
                            ._saleIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (bankAccountId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.bankAccountId,
                        referencedTable: $$SalePaymentsTableReferences
                            ._bankAccountIdTable(db),
                        referencedColumn: $$SalePaymentsTableReferences
                            ._bankAccountIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SalePaymentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SalePaymentsTable,
      SalePaymentRow,
      $$SalePaymentsTableFilterComposer,
      $$SalePaymentsTableOrderingComposer,
      $$SalePaymentsTableAnnotationComposer,
      $$SalePaymentsTableCreateCompanionBuilder,
      $$SalePaymentsTableUpdateCompanionBuilder,
      (SalePaymentRow, $$SalePaymentsTableReferences),
      SalePaymentRow,
      PrefetchHooks Function({bool saleId, bool bankAccountId})
    >;
typedef $$SaleInstallmentsTableCreateCompanionBuilder =
    SaleInstallmentsCompanion Function({
      Value<int> id,
      required String uuid,
      required int saleId,
      required int installmentNumber,
      required String dueDate,
      required int amountCents,
      Value<int> paidCents,
      Value<String> status,
      Value<String?> paidAt,
      required String createdAt,
      required String updatedAt,
    });
typedef $$SaleInstallmentsTableUpdateCompanionBuilder =
    SaleInstallmentsCompanion Function({
      Value<int> id,
      Value<String> uuid,
      Value<int> saleId,
      Value<int> installmentNumber,
      Value<String> dueDate,
      Value<int> amountCents,
      Value<int> paidCents,
      Value<String> status,
      Value<String?> paidAt,
      Value<String> createdAt,
      Value<String> updatedAt,
    });

final class $$SaleInstallmentsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SaleInstallmentsTable,
          SaleInstallmentRow
        > {
  $$SaleInstallmentsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SalesTable _saleIdTable(_$AppDatabase db) =>
      db.sales.createAlias('sale_installments__sale_id__sales__id');

  $$SalesTableProcessedTableManager get saleId {
    final $_column = $_itemColumn<int>('sale_id')!;

    final manager = $$SalesTableTableManager(
      $_db,
      $_db.sales,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_saleIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SaleInstallmentsTableFilterComposer
    extends Composer<_$AppDatabase, $SaleInstallmentsTable> {
  $$SaleInstallmentsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get installmentNumber => $composableBuilder(
    column: $table.installmentNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get paidCents => $composableBuilder(
    column: $table.paidCents,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SalesTableFilterComposer get saleId {
    final $$SalesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableFilterComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleInstallmentsTableOrderingComposer
    extends Composer<_$AppDatabase, $SaleInstallmentsTable> {
  $$SaleInstallmentsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get uuid => $composableBuilder(
    column: $table.uuid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get installmentNumber => $composableBuilder(
    column: $table.installmentNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dueDate => $composableBuilder(
    column: $table.dueDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get paidCents => $composableBuilder(
    column: $table.paidCents,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paidAt => $composableBuilder(
    column: $table.paidAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SalesTableOrderingComposer get saleId {
    final $$SalesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableOrderingComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleInstallmentsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SaleInstallmentsTable> {
  $$SaleInstallmentsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get uuid =>
      $composableBuilder(column: $table.uuid, builder: (column) => column);

  GeneratedColumn<int> get installmentNumber => $composableBuilder(
    column: $table.installmentNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dueDate =>
      $composableBuilder(column: $table.dueDate, builder: (column) => column);

  GeneratedColumn<int> get amountCents => $composableBuilder(
    column: $table.amountCents,
    builder: (column) => column,
  );

  GeneratedColumn<int> get paidCents =>
      $composableBuilder(column: $table.paidCents, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get paidAt =>
      $composableBuilder(column: $table.paidAt, builder: (column) => column);

  GeneratedColumn<String> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SalesTableAnnotationComposer get saleId {
    final $$SalesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.saleId,
      referencedTable: $db.sales,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SalesTableAnnotationComposer(
            $db: $db,
            $table: $db.sales,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SaleInstallmentsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SaleInstallmentsTable,
          SaleInstallmentRow,
          $$SaleInstallmentsTableFilterComposer,
          $$SaleInstallmentsTableOrderingComposer,
          $$SaleInstallmentsTableAnnotationComposer,
          $$SaleInstallmentsTableCreateCompanionBuilder,
          $$SaleInstallmentsTableUpdateCompanionBuilder,
          (SaleInstallmentRow, $$SaleInstallmentsTableReferences),
          SaleInstallmentRow,
          PrefetchHooks Function({bool saleId})
        > {
  $$SaleInstallmentsTableTableManager(
    _$AppDatabase db,
    $SaleInstallmentsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SaleInstallmentsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SaleInstallmentsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SaleInstallmentsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> uuid = const Value.absent(),
                Value<int> saleId = const Value.absent(),
                Value<int> installmentNumber = const Value.absent(),
                Value<String> dueDate = const Value.absent(),
                Value<int> amountCents = const Value.absent(),
                Value<int> paidCents = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> paidAt = const Value.absent(),
                Value<String> createdAt = const Value.absent(),
                Value<String> updatedAt = const Value.absent(),
              }) => SaleInstallmentsCompanion(
                id: id,
                uuid: uuid,
                saleId: saleId,
                installmentNumber: installmentNumber,
                dueDate: dueDate,
                amountCents: amountCents,
                paidCents: paidCents,
                status: status,
                paidAt: paidAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String uuid,
                required int saleId,
                required int installmentNumber,
                required String dueDate,
                required int amountCents,
                Value<int> paidCents = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> paidAt = const Value.absent(),
                required String createdAt,
                required String updatedAt,
              }) => SaleInstallmentsCompanion.insert(
                id: id,
                uuid: uuid,
                saleId: saleId,
                installmentNumber: installmentNumber,
                dueDate: dueDate,
                amountCents: amountCents,
                paidCents: paidCents,
                status: status,
                paidAt: paidAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SaleInstallmentsTable, SaleInstallmentRow>(
                    table,
                  ),
                  $$SaleInstallmentsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({saleId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (saleId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.saleId,
                        referencedTable: $$SaleInstallmentsTableReferences
                            ._saleIdTable(db),
                        referencedColumn: $$SaleInstallmentsTableReferences
                            ._saleIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$SaleInstallmentsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SaleInstallmentsTable,
      SaleInstallmentRow,
      $$SaleInstallmentsTableFilterComposer,
      $$SaleInstallmentsTableOrderingComposer,
      $$SaleInstallmentsTableAnnotationComposer,
      $$SaleInstallmentsTableCreateCompanionBuilder,
      $$SaleInstallmentsTableUpdateCompanionBuilder,
      (SaleInstallmentRow, $$SaleInstallmentsTableReferences),
      SaleInstallmentRow,
      PrefetchHooks Function({bool saleId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$BusinessConfigsTableTableManager get businessConfigs =>
      $$BusinessConfigsTableTableManager(_db, _db.businessConfigs);
  $$BankAccountsTableTableManager get bankAccounts =>
      $$BankAccountsTableTableManager(_db, _db.bankAccounts);
  $$MessageTemplatesTableTableManager get messageTemplates =>
      $$MessageTemplatesTableTableManager(_db, _db.messageTemplates);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$PurchasesTableTableManager get purchases =>
      $$PurchasesTableTableManager(_db, _db.purchases);
  $$ProductsTableTableManager get products =>
      $$ProductsTableTableManager(_db, _db.products);
  $$StockAdjustmentsTableTableManager get stockAdjustments =>
      $$StockAdjustmentsTableTableManager(_db, _db.stockAdjustments);
  $$CustomersTableTableManager get customers =>
      $$CustomersTableTableManager(_db, _db.customers);
  $$SalesTableTableManager get sales =>
      $$SalesTableTableManager(_db, _db.sales);
  $$SaleItemsTableTableManager get saleItems =>
      $$SaleItemsTableTableManager(_db, _db.saleItems);
  $$SalePaymentsTableTableManager get salePayments =>
      $$SalePaymentsTableTableManager(_db, _db.salePayments);
  $$SaleInstallmentsTableTableManager get saleInstallments =>
      $$SaleInstallmentsTableTableManager(_db, _db.saleInstallments);
}
