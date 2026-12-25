// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $ProfilesTable extends Profiles with TableInfo<$ProfilesTable, Profile> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _avatarKeyMeta = const VerificationMeta(
    'avatarKey',
  );
  @override
  late final GeneratedColumn<String> avatarKey = GeneratedColumn<String>(
    'avatar_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
  static const VerificationMeta _leagueOptInMeta = const VerificationMeta(
    'leagueOptIn',
  );
  @override
  late final GeneratedColumn<bool> leagueOptIn = GeneratedColumn<bool>(
    'league_opt_in',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("league_opt_in" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastActiveAtMeta = const VerificationMeta(
    'lastActiveAt',
  );
  @override
  late final GeneratedColumn<int> lastActiveAt = GeneratedColumn<int>(
    'last_active_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    avatarKey,
    securityEnabled,
    biometricEnabled,
    leagueOptIn,
    isActive,
    isDeleted,
    createdAt,
    lastActiveAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<Profile> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('avatar_key')) {
      context.handle(
        _avatarKeyMeta,
        avatarKey.isAcceptableOrUnknown(data['avatar_key']!, _avatarKeyMeta),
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
    if (data.containsKey('league_opt_in')) {
      context.handle(
        _leagueOptInMeta,
        leagueOptIn.isAcceptableOrUnknown(
          data['league_opt_in']!,
          _leagueOptInMeta,
        ),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('is_deleted')) {
      context.handle(
        _isDeletedMeta,
        isDeleted.isAcceptableOrUnknown(data['is_deleted']!, _isDeletedMeta),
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
    if (data.containsKey('last_active_at')) {
      context.handle(
        _lastActiveAtMeta,
        lastActiveAt.isAcceptableOrUnknown(
          data['last_active_at']!,
          _lastActiveAtMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastActiveAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Profile map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Profile(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      avatarKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_key'],
      ),
      securityEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}security_enabled'],
      )!,
      biometricEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}biometric_enabled'],
      )!,
      leagueOptIn: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}league_opt_in'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      isDeleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_deleted'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      lastActiveAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_active_at'],
      )!,
    );
  }

  @override
  $ProfilesTable createAlias(String alias) {
    return $ProfilesTable(attachedDatabase, alias);
  }
}

class Profile extends DataClass implements Insertable<Profile> {
  final String id;
  final String displayName;
  final String? avatarKey;
  final bool securityEnabled;
  final bool biometricEnabled;
  final bool leagueOptIn;
  final bool isActive;
  final bool isDeleted;
  final int createdAt;
  final int lastActiveAt;
  const Profile({
    required this.id,
    required this.displayName,
    this.avatarKey,
    required this.securityEnabled,
    required this.biometricEnabled,
    required this.leagueOptIn,
    required this.isActive,
    required this.isDeleted,
    required this.createdAt,
    required this.lastActiveAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['display_name'] = Variable<String>(displayName);
    if (!nullToAbsent || avatarKey != null) {
      map['avatar_key'] = Variable<String>(avatarKey);
    }
    map['security_enabled'] = Variable<bool>(securityEnabled);
    map['biometric_enabled'] = Variable<bool>(biometricEnabled);
    map['league_opt_in'] = Variable<bool>(leagueOptIn);
    map['is_active'] = Variable<bool>(isActive);
    map['is_deleted'] = Variable<bool>(isDeleted);
    map['created_at'] = Variable<int>(createdAt);
    map['last_active_at'] = Variable<int>(lastActiveAt);
    return map;
  }

  ProfilesCompanion toCompanion(bool nullToAbsent) {
    return ProfilesCompanion(
      id: Value(id),
      displayName: Value(displayName),
      avatarKey: avatarKey == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarKey),
      securityEnabled: Value(securityEnabled),
      biometricEnabled: Value(biometricEnabled),
      leagueOptIn: Value(leagueOptIn),
      isActive: Value(isActive),
      isDeleted: Value(isDeleted),
      createdAt: Value(createdAt),
      lastActiveAt: Value(lastActiveAt),
    );
  }

  factory Profile.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Profile(
      id: serializer.fromJson<String>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      avatarKey: serializer.fromJson<String?>(json['avatarKey']),
      securityEnabled: serializer.fromJson<bool>(json['securityEnabled']),
      biometricEnabled: serializer.fromJson<bool>(json['biometricEnabled']),
      leagueOptIn: serializer.fromJson<bool>(json['leagueOptIn']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      isDeleted: serializer.fromJson<bool>(json['isDeleted']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      lastActiveAt: serializer.fromJson<int>(json['lastActiveAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'displayName': serializer.toJson<String>(displayName),
      'avatarKey': serializer.toJson<String?>(avatarKey),
      'securityEnabled': serializer.toJson<bool>(securityEnabled),
      'biometricEnabled': serializer.toJson<bool>(biometricEnabled),
      'leagueOptIn': serializer.toJson<bool>(leagueOptIn),
      'isActive': serializer.toJson<bool>(isActive),
      'isDeleted': serializer.toJson<bool>(isDeleted),
      'createdAt': serializer.toJson<int>(createdAt),
      'lastActiveAt': serializer.toJson<int>(lastActiveAt),
    };
  }

  Profile copyWith({
    String? id,
    String? displayName,
    Value<String?> avatarKey = const Value.absent(),
    bool? securityEnabled,
    bool? biometricEnabled,
    bool? leagueOptIn,
    bool? isActive,
    bool? isDeleted,
    int? createdAt,
    int? lastActiveAt,
  }) => Profile(
    id: id ?? this.id,
    displayName: displayName ?? this.displayName,
    avatarKey: avatarKey.present ? avatarKey.value : this.avatarKey,
    securityEnabled: securityEnabled ?? this.securityEnabled,
    biometricEnabled: biometricEnabled ?? this.biometricEnabled,
    leagueOptIn: leagueOptIn ?? this.leagueOptIn,
    isActive: isActive ?? this.isActive,
    isDeleted: isDeleted ?? this.isDeleted,
    createdAt: createdAt ?? this.createdAt,
    lastActiveAt: lastActiveAt ?? this.lastActiveAt,
  );
  Profile copyWithCompanion(ProfilesCompanion data) {
    return Profile(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      avatarKey: data.avatarKey.present ? data.avatarKey.value : this.avatarKey,
      securityEnabled: data.securityEnabled.present
          ? data.securityEnabled.value
          : this.securityEnabled,
      biometricEnabled: data.biometricEnabled.present
          ? data.biometricEnabled.value
          : this.biometricEnabled,
      leagueOptIn: data.leagueOptIn.present
          ? data.leagueOptIn.value
          : this.leagueOptIn,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      isDeleted: data.isDeleted.present ? data.isDeleted.value : this.isDeleted,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastActiveAt: data.lastActiveAt.present
          ? data.lastActiveAt.value
          : this.lastActiveAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Profile(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('securityEnabled: $securityEnabled, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('leagueOptIn: $leagueOptIn, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastActiveAt: $lastActiveAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayName,
    avatarKey,
    securityEnabled,
    biometricEnabled,
    leagueOptIn,
    isActive,
    isDeleted,
    createdAt,
    lastActiveAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Profile &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.avatarKey == this.avatarKey &&
          other.securityEnabled == this.securityEnabled &&
          other.biometricEnabled == this.biometricEnabled &&
          other.leagueOptIn == this.leagueOptIn &&
          other.isActive == this.isActive &&
          other.isDeleted == this.isDeleted &&
          other.createdAt == this.createdAt &&
          other.lastActiveAt == this.lastActiveAt);
}

class ProfilesCompanion extends UpdateCompanion<Profile> {
  final Value<String> id;
  final Value<String> displayName;
  final Value<String?> avatarKey;
  final Value<bool> securityEnabled;
  final Value<bool> biometricEnabled;
  final Value<bool> leagueOptIn;
  final Value<bool> isActive;
  final Value<bool> isDeleted;
  final Value<int> createdAt;
  final Value<int> lastActiveAt;
  final Value<int> rowid;
  const ProfilesCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.avatarKey = const Value.absent(),
    this.securityEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.leagueOptIn = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastActiveAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfilesCompanion.insert({
    required String id,
    required String displayName,
    this.avatarKey = const Value.absent(),
    this.securityEnabled = const Value.absent(),
    this.biometricEnabled = const Value.absent(),
    this.leagueOptIn = const Value.absent(),
    this.isActive = const Value.absent(),
    this.isDeleted = const Value.absent(),
    required int createdAt,
    required int lastActiveAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       displayName = Value(displayName),
       createdAt = Value(createdAt),
       lastActiveAt = Value(lastActiveAt);
  static Insertable<Profile> custom({
    Expression<String>? id,
    Expression<String>? displayName,
    Expression<String>? avatarKey,
    Expression<bool>? securityEnabled,
    Expression<bool>? biometricEnabled,
    Expression<bool>? leagueOptIn,
    Expression<bool>? isActive,
    Expression<bool>? isDeleted,
    Expression<int>? createdAt,
    Expression<int>? lastActiveAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (avatarKey != null) 'avatar_key': avatarKey,
      if (securityEnabled != null) 'security_enabled': securityEnabled,
      if (biometricEnabled != null) 'biometric_enabled': biometricEnabled,
      if (leagueOptIn != null) 'league_opt_in': leagueOptIn,
      if (isActive != null) 'is_active': isActive,
      if (isDeleted != null) 'is_deleted': isDeleted,
      if (createdAt != null) 'created_at': createdAt,
      if (lastActiveAt != null) 'last_active_at': lastActiveAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfilesCompanion copyWith({
    Value<String>? id,
    Value<String>? displayName,
    Value<String?>? avatarKey,
    Value<bool>? securityEnabled,
    Value<bool>? biometricEnabled,
    Value<bool>? leagueOptIn,
    Value<bool>? isActive,
    Value<bool>? isDeleted,
    Value<int>? createdAt,
    Value<int>? lastActiveAt,
    Value<int>? rowid,
  }) {
    return ProfilesCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      avatarKey: avatarKey ?? this.avatarKey,
      securityEnabled: securityEnabled ?? this.securityEnabled,
      biometricEnabled: biometricEnabled ?? this.biometricEnabled,
      leagueOptIn: leagueOptIn ?? this.leagueOptIn,
      isActive: isActive ?? this.isActive,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (avatarKey.present) {
      map['avatar_key'] = Variable<String>(avatarKey.value);
    }
    if (securityEnabled.present) {
      map['security_enabled'] = Variable<bool>(securityEnabled.value);
    }
    if (biometricEnabled.present) {
      map['biometric_enabled'] = Variable<bool>(biometricEnabled.value);
    }
    if (leagueOptIn.present) {
      map['league_opt_in'] = Variable<bool>(leagueOptIn.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (isDeleted.present) {
      map['is_deleted'] = Variable<bool>(isDeleted.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (lastActiveAt.present) {
      map['last_active_at'] = Variable<int>(lastActiveAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfilesCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('avatarKey: $avatarKey, ')
          ..write('securityEnabled: $securityEnabled, ')
          ..write('biometricEnabled: $biometricEnabled, ')
          ..write('leagueOptIn: $leagueOptIn, ')
          ..write('isActive: $isActive, ')
          ..write('isDeleted: $isDeleted, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastActiveAt: $lastActiveAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfileSettingsTable extends ProfileSettings
    with TableInfo<$ProfileSettingsTable, ProfileSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _weightUnitMeta = const VerificationMeta(
    'weightUnit',
  );
  @override
  late final GeneratedColumn<String> weightUnit = GeneratedColumn<String>(
    'weight_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kg'),
  );
  static const VerificationMeta _volumeUnitMeta = const VerificationMeta(
    'volumeUnit',
  );
  @override
  late final GeneratedColumn<String> volumeUnit = GeneratedColumn<String>(
    'volume_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ml'),
  );
  static const VerificationMeta _energyUnitMeta = const VerificationMeta(
    'energyUnit',
  );
  @override
  late final GeneratedColumn<String> energyUnit = GeneratedColumn<String>(
    'energy_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('kcal'),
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
  static const VerificationMeta _localeCodeMeta = const VerificationMeta(
    'localeCode',
  );
  @override
  late final GeneratedColumn<String> localeCode = GeneratedColumn<String>(
    'locale_code',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('en'),
  );
  static const VerificationMeta _dailyCalorieTargetMeta =
      const VerificationMeta('dailyCalorieTarget');
  @override
  late final GeneratedColumn<int> dailyCalorieTarget = GeneratedColumn<int>(
    'daily_calorie_target',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dailyProteinTargetGMeta =
      const VerificationMeta('dailyProteinTargetG');
  @override
  late final GeneratedColumn<double> dailyProteinTargetG =
      GeneratedColumn<double>(
        'daily_protein_target_g',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _dailyHydrationTargetMlMeta =
      const VerificationMeta('dailyHydrationTargetMl');
  @override
  late final GeneratedColumn<int> dailyHydrationTargetMl = GeneratedColumn<int>(
    'daily_hydration_target_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(2500),
  );
  static const VerificationMeta _notificationsEnabledMeta =
      const VerificationMeta('notificationsEnabled');
  @override
  late final GeneratedColumn<bool> notificationsEnabled = GeneratedColumn<bool>(
    'notifications_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _quietHoursStartMinMeta =
      const VerificationMeta('quietHoursStartMin');
  @override
  late final GeneratedColumn<int> quietHoursStartMin = GeneratedColumn<int>(
    'quiet_hours_start_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1320),
  );
  static const VerificationMeta _quietHoursEndMinMeta = const VerificationMeta(
    'quietHoursEndMin',
  );
  @override
  late final GeneratedColumn<int> quietHoursEndMin = GeneratedColumn<int>(
    'quiet_hours_end_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(420),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    weightUnit,
    volumeUnit,
    energyUnit,
    themeMode,
    localeCode,
    dailyCalorieTarget,
    dailyProteinTargetG,
    dailyHydrationTargetMl,
    notificationsEnabled,
    quietHoursStartMin,
    quietHoursEndMin,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('weight_unit')) {
      context.handle(
        _weightUnitMeta,
        weightUnit.isAcceptableOrUnknown(data['weight_unit']!, _weightUnitMeta),
      );
    }
    if (data.containsKey('volume_unit')) {
      context.handle(
        _volumeUnitMeta,
        volumeUnit.isAcceptableOrUnknown(data['volume_unit']!, _volumeUnitMeta),
      );
    }
    if (data.containsKey('energy_unit')) {
      context.handle(
        _energyUnitMeta,
        energyUnit.isAcceptableOrUnknown(data['energy_unit']!, _energyUnitMeta),
      );
    }
    if (data.containsKey('theme_mode')) {
      context.handle(
        _themeModeMeta,
        themeMode.isAcceptableOrUnknown(data['theme_mode']!, _themeModeMeta),
      );
    }
    if (data.containsKey('locale_code')) {
      context.handle(
        _localeCodeMeta,
        localeCode.isAcceptableOrUnknown(data['locale_code']!, _localeCodeMeta),
      );
    }
    if (data.containsKey('daily_calorie_target')) {
      context.handle(
        _dailyCalorieTargetMeta,
        dailyCalorieTarget.isAcceptableOrUnknown(
          data['daily_calorie_target']!,
          _dailyCalorieTargetMeta,
        ),
      );
    }
    if (data.containsKey('daily_protein_target_g')) {
      context.handle(
        _dailyProteinTargetGMeta,
        dailyProteinTargetG.isAcceptableOrUnknown(
          data['daily_protein_target_g']!,
          _dailyProteinTargetGMeta,
        ),
      );
    }
    if (data.containsKey('daily_hydration_target_ml')) {
      context.handle(
        _dailyHydrationTargetMlMeta,
        dailyHydrationTargetMl.isAcceptableOrUnknown(
          data['daily_hydration_target_ml']!,
          _dailyHydrationTargetMlMeta,
        ),
      );
    }
    if (data.containsKey('notifications_enabled')) {
      context.handle(
        _notificationsEnabledMeta,
        notificationsEnabled.isAcceptableOrUnknown(
          data['notifications_enabled']!,
          _notificationsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_start_min')) {
      context.handle(
        _quietHoursStartMinMeta,
        quietHoursStartMin.isAcceptableOrUnknown(
          data['quiet_hours_start_min']!,
          _quietHoursStartMinMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_end_min')) {
      context.handle(
        _quietHoursEndMinMeta,
        quietHoursEndMin.isAcceptableOrUnknown(
          data['quiet_hours_end_min']!,
          _quietHoursEndMinMeta,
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
  Set<GeneratedColumn> get $primaryKey => {profileId};
  @override
  ProfileSetting map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileSetting(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      weightUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}weight_unit'],
      )!,
      volumeUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}volume_unit'],
      )!,
      energyUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}energy_unit'],
      )!,
      themeMode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}theme_mode'],
      )!,
      localeCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale_code'],
      )!,
      dailyCalorieTarget: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_calorie_target'],
      ),
      dailyProteinTargetG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}daily_protein_target_g'],
      ),
      dailyHydrationTargetMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}daily_hydration_target_ml'],
      )!,
      notificationsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_enabled'],
      )!,
      quietHoursStartMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_start_min'],
      )!,
      quietHoursEndMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_end_min'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProfileSettingsTable createAlias(String alias) {
    return $ProfileSettingsTable(attachedDatabase, alias);
  }
}

class ProfileSetting extends DataClass implements Insertable<ProfileSetting> {
  final String profileId;
  final String weightUnit;
  final String volumeUnit;
  final String energyUnit;
  final String themeMode;
  final String localeCode;
  final int? dailyCalorieTarget;
  final double? dailyProteinTargetG;
  final int dailyHydrationTargetMl;
  final bool notificationsEnabled;
  final int quietHoursStartMin;
  final int quietHoursEndMin;
  final int updatedAt;
  const ProfileSetting({
    required this.profileId,
    required this.weightUnit,
    required this.volumeUnit,
    required this.energyUnit,
    required this.themeMode,
    required this.localeCode,
    this.dailyCalorieTarget,
    this.dailyProteinTargetG,
    required this.dailyHydrationTargetMl,
    required this.notificationsEnabled,
    required this.quietHoursStartMin,
    required this.quietHoursEndMin,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['weight_unit'] = Variable<String>(weightUnit);
    map['volume_unit'] = Variable<String>(volumeUnit);
    map['energy_unit'] = Variable<String>(energyUnit);
    map['theme_mode'] = Variable<String>(themeMode);
    map['locale_code'] = Variable<String>(localeCode);
    if (!nullToAbsent || dailyCalorieTarget != null) {
      map['daily_calorie_target'] = Variable<int>(dailyCalorieTarget);
    }
    if (!nullToAbsent || dailyProteinTargetG != null) {
      map['daily_protein_target_g'] = Variable<double>(dailyProteinTargetG);
    }
    map['daily_hydration_target_ml'] = Variable<int>(dailyHydrationTargetMl);
    map['notifications_enabled'] = Variable<bool>(notificationsEnabled);
    map['quiet_hours_start_min'] = Variable<int>(quietHoursStartMin);
    map['quiet_hours_end_min'] = Variable<int>(quietHoursEndMin);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ProfileSettingsCompanion toCompanion(bool nullToAbsent) {
    return ProfileSettingsCompanion(
      profileId: Value(profileId),
      weightUnit: Value(weightUnit),
      volumeUnit: Value(volumeUnit),
      energyUnit: Value(energyUnit),
      themeMode: Value(themeMode),
      localeCode: Value(localeCode),
      dailyCalorieTarget: dailyCalorieTarget == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyCalorieTarget),
      dailyProteinTargetG: dailyProteinTargetG == null && nullToAbsent
          ? const Value.absent()
          : Value(dailyProteinTargetG),
      dailyHydrationTargetMl: Value(dailyHydrationTargetMl),
      notificationsEnabled: Value(notificationsEnabled),
      quietHoursStartMin: Value(quietHoursStartMin),
      quietHoursEndMin: Value(quietHoursEndMin),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProfileSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileSetting(
      profileId: serializer.fromJson<String>(json['profileId']),
      weightUnit: serializer.fromJson<String>(json['weightUnit']),
      volumeUnit: serializer.fromJson<String>(json['volumeUnit']),
      energyUnit: serializer.fromJson<String>(json['energyUnit']),
      themeMode: serializer.fromJson<String>(json['themeMode']),
      localeCode: serializer.fromJson<String>(json['localeCode']),
      dailyCalorieTarget: serializer.fromJson<int?>(json['dailyCalorieTarget']),
      dailyProteinTargetG: serializer.fromJson<double?>(
        json['dailyProteinTargetG'],
      ),
      dailyHydrationTargetMl: serializer.fromJson<int>(
        json['dailyHydrationTargetMl'],
      ),
      notificationsEnabled: serializer.fromJson<bool>(
        json['notificationsEnabled'],
      ),
      quietHoursStartMin: serializer.fromJson<int>(json['quietHoursStartMin']),
      quietHoursEndMin: serializer.fromJson<int>(json['quietHoursEndMin']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'weightUnit': serializer.toJson<String>(weightUnit),
      'volumeUnit': serializer.toJson<String>(volumeUnit),
      'energyUnit': serializer.toJson<String>(energyUnit),
      'themeMode': serializer.toJson<String>(themeMode),
      'localeCode': serializer.toJson<String>(localeCode),
      'dailyCalorieTarget': serializer.toJson<int?>(dailyCalorieTarget),
      'dailyProteinTargetG': serializer.toJson<double?>(dailyProteinTargetG),
      'dailyHydrationTargetMl': serializer.toJson<int>(dailyHydrationTargetMl),
      'notificationsEnabled': serializer.toJson<bool>(notificationsEnabled),
      'quietHoursStartMin': serializer.toJson<int>(quietHoursStartMin),
      'quietHoursEndMin': serializer.toJson<int>(quietHoursEndMin),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ProfileSetting copyWith({
    String? profileId,
    String? weightUnit,
    String? volumeUnit,
    String? energyUnit,
    String? themeMode,
    String? localeCode,
    Value<int?> dailyCalorieTarget = const Value.absent(),
    Value<double?> dailyProteinTargetG = const Value.absent(),
    int? dailyHydrationTargetMl,
    bool? notificationsEnabled,
    int? quietHoursStartMin,
    int? quietHoursEndMin,
    int? updatedAt,
  }) => ProfileSetting(
    profileId: profileId ?? this.profileId,
    weightUnit: weightUnit ?? this.weightUnit,
    volumeUnit: volumeUnit ?? this.volumeUnit,
    energyUnit: energyUnit ?? this.energyUnit,
    themeMode: themeMode ?? this.themeMode,
    localeCode: localeCode ?? this.localeCode,
    dailyCalorieTarget: dailyCalorieTarget.present
        ? dailyCalorieTarget.value
        : this.dailyCalorieTarget,
    dailyProteinTargetG: dailyProteinTargetG.present
        ? dailyProteinTargetG.value
        : this.dailyProteinTargetG,
    dailyHydrationTargetMl:
        dailyHydrationTargetMl ?? this.dailyHydrationTargetMl,
    notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
    quietHoursStartMin: quietHoursStartMin ?? this.quietHoursStartMin,
    quietHoursEndMin: quietHoursEndMin ?? this.quietHoursEndMin,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProfileSetting copyWithCompanion(ProfileSettingsCompanion data) {
    return ProfileSetting(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      weightUnit: data.weightUnit.present
          ? data.weightUnit.value
          : this.weightUnit,
      volumeUnit: data.volumeUnit.present
          ? data.volumeUnit.value
          : this.volumeUnit,
      energyUnit: data.energyUnit.present
          ? data.energyUnit.value
          : this.energyUnit,
      themeMode: data.themeMode.present ? data.themeMode.value : this.themeMode,
      localeCode: data.localeCode.present
          ? data.localeCode.value
          : this.localeCode,
      dailyCalorieTarget: data.dailyCalorieTarget.present
          ? data.dailyCalorieTarget.value
          : this.dailyCalorieTarget,
      dailyProteinTargetG: data.dailyProteinTargetG.present
          ? data.dailyProteinTargetG.value
          : this.dailyProteinTargetG,
      dailyHydrationTargetMl: data.dailyHydrationTargetMl.present
          ? data.dailyHydrationTargetMl.value
          : this.dailyHydrationTargetMl,
      notificationsEnabled: data.notificationsEnabled.present
          ? data.notificationsEnabled.value
          : this.notificationsEnabled,
      quietHoursStartMin: data.quietHoursStartMin.present
          ? data.quietHoursStartMin.value
          : this.quietHoursStartMin,
      quietHoursEndMin: data.quietHoursEndMin.present
          ? data.quietHoursEndMin.value
          : this.quietHoursEndMin,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileSetting(')
          ..write('profileId: $profileId, ')
          ..write('weightUnit: $weightUnit, ')
          ..write('volumeUnit: $volumeUnit, ')
          ..write('energyUnit: $energyUnit, ')
          ..write('themeMode: $themeMode, ')
          ..write('localeCode: $localeCode, ')
          ..write('dailyCalorieTarget: $dailyCalorieTarget, ')
          ..write('dailyProteinTargetG: $dailyProteinTargetG, ')
          ..write('dailyHydrationTargetMl: $dailyHydrationTargetMl, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('quietHoursStartMin: $quietHoursStartMin, ')
          ..write('quietHoursEndMin: $quietHoursEndMin, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    profileId,
    weightUnit,
    volumeUnit,
    energyUnit,
    themeMode,
    localeCode,
    dailyCalorieTarget,
    dailyProteinTargetG,
    dailyHydrationTargetMl,
    notificationsEnabled,
    quietHoursStartMin,
    quietHoursEndMin,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileSetting &&
          other.profileId == this.profileId &&
          other.weightUnit == this.weightUnit &&
          other.volumeUnit == this.volumeUnit &&
          other.energyUnit == this.energyUnit &&
          other.themeMode == this.themeMode &&
          other.localeCode == this.localeCode &&
          other.dailyCalorieTarget == this.dailyCalorieTarget &&
          other.dailyProteinTargetG == this.dailyProteinTargetG &&
          other.dailyHydrationTargetMl == this.dailyHydrationTargetMl &&
          other.notificationsEnabled == this.notificationsEnabled &&
          other.quietHoursStartMin == this.quietHoursStartMin &&
          other.quietHoursEndMin == this.quietHoursEndMin &&
          other.updatedAt == this.updatedAt);
}

class ProfileSettingsCompanion extends UpdateCompanion<ProfileSetting> {
  final Value<String> profileId;
  final Value<String> weightUnit;
  final Value<String> volumeUnit;
  final Value<String> energyUnit;
  final Value<String> themeMode;
  final Value<String> localeCode;
  final Value<int?> dailyCalorieTarget;
  final Value<double?> dailyProteinTargetG;
  final Value<int> dailyHydrationTargetMl;
  final Value<bool> notificationsEnabled;
  final Value<int> quietHoursStartMin;
  final Value<int> quietHoursEndMin;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ProfileSettingsCompanion({
    this.profileId = const Value.absent(),
    this.weightUnit = const Value.absent(),
    this.volumeUnit = const Value.absent(),
    this.energyUnit = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.dailyCalorieTarget = const Value.absent(),
    this.dailyProteinTargetG = const Value.absent(),
    this.dailyHydrationTargetMl = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.quietHoursStartMin = const Value.absent(),
    this.quietHoursEndMin = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfileSettingsCompanion.insert({
    required String profileId,
    this.weightUnit = const Value.absent(),
    this.volumeUnit = const Value.absent(),
    this.energyUnit = const Value.absent(),
    this.themeMode = const Value.absent(),
    this.localeCode = const Value.absent(),
    this.dailyCalorieTarget = const Value.absent(),
    this.dailyProteinTargetG = const Value.absent(),
    this.dailyHydrationTargetMl = const Value.absent(),
    this.notificationsEnabled = const Value.absent(),
    this.quietHoursStartMin = const Value.absent(),
    this.quietHoursEndMin = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       updatedAt = Value(updatedAt);
  static Insertable<ProfileSetting> custom({
    Expression<String>? profileId,
    Expression<String>? weightUnit,
    Expression<String>? volumeUnit,
    Expression<String>? energyUnit,
    Expression<String>? themeMode,
    Expression<String>? localeCode,
    Expression<int>? dailyCalorieTarget,
    Expression<double>? dailyProteinTargetG,
    Expression<int>? dailyHydrationTargetMl,
    Expression<bool>? notificationsEnabled,
    Expression<int>? quietHoursStartMin,
    Expression<int>? quietHoursEndMin,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (weightUnit != null) 'weight_unit': weightUnit,
      if (volumeUnit != null) 'volume_unit': volumeUnit,
      if (energyUnit != null) 'energy_unit': energyUnit,
      if (themeMode != null) 'theme_mode': themeMode,
      if (localeCode != null) 'locale_code': localeCode,
      if (dailyCalorieTarget != null)
        'daily_calorie_target': dailyCalorieTarget,
      if (dailyProteinTargetG != null)
        'daily_protein_target_g': dailyProteinTargetG,
      if (dailyHydrationTargetMl != null)
        'daily_hydration_target_ml': dailyHydrationTargetMl,
      if (notificationsEnabled != null)
        'notifications_enabled': notificationsEnabled,
      if (quietHoursStartMin != null)
        'quiet_hours_start_min': quietHoursStartMin,
      if (quietHoursEndMin != null) 'quiet_hours_end_min': quietHoursEndMin,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfileSettingsCompanion copyWith({
    Value<String>? profileId,
    Value<String>? weightUnit,
    Value<String>? volumeUnit,
    Value<String>? energyUnit,
    Value<String>? themeMode,
    Value<String>? localeCode,
    Value<int?>? dailyCalorieTarget,
    Value<double?>? dailyProteinTargetG,
    Value<int>? dailyHydrationTargetMl,
    Value<bool>? notificationsEnabled,
    Value<int>? quietHoursStartMin,
    Value<int>? quietHoursEndMin,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProfileSettingsCompanion(
      profileId: profileId ?? this.profileId,
      weightUnit: weightUnit ?? this.weightUnit,
      volumeUnit: volumeUnit ?? this.volumeUnit,
      energyUnit: energyUnit ?? this.energyUnit,
      themeMode: themeMode ?? this.themeMode,
      localeCode: localeCode ?? this.localeCode,
      dailyCalorieTarget: dailyCalorieTarget ?? this.dailyCalorieTarget,
      dailyProteinTargetG: dailyProteinTargetG ?? this.dailyProteinTargetG,
      dailyHydrationTargetMl:
          dailyHydrationTargetMl ?? this.dailyHydrationTargetMl,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      quietHoursStartMin: quietHoursStartMin ?? this.quietHoursStartMin,
      quietHoursEndMin: quietHoursEndMin ?? this.quietHoursEndMin,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (weightUnit.present) {
      map['weight_unit'] = Variable<String>(weightUnit.value);
    }
    if (volumeUnit.present) {
      map['volume_unit'] = Variable<String>(volumeUnit.value);
    }
    if (energyUnit.present) {
      map['energy_unit'] = Variable<String>(energyUnit.value);
    }
    if (themeMode.present) {
      map['theme_mode'] = Variable<String>(themeMode.value);
    }
    if (localeCode.present) {
      map['locale_code'] = Variable<String>(localeCode.value);
    }
    if (dailyCalorieTarget.present) {
      map['daily_calorie_target'] = Variable<int>(dailyCalorieTarget.value);
    }
    if (dailyProteinTargetG.present) {
      map['daily_protein_target_g'] = Variable<double>(
        dailyProteinTargetG.value,
      );
    }
    if (dailyHydrationTargetMl.present) {
      map['daily_hydration_target_ml'] = Variable<int>(
        dailyHydrationTargetMl.value,
      );
    }
    if (notificationsEnabled.present) {
      map['notifications_enabled'] = Variable<bool>(notificationsEnabled.value);
    }
    if (quietHoursStartMin.present) {
      map['quiet_hours_start_min'] = Variable<int>(quietHoursStartMin.value);
    }
    if (quietHoursEndMin.present) {
      map['quiet_hours_end_min'] = Variable<int>(quietHoursEndMin.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileSettingsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('weightUnit: $weightUnit, ')
          ..write('volumeUnit: $volumeUnit, ')
          ..write('energyUnit: $energyUnit, ')
          ..write('themeMode: $themeMode, ')
          ..write('localeCode: $localeCode, ')
          ..write('dailyCalorieTarget: $dailyCalorieTarget, ')
          ..write('dailyProteinTargetG: $dailyProteinTargetG, ')
          ..write('dailyHydrationTargetMl: $dailyHydrationTargetMl, ')
          ..write('notificationsEnabled: $notificationsEnabled, ')
          ..write('quietHoursStartMin: $quietHoursStartMin, ')
          ..write('quietHoursEndMin: $quietHoursEndMin, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodsTable extends Foods with TableInfo<$FoodsTable, Food> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('general'),
  );
  static const VerificationMeta _servingUnitLabelMeta = const VerificationMeta(
    'servingUnitLabel',
  );
  @override
  late final GeneratedColumn<String> servingUnitLabel = GeneratedColumn<String>(
    'serving_unit_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('100g'),
  );
  static const VerificationMeta _servingSizeGMeta = const VerificationMeta(
    'servingSizeG',
  );
  @override
  late final GeneratedColumn<double> servingSizeG = GeneratedColumn<double>(
    'serving_size_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(100.0),
  );
  static const VerificationMeta _caloriesKcalMeta = const VerificationMeta(
    'caloriesKcal',
  );
  @override
  late final GeneratedColumn<double> caloriesKcal = GeneratedColumn<double>(
    'calories_kcal',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinGMeta = const VerificationMeta(
    'proteinG',
  );
  @override
  late final GeneratedColumn<double> proteinG = GeneratedColumn<double>(
    'protein_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsGMeta = const VerificationMeta('carbsG');
  @override
  late final GeneratedColumn<double> carbsG = GeneratedColumn<double>(
    'carbs_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  @override
  late final GeneratedColumn<double> fatG = GeneratedColumn<double>(
    'fat_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberGMeta = const VerificationMeta('fiberG');
  @override
  late final GeneratedColumn<double> fiberG = GeneratedColumn<double>(
    'fiber_g',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _dataSourceMeta = const VerificationMeta(
    'dataSource',
  );
  @override
  late final GeneratedColumn<String> dataSource = GeneratedColumn<String>(
    'data_source',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('user_entered'),
  );
  static const VerificationMeta _verificationStatusMeta =
      const VerificationMeta('verificationStatus');
  @override
  late final GeneratedColumn<String> verificationStatus =
      GeneratedColumn<String>(
        'verification_status',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('user_entered'),
      );
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    name,
    category,
    servingUnitLabel,
    servingSizeG,
    caloriesKcal,
    proteinG,
    carbsG,
    fatG,
    fiberG,
    dataSource,
    verificationStatus,
    isCustom,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<Food> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('serving_unit_label')) {
      context.handle(
        _servingUnitLabelMeta,
        servingUnitLabel.isAcceptableOrUnknown(
          data['serving_unit_label']!,
          _servingUnitLabelMeta,
        ),
      );
    }
    if (data.containsKey('serving_size_g')) {
      context.handle(
        _servingSizeGMeta,
        servingSizeG.isAcceptableOrUnknown(
          data['serving_size_g']!,
          _servingSizeGMeta,
        ),
      );
    }
    if (data.containsKey('calories_kcal')) {
      context.handle(
        _caloriesKcalMeta,
        caloriesKcal.isAcceptableOrUnknown(
          data['calories_kcal']!,
          _caloriesKcalMeta,
        ),
      );
    }
    if (data.containsKey('protein_g')) {
      context.handle(
        _proteinGMeta,
        proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta),
      );
    }
    if (data.containsKey('carbs_g')) {
      context.handle(
        _carbsGMeta,
        carbsG.isAcceptableOrUnknown(data['carbs_g']!, _carbsGMeta),
      );
    }
    if (data.containsKey('fat_g')) {
      context.handle(
        _fatGMeta,
        fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta),
      );
    }
    if (data.containsKey('fiber_g')) {
      context.handle(
        _fiberGMeta,
        fiberG.isAcceptableOrUnknown(data['fiber_g']!, _fiberGMeta),
      );
    }
    if (data.containsKey('data_source')) {
      context.handle(
        _dataSourceMeta,
        dataSource.isAcceptableOrUnknown(data['data_source']!, _dataSourceMeta),
      );
    }
    if (data.containsKey('verification_status')) {
      context.handle(
        _verificationStatusMeta,
        verificationStatus.isAcceptableOrUnknown(
          data['verification_status']!,
          _verificationStatusMeta,
        ),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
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
  Food map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Food(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      servingUnitLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_unit_label'],
      )!,
      servingSizeG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}serving_size_g'],
      )!,
      caloriesKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calories_kcal'],
      ),
      proteinG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g'],
      ),
      carbsG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_g'],
      ),
      fatG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g'],
      ),
      fiberG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber_g'],
      ),
      dataSource: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_source'],
      )!,
      verificationStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}verification_status'],
      )!,
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FoodsTable createAlias(String alias) {
    return $FoodsTable(attachedDatabase, alias);
  }
}

class Food extends DataClass implements Insertable<Food> {
  final String id;

  /// Null for future licensed read-only seed foods; non-null for custom foods
  /// strictly owned by a single profile.
  final String? profileId;
  final String name;
  final String category;
  final String servingUnitLabel;
  final double servingSizeG;
  final double? caloriesKcal;
  final double? proteinG;
  final double? carbsG;
  final double? fatG;
  final double? fiberG;
  final String dataSource;

  /// Allowed: 'verified', 'estimated', 'user_entered'.
  final String verificationStatus;
  final bool isCustom;
  final int createdAt;
  final int updatedAt;
  const Food({
    required this.id,
    this.profileId,
    required this.name,
    required this.category,
    required this.servingUnitLabel,
    required this.servingSizeG,
    this.caloriesKcal,
    this.proteinG,
    this.carbsG,
    this.fatG,
    this.fiberG,
    required this.dataSource,
    required this.verificationStatus,
    required this.isCustom,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || profileId != null) {
      map['profile_id'] = Variable<String>(profileId);
    }
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    map['serving_unit_label'] = Variable<String>(servingUnitLabel);
    map['serving_size_g'] = Variable<double>(servingSizeG);
    if (!nullToAbsent || caloriesKcal != null) {
      map['calories_kcal'] = Variable<double>(caloriesKcal);
    }
    if (!nullToAbsent || proteinG != null) {
      map['protein_g'] = Variable<double>(proteinG);
    }
    if (!nullToAbsent || carbsG != null) {
      map['carbs_g'] = Variable<double>(carbsG);
    }
    if (!nullToAbsent || fatG != null) {
      map['fat_g'] = Variable<double>(fatG);
    }
    if (!nullToAbsent || fiberG != null) {
      map['fiber_g'] = Variable<double>(fiberG);
    }
    map['data_source'] = Variable<String>(dataSource);
    map['verification_status'] = Variable<String>(verificationStatus);
    map['is_custom'] = Variable<bool>(isCustom);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  FoodsCompanion toCompanion(bool nullToAbsent) {
    return FoodsCompanion(
      id: Value(id),
      profileId: profileId == null && nullToAbsent
          ? const Value.absent()
          : Value(profileId),
      name: Value(name),
      category: Value(category),
      servingUnitLabel: Value(servingUnitLabel),
      servingSizeG: Value(servingSizeG),
      caloriesKcal: caloriesKcal == null && nullToAbsent
          ? const Value.absent()
          : Value(caloriesKcal),
      proteinG: proteinG == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinG),
      carbsG: carbsG == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsG),
      fatG: fatG == null && nullToAbsent ? const Value.absent() : Value(fatG),
      fiberG: fiberG == null && nullToAbsent
          ? const Value.absent()
          : Value(fiberG),
      dataSource: Value(dataSource),
      verificationStatus: Value(verificationStatus),
      isCustom: Value(isCustom),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Food.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Food(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String?>(json['profileId']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      servingUnitLabel: serializer.fromJson<String>(json['servingUnitLabel']),
      servingSizeG: serializer.fromJson<double>(json['servingSizeG']),
      caloriesKcal: serializer.fromJson<double?>(json['caloriesKcal']),
      proteinG: serializer.fromJson<double?>(json['proteinG']),
      carbsG: serializer.fromJson<double?>(json['carbsG']),
      fatG: serializer.fromJson<double?>(json['fatG']),
      fiberG: serializer.fromJson<double?>(json['fiberG']),
      dataSource: serializer.fromJson<String>(json['dataSource']),
      verificationStatus: serializer.fromJson<String>(
        json['verificationStatus'],
      ),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String?>(profileId),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'servingUnitLabel': serializer.toJson<String>(servingUnitLabel),
      'servingSizeG': serializer.toJson<double>(servingSizeG),
      'caloriesKcal': serializer.toJson<double?>(caloriesKcal),
      'proteinG': serializer.toJson<double?>(proteinG),
      'carbsG': serializer.toJson<double?>(carbsG),
      'fatG': serializer.toJson<double?>(fatG),
      'fiberG': serializer.toJson<double?>(fiberG),
      'dataSource': serializer.toJson<String>(dataSource),
      'verificationStatus': serializer.toJson<String>(verificationStatus),
      'isCustom': serializer.toJson<bool>(isCustom),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Food copyWith({
    String? id,
    Value<String?> profileId = const Value.absent(),
    String? name,
    String? category,
    String? servingUnitLabel,
    double? servingSizeG,
    Value<double?> caloriesKcal = const Value.absent(),
    Value<double?> proteinG = const Value.absent(),
    Value<double?> carbsG = const Value.absent(),
    Value<double?> fatG = const Value.absent(),
    Value<double?> fiberG = const Value.absent(),
    String? dataSource,
    String? verificationStatus,
    bool? isCustom,
    int? createdAt,
    int? updatedAt,
  }) => Food(
    id: id ?? this.id,
    profileId: profileId.present ? profileId.value : this.profileId,
    name: name ?? this.name,
    category: category ?? this.category,
    servingUnitLabel: servingUnitLabel ?? this.servingUnitLabel,
    servingSizeG: servingSizeG ?? this.servingSizeG,
    caloriesKcal: caloriesKcal.present ? caloriesKcal.value : this.caloriesKcal,
    proteinG: proteinG.present ? proteinG.value : this.proteinG,
    carbsG: carbsG.present ? carbsG.value : this.carbsG,
    fatG: fatG.present ? fatG.value : this.fatG,
    fiberG: fiberG.present ? fiberG.value : this.fiberG,
    dataSource: dataSource ?? this.dataSource,
    verificationStatus: verificationStatus ?? this.verificationStatus,
    isCustom: isCustom ?? this.isCustom,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Food copyWithCompanion(FoodsCompanion data) {
    return Food(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      servingUnitLabel: data.servingUnitLabel.present
          ? data.servingUnitLabel.value
          : this.servingUnitLabel,
      servingSizeG: data.servingSizeG.present
          ? data.servingSizeG.value
          : this.servingSizeG,
      caloriesKcal: data.caloriesKcal.present
          ? data.caloriesKcal.value
          : this.caloriesKcal,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      carbsG: data.carbsG.present ? data.carbsG.value : this.carbsG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      fiberG: data.fiberG.present ? data.fiberG.value : this.fiberG,
      dataSource: data.dataSource.present
          ? data.dataSource.value
          : this.dataSource,
      verificationStatus: data.verificationStatus.present
          ? data.verificationStatus.value
          : this.verificationStatus,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Food(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('servingUnitLabel: $servingUnitLabel, ')
          ..write('servingSizeG: $servingSizeG, ')
          ..write('caloriesKcal: $caloriesKcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('fiberG: $fiberG, ')
          ..write('dataSource: $dataSource, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    name,
    category,
    servingUnitLabel,
    servingSizeG,
    caloriesKcal,
    proteinG,
    carbsG,
    fatG,
    fiberG,
    dataSource,
    verificationStatus,
    isCustom,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Food &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.name == this.name &&
          other.category == this.category &&
          other.servingUnitLabel == this.servingUnitLabel &&
          other.servingSizeG == this.servingSizeG &&
          other.caloriesKcal == this.caloriesKcal &&
          other.proteinG == this.proteinG &&
          other.carbsG == this.carbsG &&
          other.fatG == this.fatG &&
          other.fiberG == this.fiberG &&
          other.dataSource == this.dataSource &&
          other.verificationStatus == this.verificationStatus &&
          other.isCustom == this.isCustom &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class FoodsCompanion extends UpdateCompanion<Food> {
  final Value<String> id;
  final Value<String?> profileId;
  final Value<String> name;
  final Value<String> category;
  final Value<String> servingUnitLabel;
  final Value<double> servingSizeG;
  final Value<double?> caloriesKcal;
  final Value<double?> proteinG;
  final Value<double?> carbsG;
  final Value<double?> fatG;
  final Value<double?> fiberG;
  final Value<String> dataSource;
  final Value<String> verificationStatus;
  final Value<bool> isCustom;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const FoodsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.servingUnitLabel = const Value.absent(),
    this.servingSizeG = const Value.absent(),
    this.caloriesKcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.fiberG = const Value.absent(),
    this.dataSource = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodsCompanion.insert({
    required String id,
    this.profileId = const Value.absent(),
    required String name,
    this.category = const Value.absent(),
    this.servingUnitLabel = const Value.absent(),
    this.servingSizeG = const Value.absent(),
    this.caloriesKcal = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.carbsG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.fiberG = const Value.absent(),
    this.dataSource = const Value.absent(),
    this.verificationStatus = const Value.absent(),
    this.isCustom = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Food> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? servingUnitLabel,
    Expression<double>? servingSizeG,
    Expression<double>? caloriesKcal,
    Expression<double>? proteinG,
    Expression<double>? carbsG,
    Expression<double>? fatG,
    Expression<double>? fiberG,
    Expression<String>? dataSource,
    Expression<String>? verificationStatus,
    Expression<bool>? isCustom,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (servingUnitLabel != null) 'serving_unit_label': servingUnitLabel,
      if (servingSizeG != null) 'serving_size_g': servingSizeG,
      if (caloriesKcal != null) 'calories_kcal': caloriesKcal,
      if (proteinG != null) 'protein_g': proteinG,
      if (carbsG != null) 'carbs_g': carbsG,
      if (fatG != null) 'fat_g': fatG,
      if (fiberG != null) 'fiber_g': fiberG,
      if (dataSource != null) 'data_source': dataSource,
      if (verificationStatus != null) 'verification_status': verificationStatus,
      if (isCustom != null) 'is_custom': isCustom,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodsCompanion copyWith({
    Value<String>? id,
    Value<String?>? profileId,
    Value<String>? name,
    Value<String>? category,
    Value<String>? servingUnitLabel,
    Value<double>? servingSizeG,
    Value<double?>? caloriesKcal,
    Value<double?>? proteinG,
    Value<double?>? carbsG,
    Value<double?>? fatG,
    Value<double?>? fiberG,
    Value<String>? dataSource,
    Value<String>? verificationStatus,
    Value<bool>? isCustom,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return FoodsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      category: category ?? this.category,
      servingUnitLabel: servingUnitLabel ?? this.servingUnitLabel,
      servingSizeG: servingSizeG ?? this.servingSizeG,
      caloriesKcal: caloriesKcal ?? this.caloriesKcal,
      proteinG: proteinG ?? this.proteinG,
      carbsG: carbsG ?? this.carbsG,
      fatG: fatG ?? this.fatG,
      fiberG: fiberG ?? this.fiberG,
      dataSource: dataSource ?? this.dataSource,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      isCustom: isCustom ?? this.isCustom,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (servingUnitLabel.present) {
      map['serving_unit_label'] = Variable<String>(servingUnitLabel.value);
    }
    if (servingSizeG.present) {
      map['serving_size_g'] = Variable<double>(servingSizeG.value);
    }
    if (caloriesKcal.present) {
      map['calories_kcal'] = Variable<double>(caloriesKcal.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<double>(proteinG.value);
    }
    if (carbsG.present) {
      map['carbs_g'] = Variable<double>(carbsG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<double>(fatG.value);
    }
    if (fiberG.present) {
      map['fiber_g'] = Variable<double>(fiberG.value);
    }
    if (dataSource.present) {
      map['data_source'] = Variable<String>(dataSource.value);
    }
    if (verificationStatus.present) {
      map['verification_status'] = Variable<String>(verificationStatus.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('servingUnitLabel: $servingUnitLabel, ')
          ..write('servingSizeG: $servingSizeG, ')
          ..write('caloriesKcal: $caloriesKcal, ')
          ..write('proteinG: $proteinG, ')
          ..write('carbsG: $carbsG, ')
          ..write('fatG: $fatG, ')
          ..write('fiberG: $fiberG, ')
          ..write('dataSource: $dataSource, ')
          ..write('verificationStatus: $verificationStatus, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealRecordsTable extends MealRecords
    with TableInfo<$MealRecordsTable, MealRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateKeyMeta = const VerificationMeta(
    'localDateKey',
  );
  @override
  late final GeneratedColumn<String> localDateKey = GeneratedColumn<String>(
    'local_date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealSlotMeta = const VerificationMeta(
    'mealSlot',
  );
  @override
  late final GeneratedColumn<String> mealSlot = GeneratedColumn<String>(
    'meal_slot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<int> loggedAt = GeneratedColumn<int>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('planned'),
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDateKey,
    mealSlot,
    loggedAt,
    status,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date_key')) {
      context.handle(
        _localDateKeyMeta,
        localDateKey.isAcceptableOrUnknown(
          data['local_date_key']!,
          _localDateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateKeyMeta);
    }
    if (data.containsKey('meal_slot')) {
      context.handle(
        _mealSlotMeta,
        mealSlot.isAcceptableOrUnknown(data['meal_slot']!, _mealSlotMeta),
      );
    } else if (isInserting) {
      context.missing(_mealSlotMeta);
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  MealRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_key'],
      )!,
      mealSlot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_slot'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}logged_at'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MealRecordsTable createAlias(String alias) {
    return $MealRecordsTable(attachedDatabase, alias);
  }
}

class MealRecord extends DataClass implements Insertable<MealRecord> {
  final String id;
  final String profileId;
  final String localDateKey;
  final String mealSlot;
  final int loggedAt;

  /// Distinct planned vs consumed status — planned never auto-becomes consumed.
  final String status;
  final String? notes;
  final int createdAt;
  final int updatedAt;
  const MealRecord({
    required this.id,
    required this.profileId,
    required this.localDateKey,
    required this.mealSlot,
    required this.loggedAt,
    required this.status,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date_key'] = Variable<String>(localDateKey);
    map['meal_slot'] = Variable<String>(mealSlot);
    map['logged_at'] = Variable<int>(loggedAt);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  MealRecordsCompanion toCompanion(bool nullToAbsent) {
    return MealRecordsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDateKey: Value(localDateKey),
      mealSlot: Value(mealSlot),
      loggedAt: Value(loggedAt),
      status: Value(status),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MealRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealRecord(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDateKey: serializer.fromJson<String>(json['localDateKey']),
      mealSlot: serializer.fromJson<String>(json['mealSlot']),
      loggedAt: serializer.fromJson<int>(json['loggedAt']),
      status: serializer.fromJson<String>(json['status']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDateKey': serializer.toJson<String>(localDateKey),
      'mealSlot': serializer.toJson<String>(mealSlot),
      'loggedAt': serializer.toJson<int>(loggedAt),
      'status': serializer.toJson<String>(status),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  MealRecord copyWith({
    String? id,
    String? profileId,
    String? localDateKey,
    String? mealSlot,
    int? loggedAt,
    String? status,
    Value<String?> notes = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => MealRecord(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDateKey: localDateKey ?? this.localDateKey,
    mealSlot: mealSlot ?? this.mealSlot,
    loggedAt: loggedAt ?? this.loggedAt,
    status: status ?? this.status,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MealRecord copyWithCompanion(MealRecordsCompanion data) {
    return MealRecord(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDateKey: data.localDateKey.present
          ? data.localDateKey.value
          : this.localDateKey,
      mealSlot: data.mealSlot.present ? data.mealSlot.value : this.mealSlot,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      status: data.status.present ? data.status.value : this.status,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealRecord(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('mealSlot: $mealSlot, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDateKey,
    mealSlot,
    loggedAt,
    status,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealRecord &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDateKey == this.localDateKey &&
          other.mealSlot == this.mealSlot &&
          other.loggedAt == this.loggedAt &&
          other.status == this.status &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MealRecordsCompanion extends UpdateCompanion<MealRecord> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDateKey;
  final Value<String> mealSlot;
  final Value<int> loggedAt;
  final Value<String> status;
  final Value<String?> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const MealRecordsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDateKey = const Value.absent(),
    this.mealSlot = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealRecordsCompanion.insert({
    required String id,
    required String profileId,
    required String localDateKey,
    required String mealSlot,
    required int loggedAt,
    this.status = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDateKey = Value(localDateKey),
       mealSlot = Value(mealSlot),
       loggedAt = Value(loggedAt),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MealRecord> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDateKey,
    Expression<String>? mealSlot,
    Expression<int>? loggedAt,
    Expression<String>? status,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDateKey != null) 'local_date_key': localDateKey,
      if (mealSlot != null) 'meal_slot': mealSlot,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (status != null) 'status': status,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDateKey,
    Value<String>? mealSlot,
    Value<int>? loggedAt,
    Value<String>? status,
    Value<String?>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return MealRecordsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDateKey: localDateKey ?? this.localDateKey,
      mealSlot: mealSlot ?? this.mealSlot,
      loggedAt: loggedAt ?? this.loggedAt,
      status: status ?? this.status,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDateKey.present) {
      map['local_date_key'] = Variable<String>(localDateKey.value);
    }
    if (mealSlot.present) {
      map['meal_slot'] = Variable<String>(mealSlot.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<int>(loggedAt.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealRecordsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('mealSlot: $mealSlot, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('status: $status, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MealEntriesTable extends MealEntries
    with TableInfo<$MealEntriesTable, MealEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MealEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _mealRecordIdMeta = const VerificationMeta(
    'mealRecordId',
  );
  @override
  late final GeneratedColumn<String> mealRecordId = GeneratedColumn<String>(
    'meal_record_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES meal_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _foodIdMeta = const VerificationMeta('foodId');
  @override
  late final GeneratedColumn<String> foodId = GeneratedColumn<String>(
    'food_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES foods (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _foodNameSnapshotMeta = const VerificationMeta(
    'foodNameSnapshot',
  );
  @override
  late final GeneratedColumn<String> foodNameSnapshot = GeneratedColumn<String>(
    'food_name_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servingUnitLabelMeta = const VerificationMeta(
    'servingUnitLabel',
  );
  @override
  late final GeneratedColumn<String> servingUnitLabel = GeneratedColumn<String>(
    'serving_unit_label',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _caloriesSnapshotMeta = const VerificationMeta(
    'caloriesSnapshot',
  );
  @override
  late final GeneratedColumn<double> caloriesSnapshot = GeneratedColumn<double>(
    'calories_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _proteinGSnapshotMeta = const VerificationMeta(
    'proteinGSnapshot',
  );
  @override
  late final GeneratedColumn<double> proteinGSnapshot = GeneratedColumn<double>(
    'protein_g_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _carbsGSnapshotMeta = const VerificationMeta(
    'carbsGSnapshot',
  );
  @override
  late final GeneratedColumn<double> carbsGSnapshot = GeneratedColumn<double>(
    'carbs_g_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fatGSnapshotMeta = const VerificationMeta(
    'fatGSnapshot',
  );
  @override
  late final GeneratedColumn<double> fatGSnapshot = GeneratedColumn<double>(
    'fat_g_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _fiberGSnapshotMeta = const VerificationMeta(
    'fiberGSnapshot',
  );
  @override
  late final GeneratedColumn<double> fiberGSnapshot = GeneratedColumn<double>(
    'fiber_g_snapshot',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    mealRecordId,
    foodId,
    foodNameSnapshot,
    quantity,
    servingUnitLabel,
    caloriesSnapshot,
    proteinGSnapshot,
    carbsGSnapshot,
    fatGSnapshot,
    fiberGSnapshot,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'meal_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<MealEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('meal_record_id')) {
      context.handle(
        _mealRecordIdMeta,
        mealRecordId.isAcceptableOrUnknown(
          data['meal_record_id']!,
          _mealRecordIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_mealRecordIdMeta);
    }
    if (data.containsKey('food_id')) {
      context.handle(
        _foodIdMeta,
        foodId.isAcceptableOrUnknown(data['food_id']!, _foodIdMeta),
      );
    }
    if (data.containsKey('food_name_snapshot')) {
      context.handle(
        _foodNameSnapshotMeta,
        foodNameSnapshot.isAcceptableOrUnknown(
          data['food_name_snapshot']!,
          _foodNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_foodNameSnapshotMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('serving_unit_label')) {
      context.handle(
        _servingUnitLabelMeta,
        servingUnitLabel.isAcceptableOrUnknown(
          data['serving_unit_label']!,
          _servingUnitLabelMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_servingUnitLabelMeta);
    }
    if (data.containsKey('calories_snapshot')) {
      context.handle(
        _caloriesSnapshotMeta,
        caloriesSnapshot.isAcceptableOrUnknown(
          data['calories_snapshot']!,
          _caloriesSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('protein_g_snapshot')) {
      context.handle(
        _proteinGSnapshotMeta,
        proteinGSnapshot.isAcceptableOrUnknown(
          data['protein_g_snapshot']!,
          _proteinGSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('carbs_g_snapshot')) {
      context.handle(
        _carbsGSnapshotMeta,
        carbsGSnapshot.isAcceptableOrUnknown(
          data['carbs_g_snapshot']!,
          _carbsGSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('fat_g_snapshot')) {
      context.handle(
        _fatGSnapshotMeta,
        fatGSnapshot.isAcceptableOrUnknown(
          data['fat_g_snapshot']!,
          _fatGSnapshotMeta,
        ),
      );
    }
    if (data.containsKey('fiber_g_snapshot')) {
      context.handle(
        _fiberGSnapshotMeta,
        fiberGSnapshot.isAcceptableOrUnknown(
          data['fiber_g_snapshot']!,
          _fiberGSnapshotMeta,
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
  MealEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MealEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      mealRecordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_record_id'],
      )!,
      foodId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_id'],
      ),
      foodNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}food_name_snapshot'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      servingUnitLabel: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_unit_label'],
      )!,
      caloriesSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calories_snapshot'],
      ),
      proteinGSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g_snapshot'],
      ),
      carbsGSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carbs_g_snapshot'],
      ),
      fatGSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g_snapshot'],
      ),
      fiberGSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fiber_g_snapshot'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $MealEntriesTable createAlias(String alias) {
    return $MealEntriesTable(attachedDatabase, alias);
  }
}

class MealEntry extends DataClass implements Insertable<MealEntry> {
  final String id;
  final String profileId;
  final String mealRecordId;

  /// SET NULL preserves historical meal logs even if a custom food is deleted.
  final String? foodId;
  final String foodNameSnapshot;
  final double quantity;
  final String servingUnitLabel;
  final double? caloriesSnapshot;
  final double? proteinGSnapshot;
  final double? carbsGSnapshot;
  final double? fatGSnapshot;
  final double? fiberGSnapshot;
  final int createdAt;
  final int updatedAt;
  const MealEntry({
    required this.id,
    required this.profileId,
    required this.mealRecordId,
    this.foodId,
    required this.foodNameSnapshot,
    required this.quantity,
    required this.servingUnitLabel,
    this.caloriesSnapshot,
    this.proteinGSnapshot,
    this.carbsGSnapshot,
    this.fatGSnapshot,
    this.fiberGSnapshot,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['meal_record_id'] = Variable<String>(mealRecordId);
    if (!nullToAbsent || foodId != null) {
      map['food_id'] = Variable<String>(foodId);
    }
    map['food_name_snapshot'] = Variable<String>(foodNameSnapshot);
    map['quantity'] = Variable<double>(quantity);
    map['serving_unit_label'] = Variable<String>(servingUnitLabel);
    if (!nullToAbsent || caloriesSnapshot != null) {
      map['calories_snapshot'] = Variable<double>(caloriesSnapshot);
    }
    if (!nullToAbsent || proteinGSnapshot != null) {
      map['protein_g_snapshot'] = Variable<double>(proteinGSnapshot);
    }
    if (!nullToAbsent || carbsGSnapshot != null) {
      map['carbs_g_snapshot'] = Variable<double>(carbsGSnapshot);
    }
    if (!nullToAbsent || fatGSnapshot != null) {
      map['fat_g_snapshot'] = Variable<double>(fatGSnapshot);
    }
    if (!nullToAbsent || fiberGSnapshot != null) {
      map['fiber_g_snapshot'] = Variable<double>(fiberGSnapshot);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  MealEntriesCompanion toCompanion(bool nullToAbsent) {
    return MealEntriesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      mealRecordId: Value(mealRecordId),
      foodId: foodId == null && nullToAbsent
          ? const Value.absent()
          : Value(foodId),
      foodNameSnapshot: Value(foodNameSnapshot),
      quantity: Value(quantity),
      servingUnitLabel: Value(servingUnitLabel),
      caloriesSnapshot: caloriesSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(caloriesSnapshot),
      proteinGSnapshot: proteinGSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(proteinGSnapshot),
      carbsGSnapshot: carbsGSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(carbsGSnapshot),
      fatGSnapshot: fatGSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(fatGSnapshot),
      fiberGSnapshot: fiberGSnapshot == null && nullToAbsent
          ? const Value.absent()
          : Value(fiberGSnapshot),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory MealEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MealEntry(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      mealRecordId: serializer.fromJson<String>(json['mealRecordId']),
      foodId: serializer.fromJson<String?>(json['foodId']),
      foodNameSnapshot: serializer.fromJson<String>(json['foodNameSnapshot']),
      quantity: serializer.fromJson<double>(json['quantity']),
      servingUnitLabel: serializer.fromJson<String>(json['servingUnitLabel']),
      caloriesSnapshot: serializer.fromJson<double?>(json['caloriesSnapshot']),
      proteinGSnapshot: serializer.fromJson<double?>(json['proteinGSnapshot']),
      carbsGSnapshot: serializer.fromJson<double?>(json['carbsGSnapshot']),
      fatGSnapshot: serializer.fromJson<double?>(json['fatGSnapshot']),
      fiberGSnapshot: serializer.fromJson<double?>(json['fiberGSnapshot']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'mealRecordId': serializer.toJson<String>(mealRecordId),
      'foodId': serializer.toJson<String?>(foodId),
      'foodNameSnapshot': serializer.toJson<String>(foodNameSnapshot),
      'quantity': serializer.toJson<double>(quantity),
      'servingUnitLabel': serializer.toJson<String>(servingUnitLabel),
      'caloriesSnapshot': serializer.toJson<double?>(caloriesSnapshot),
      'proteinGSnapshot': serializer.toJson<double?>(proteinGSnapshot),
      'carbsGSnapshot': serializer.toJson<double?>(carbsGSnapshot),
      'fatGSnapshot': serializer.toJson<double?>(fatGSnapshot),
      'fiberGSnapshot': serializer.toJson<double?>(fiberGSnapshot),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  MealEntry copyWith({
    String? id,
    String? profileId,
    String? mealRecordId,
    Value<String?> foodId = const Value.absent(),
    String? foodNameSnapshot,
    double? quantity,
    String? servingUnitLabel,
    Value<double?> caloriesSnapshot = const Value.absent(),
    Value<double?> proteinGSnapshot = const Value.absent(),
    Value<double?> carbsGSnapshot = const Value.absent(),
    Value<double?> fatGSnapshot = const Value.absent(),
    Value<double?> fiberGSnapshot = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => MealEntry(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    mealRecordId: mealRecordId ?? this.mealRecordId,
    foodId: foodId.present ? foodId.value : this.foodId,
    foodNameSnapshot: foodNameSnapshot ?? this.foodNameSnapshot,
    quantity: quantity ?? this.quantity,
    servingUnitLabel: servingUnitLabel ?? this.servingUnitLabel,
    caloriesSnapshot: caloriesSnapshot.present
        ? caloriesSnapshot.value
        : this.caloriesSnapshot,
    proteinGSnapshot: proteinGSnapshot.present
        ? proteinGSnapshot.value
        : this.proteinGSnapshot,
    carbsGSnapshot: carbsGSnapshot.present
        ? carbsGSnapshot.value
        : this.carbsGSnapshot,
    fatGSnapshot: fatGSnapshot.present ? fatGSnapshot.value : this.fatGSnapshot,
    fiberGSnapshot: fiberGSnapshot.present
        ? fiberGSnapshot.value
        : this.fiberGSnapshot,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  MealEntry copyWithCompanion(MealEntriesCompanion data) {
    return MealEntry(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      mealRecordId: data.mealRecordId.present
          ? data.mealRecordId.value
          : this.mealRecordId,
      foodId: data.foodId.present ? data.foodId.value : this.foodId,
      foodNameSnapshot: data.foodNameSnapshot.present
          ? data.foodNameSnapshot.value
          : this.foodNameSnapshot,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      servingUnitLabel: data.servingUnitLabel.present
          ? data.servingUnitLabel.value
          : this.servingUnitLabel,
      caloriesSnapshot: data.caloriesSnapshot.present
          ? data.caloriesSnapshot.value
          : this.caloriesSnapshot,
      proteinGSnapshot: data.proteinGSnapshot.present
          ? data.proteinGSnapshot.value
          : this.proteinGSnapshot,
      carbsGSnapshot: data.carbsGSnapshot.present
          ? data.carbsGSnapshot.value
          : this.carbsGSnapshot,
      fatGSnapshot: data.fatGSnapshot.present
          ? data.fatGSnapshot.value
          : this.fatGSnapshot,
      fiberGSnapshot: data.fiberGSnapshot.present
          ? data.fiberGSnapshot.value
          : this.fiberGSnapshot,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MealEntry(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('mealRecordId: $mealRecordId, ')
          ..write('foodId: $foodId, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('quantity: $quantity, ')
          ..write('servingUnitLabel: $servingUnitLabel, ')
          ..write('caloriesSnapshot: $caloriesSnapshot, ')
          ..write('proteinGSnapshot: $proteinGSnapshot, ')
          ..write('carbsGSnapshot: $carbsGSnapshot, ')
          ..write('fatGSnapshot: $fatGSnapshot, ')
          ..write('fiberGSnapshot: $fiberGSnapshot, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    mealRecordId,
    foodId,
    foodNameSnapshot,
    quantity,
    servingUnitLabel,
    caloriesSnapshot,
    proteinGSnapshot,
    carbsGSnapshot,
    fatGSnapshot,
    fiberGSnapshot,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MealEntry &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.mealRecordId == this.mealRecordId &&
          other.foodId == this.foodId &&
          other.foodNameSnapshot == this.foodNameSnapshot &&
          other.quantity == this.quantity &&
          other.servingUnitLabel == this.servingUnitLabel &&
          other.caloriesSnapshot == this.caloriesSnapshot &&
          other.proteinGSnapshot == this.proteinGSnapshot &&
          other.carbsGSnapshot == this.carbsGSnapshot &&
          other.fatGSnapshot == this.fatGSnapshot &&
          other.fiberGSnapshot == this.fiberGSnapshot &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class MealEntriesCompanion extends UpdateCompanion<MealEntry> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> mealRecordId;
  final Value<String?> foodId;
  final Value<String> foodNameSnapshot;
  final Value<double> quantity;
  final Value<String> servingUnitLabel;
  final Value<double?> caloriesSnapshot;
  final Value<double?> proteinGSnapshot;
  final Value<double?> carbsGSnapshot;
  final Value<double?> fatGSnapshot;
  final Value<double?> fiberGSnapshot;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const MealEntriesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.mealRecordId = const Value.absent(),
    this.foodId = const Value.absent(),
    this.foodNameSnapshot = const Value.absent(),
    this.quantity = const Value.absent(),
    this.servingUnitLabel = const Value.absent(),
    this.caloriesSnapshot = const Value.absent(),
    this.proteinGSnapshot = const Value.absent(),
    this.carbsGSnapshot = const Value.absent(),
    this.fatGSnapshot = const Value.absent(),
    this.fiberGSnapshot = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MealEntriesCompanion.insert({
    required String id,
    required String profileId,
    required String mealRecordId,
    this.foodId = const Value.absent(),
    required String foodNameSnapshot,
    required double quantity,
    required String servingUnitLabel,
    this.caloriesSnapshot = const Value.absent(),
    this.proteinGSnapshot = const Value.absent(),
    this.carbsGSnapshot = const Value.absent(),
    this.fatGSnapshot = const Value.absent(),
    this.fiberGSnapshot = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       mealRecordId = Value(mealRecordId),
       foodNameSnapshot = Value(foodNameSnapshot),
       quantity = Value(quantity),
       servingUnitLabel = Value(servingUnitLabel),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<MealEntry> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? mealRecordId,
    Expression<String>? foodId,
    Expression<String>? foodNameSnapshot,
    Expression<double>? quantity,
    Expression<String>? servingUnitLabel,
    Expression<double>? caloriesSnapshot,
    Expression<double>? proteinGSnapshot,
    Expression<double>? carbsGSnapshot,
    Expression<double>? fatGSnapshot,
    Expression<double>? fiberGSnapshot,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (mealRecordId != null) 'meal_record_id': mealRecordId,
      if (foodId != null) 'food_id': foodId,
      if (foodNameSnapshot != null) 'food_name_snapshot': foodNameSnapshot,
      if (quantity != null) 'quantity': quantity,
      if (servingUnitLabel != null) 'serving_unit_label': servingUnitLabel,
      if (caloriesSnapshot != null) 'calories_snapshot': caloriesSnapshot,
      if (proteinGSnapshot != null) 'protein_g_snapshot': proteinGSnapshot,
      if (carbsGSnapshot != null) 'carbs_g_snapshot': carbsGSnapshot,
      if (fatGSnapshot != null) 'fat_g_snapshot': fatGSnapshot,
      if (fiberGSnapshot != null) 'fiber_g_snapshot': fiberGSnapshot,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MealEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? mealRecordId,
    Value<String?>? foodId,
    Value<String>? foodNameSnapshot,
    Value<double>? quantity,
    Value<String>? servingUnitLabel,
    Value<double?>? caloriesSnapshot,
    Value<double?>? proteinGSnapshot,
    Value<double?>? carbsGSnapshot,
    Value<double?>? fatGSnapshot,
    Value<double?>? fiberGSnapshot,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return MealEntriesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      mealRecordId: mealRecordId ?? this.mealRecordId,
      foodId: foodId ?? this.foodId,
      foodNameSnapshot: foodNameSnapshot ?? this.foodNameSnapshot,
      quantity: quantity ?? this.quantity,
      servingUnitLabel: servingUnitLabel ?? this.servingUnitLabel,
      caloriesSnapshot: caloriesSnapshot ?? this.caloriesSnapshot,
      proteinGSnapshot: proteinGSnapshot ?? this.proteinGSnapshot,
      carbsGSnapshot: carbsGSnapshot ?? this.carbsGSnapshot,
      fatGSnapshot: fatGSnapshot ?? this.fatGSnapshot,
      fiberGSnapshot: fiberGSnapshot ?? this.fiberGSnapshot,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (mealRecordId.present) {
      map['meal_record_id'] = Variable<String>(mealRecordId.value);
    }
    if (foodId.present) {
      map['food_id'] = Variable<String>(foodId.value);
    }
    if (foodNameSnapshot.present) {
      map['food_name_snapshot'] = Variable<String>(foodNameSnapshot.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (servingUnitLabel.present) {
      map['serving_unit_label'] = Variable<String>(servingUnitLabel.value);
    }
    if (caloriesSnapshot.present) {
      map['calories_snapshot'] = Variable<double>(caloriesSnapshot.value);
    }
    if (proteinGSnapshot.present) {
      map['protein_g_snapshot'] = Variable<double>(proteinGSnapshot.value);
    }
    if (carbsGSnapshot.present) {
      map['carbs_g_snapshot'] = Variable<double>(carbsGSnapshot.value);
    }
    if (fatGSnapshot.present) {
      map['fat_g_snapshot'] = Variable<double>(fatGSnapshot.value);
    }
    if (fiberGSnapshot.present) {
      map['fiber_g_snapshot'] = Variable<double>(fiberGSnapshot.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MealEntriesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('mealRecordId: $mealRecordId, ')
          ..write('foodId: $foodId, ')
          ..write('foodNameSnapshot: $foodNameSnapshot, ')
          ..write('quantity: $quantity, ')
          ..write('servingUnitLabel: $servingUnitLabel, ')
          ..write('caloriesSnapshot: $caloriesSnapshot, ')
          ..write('proteinGSnapshot: $proteinGSnapshot, ')
          ..write('carbsGSnapshot: $carbsGSnapshot, ')
          ..write('fatGSnapshot: $fatGSnapshot, ')
          ..write('fiberGSnapshot: $fiberGSnapshot, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HydrationRecordsTable extends HydrationRecords
    with TableInfo<$HydrationRecordsTable, HydrationRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HydrationRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateKeyMeta = const VerificationMeta(
    'localDateKey',
  );
  @override
  late final GeneratedColumn<String> localDateKey = GeneratedColumn<String>(
    'local_date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _amountMlMeta = const VerificationMeta(
    'amountMl',
  );
  @override
  late final GeneratedColumn<int> amountMl = GeneratedColumn<int>(
    'amount_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayUnitMeta = const VerificationMeta(
    'displayUnit',
  );
  @override
  late final GeneratedColumn<String> displayUnit = GeneratedColumn<String>(
    'display_unit',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('ml'),
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<int> loggedAt = GeneratedColumn<int>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _noteMeta = const VerificationMeta('note');
  @override
  late final GeneratedColumn<String> note = GeneratedColumn<String>(
    'note',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDateKey,
    amountMl,
    displayUnit,
    loggedAt,
    note,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hydration_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<HydrationRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date_key')) {
      context.handle(
        _localDateKeyMeta,
        localDateKey.isAcceptableOrUnknown(
          data['local_date_key']!,
          _localDateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateKeyMeta);
    }
    if (data.containsKey('amount_ml')) {
      context.handle(
        _amountMlMeta,
        amountMl.isAcceptableOrUnknown(data['amount_ml']!, _amountMlMeta),
      );
    } else if (isInserting) {
      context.missing(_amountMlMeta);
    }
    if (data.containsKey('display_unit')) {
      context.handle(
        _displayUnitMeta,
        displayUnit.isAcceptableOrUnknown(
          data['display_unit']!,
          _displayUnitMeta,
        ),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    if (data.containsKey('note')) {
      context.handle(
        _noteMeta,
        note.isAcceptableOrUnknown(data['note']!, _noteMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HydrationRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HydrationRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_key'],
      )!,
      amountMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}amount_ml'],
      )!,
      displayUnit: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_unit'],
      )!,
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}logged_at'],
      )!,
      note: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}note'],
      ),
    );
  }

  @override
  $HydrationRecordsTable createAlias(String alias) {
    return $HydrationRecordsTable(attachedDatabase, alias);
  }
}

class HydrationRecord extends DataClass implements Insertable<HydrationRecord> {
  final String id;
  final String profileId;
  final String localDateKey;
  final int amountMl;
  final String displayUnit;
  final int loggedAt;
  final String? note;
  const HydrationRecord({
    required this.id,
    required this.profileId,
    required this.localDateKey,
    required this.amountMl,
    required this.displayUnit,
    required this.loggedAt,
    this.note,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date_key'] = Variable<String>(localDateKey);
    map['amount_ml'] = Variable<int>(amountMl);
    map['display_unit'] = Variable<String>(displayUnit);
    map['logged_at'] = Variable<int>(loggedAt);
    if (!nullToAbsent || note != null) {
      map['note'] = Variable<String>(note);
    }
    return map;
  }

  HydrationRecordsCompanion toCompanion(bool nullToAbsent) {
    return HydrationRecordsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDateKey: Value(localDateKey),
      amountMl: Value(amountMl),
      displayUnit: Value(displayUnit),
      loggedAt: Value(loggedAt),
      note: note == null && nullToAbsent ? const Value.absent() : Value(note),
    );
  }

  factory HydrationRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HydrationRecord(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDateKey: serializer.fromJson<String>(json['localDateKey']),
      amountMl: serializer.fromJson<int>(json['amountMl']),
      displayUnit: serializer.fromJson<String>(json['displayUnit']),
      loggedAt: serializer.fromJson<int>(json['loggedAt']),
      note: serializer.fromJson<String?>(json['note']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDateKey': serializer.toJson<String>(localDateKey),
      'amountMl': serializer.toJson<int>(amountMl),
      'displayUnit': serializer.toJson<String>(displayUnit),
      'loggedAt': serializer.toJson<int>(loggedAt),
      'note': serializer.toJson<String?>(note),
    };
  }

  HydrationRecord copyWith({
    String? id,
    String? profileId,
    String? localDateKey,
    int? amountMl,
    String? displayUnit,
    int? loggedAt,
    Value<String?> note = const Value.absent(),
  }) => HydrationRecord(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDateKey: localDateKey ?? this.localDateKey,
    amountMl: amountMl ?? this.amountMl,
    displayUnit: displayUnit ?? this.displayUnit,
    loggedAt: loggedAt ?? this.loggedAt,
    note: note.present ? note.value : this.note,
  );
  HydrationRecord copyWithCompanion(HydrationRecordsCompanion data) {
    return HydrationRecord(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDateKey: data.localDateKey.present
          ? data.localDateKey.value
          : this.localDateKey,
      amountMl: data.amountMl.present ? data.amountMl.value : this.amountMl,
      displayUnit: data.displayUnit.present
          ? data.displayUnit.value
          : this.displayUnit,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
      note: data.note.present ? data.note.value : this.note,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HydrationRecord(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('amountMl: $amountMl, ')
          ..write('displayUnit: $displayUnit, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('note: $note')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDateKey,
    amountMl,
    displayUnit,
    loggedAt,
    note,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HydrationRecord &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDateKey == this.localDateKey &&
          other.amountMl == this.amountMl &&
          other.displayUnit == this.displayUnit &&
          other.loggedAt == this.loggedAt &&
          other.note == this.note);
}

class HydrationRecordsCompanion extends UpdateCompanion<HydrationRecord> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDateKey;
  final Value<int> amountMl;
  final Value<String> displayUnit;
  final Value<int> loggedAt;
  final Value<String?> note;
  final Value<int> rowid;
  const HydrationRecordsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDateKey = const Value.absent(),
    this.amountMl = const Value.absent(),
    this.displayUnit = const Value.absent(),
    this.loggedAt = const Value.absent(),
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HydrationRecordsCompanion.insert({
    required String id,
    required String profileId,
    required String localDateKey,
    required int amountMl,
    this.displayUnit = const Value.absent(),
    required int loggedAt,
    this.note = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDateKey = Value(localDateKey),
       amountMl = Value(amountMl),
       loggedAt = Value(loggedAt);
  static Insertable<HydrationRecord> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDateKey,
    Expression<int>? amountMl,
    Expression<String>? displayUnit,
    Expression<int>? loggedAt,
    Expression<String>? note,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDateKey != null) 'local_date_key': localDateKey,
      if (amountMl != null) 'amount_ml': amountMl,
      if (displayUnit != null) 'display_unit': displayUnit,
      if (loggedAt != null) 'logged_at': loggedAt,
      if (note != null) 'note': note,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HydrationRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDateKey,
    Value<int>? amountMl,
    Value<String>? displayUnit,
    Value<int>? loggedAt,
    Value<String?>? note,
    Value<int>? rowid,
  }) {
    return HydrationRecordsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDateKey: localDateKey ?? this.localDateKey,
      amountMl: amountMl ?? this.amountMl,
      displayUnit: displayUnit ?? this.displayUnit,
      loggedAt: loggedAt ?? this.loggedAt,
      note: note ?? this.note,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDateKey.present) {
      map['local_date_key'] = Variable<String>(localDateKey.value);
    }
    if (amountMl.present) {
      map['amount_ml'] = Variable<int>(amountMl.value);
    }
    if (displayUnit.present) {
      map['display_unit'] = Variable<String>(displayUnit.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<int>(loggedAt.value);
    }
    if (note.present) {
      map['note'] = Variable<String>(note.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HydrationRecordsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('amountMl: $amountMl, ')
          ..write('displayUnit: $displayUnit, ')
          ..write('loggedAt: $loggedAt, ')
          ..write('note: $note, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HydrationGoalHistoryTable extends HydrationGoalHistory
    with TableInfo<$HydrationGoalHistoryTable, HydrationGoalHistoryData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HydrationGoalHistoryTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _effectiveFromDateKeyMeta =
      const VerificationMeta('effectiveFromDateKey');
  @override
  late final GeneratedColumn<String> effectiveFromDateKey =
      GeneratedColumn<String>(
        'effective_from_date_key',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _targetMlMeta = const VerificationMeta(
    'targetMl',
  );
  @override
  late final GeneratedColumn<int> targetMl = GeneratedColumn<int>(
    'target_ml',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    effectiveFromDateKey,
    targetMl,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hydration_goal_history';
  @override
  VerificationContext validateIntegrity(
    Insertable<HydrationGoalHistoryData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('effective_from_date_key')) {
      context.handle(
        _effectiveFromDateKeyMeta,
        effectiveFromDateKey.isAcceptableOrUnknown(
          data['effective_from_date_key']!,
          _effectiveFromDateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_effectiveFromDateKeyMeta);
    }
    if (data.containsKey('target_ml')) {
      context.handle(
        _targetMlMeta,
        targetMl.isAcceptableOrUnknown(data['target_ml']!, _targetMlMeta),
      );
    } else if (isInserting) {
      context.missing(_targetMlMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  HydrationGoalHistoryData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HydrationGoalHistoryData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      effectiveFromDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}effective_from_date_key'],
      )!,
      targetMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_ml'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $HydrationGoalHistoryTable createAlias(String alias) {
    return $HydrationGoalHistoryTable(attachedDatabase, alias);
  }
}

class HydrationGoalHistoryData extends DataClass
    implements Insertable<HydrationGoalHistoryData> {
  final String id;
  final String profileId;
  final String effectiveFromDateKey;
  final int targetMl;
  final int createdAt;
  const HydrationGoalHistoryData({
    required this.id,
    required this.profileId,
    required this.effectiveFromDateKey,
    required this.targetMl,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['effective_from_date_key'] = Variable<String>(effectiveFromDateKey);
    map['target_ml'] = Variable<int>(targetMl);
    map['created_at'] = Variable<int>(createdAt);
    return map;
  }

  HydrationGoalHistoryCompanion toCompanion(bool nullToAbsent) {
    return HydrationGoalHistoryCompanion(
      id: Value(id),
      profileId: Value(profileId),
      effectiveFromDateKey: Value(effectiveFromDateKey),
      targetMl: Value(targetMl),
      createdAt: Value(createdAt),
    );
  }

  factory HydrationGoalHistoryData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HydrationGoalHistoryData(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      effectiveFromDateKey: serializer.fromJson<String>(
        json['effectiveFromDateKey'],
      ),
      targetMl: serializer.fromJson<int>(json['targetMl']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'effectiveFromDateKey': serializer.toJson<String>(effectiveFromDateKey),
      'targetMl': serializer.toJson<int>(targetMl),
      'createdAt': serializer.toJson<int>(createdAt),
    };
  }

  HydrationGoalHistoryData copyWith({
    String? id,
    String? profileId,
    String? effectiveFromDateKey,
    int? targetMl,
    int? createdAt,
  }) => HydrationGoalHistoryData(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    effectiveFromDateKey: effectiveFromDateKey ?? this.effectiveFromDateKey,
    targetMl: targetMl ?? this.targetMl,
    createdAt: createdAt ?? this.createdAt,
  );
  HydrationGoalHistoryData copyWithCompanion(
    HydrationGoalHistoryCompanion data,
  ) {
    return HydrationGoalHistoryData(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      effectiveFromDateKey: data.effectiveFromDateKey.present
          ? data.effectiveFromDateKey.value
          : this.effectiveFromDateKey,
      targetMl: data.targetMl.present ? data.targetMl.value : this.targetMl,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HydrationGoalHistoryData(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('effectiveFromDateKey: $effectiveFromDateKey, ')
          ..write('targetMl: $targetMl, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, profileId, effectiveFromDateKey, targetMl, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HydrationGoalHistoryData &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.effectiveFromDateKey == this.effectiveFromDateKey &&
          other.targetMl == this.targetMl &&
          other.createdAt == this.createdAt);
}

class HydrationGoalHistoryCompanion
    extends UpdateCompanion<HydrationGoalHistoryData> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> effectiveFromDateKey;
  final Value<int> targetMl;
  final Value<int> createdAt;
  final Value<int> rowid;
  const HydrationGoalHistoryCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.effectiveFromDateKey = const Value.absent(),
    this.targetMl = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HydrationGoalHistoryCompanion.insert({
    required String id,
    required String profileId,
    required String effectiveFromDateKey,
    required int targetMl,
    required int createdAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       effectiveFromDateKey = Value(effectiveFromDateKey),
       targetMl = Value(targetMl),
       createdAt = Value(createdAt);
  static Insertable<HydrationGoalHistoryData> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? effectiveFromDateKey,
    Expression<int>? targetMl,
    Expression<int>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (effectiveFromDateKey != null)
        'effective_from_date_key': effectiveFromDateKey,
      if (targetMl != null) 'target_ml': targetMl,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HydrationGoalHistoryCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? effectiveFromDateKey,
    Value<int>? targetMl,
    Value<int>? createdAt,
    Value<int>? rowid,
  }) {
    return HydrationGoalHistoryCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      effectiveFromDateKey: effectiveFromDateKey ?? this.effectiveFromDateKey,
      targetMl: targetMl ?? this.targetMl,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (effectiveFromDateKey.present) {
      map['effective_from_date_key'] = Variable<String>(
        effectiveFromDateKey.value,
      );
    }
    if (targetMl.present) {
      map['target_ml'] = Variable<int>(targetMl.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HydrationGoalHistoryCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('effectiveFromDateKey: $effectiveFromDateKey, ')
          ..write('targetMl: $targetMl, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $HydrationReminderSettingsTable extends HydrationReminderSettings
    with TableInfo<$HydrationReminderSettingsTable, HydrationReminderSetting> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $HydrationReminderSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _enabledMeta = const VerificationMeta(
    'enabled',
  );
  @override
  late final GeneratedColumn<bool> enabled = GeneratedColumn<bool>(
    'enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _startMinuteMeta = const VerificationMeta(
    'startMinute',
  );
  @override
  late final GeneratedColumn<int> startMinute = GeneratedColumn<int>(
    'start_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(480),
  );
  static const VerificationMeta _endMinuteMeta = const VerificationMeta(
    'endMinute',
  );
  @override
  late final GeneratedColumn<int> endMinute = GeneratedColumn<int>(
    'end_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1200),
  );
  static const VerificationMeta _frequencyMinutesMeta = const VerificationMeta(
    'frequencyMinutes',
  );
  @override
  late final GeneratedColumn<int> frequencyMinutes = GeneratedColumn<int>(
    'frequency_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(120),
  );
  static const VerificationMeta _weekdaysMaskMeta = const VerificationMeta(
    'weekdaysMask',
  );
  @override
  late final GeneratedColumn<int> weekdaysMask = GeneratedColumn<int>(
    'weekdays_mask',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(127),
  );
  static const VerificationMeta _quietHoursStartMinMeta =
      const VerificationMeta('quietHoursStartMin');
  @override
  late final GeneratedColumn<int> quietHoursStartMin = GeneratedColumn<int>(
    'quiet_hours_start_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1320),
  );
  static const VerificationMeta _quietHoursEndMinMeta = const VerificationMeta(
    'quietHoursEndMin',
  );
  @override
  late final GeneratedColumn<int> quietHoursEndMin = GeneratedColumn<int>(
    'quiet_hours_end_min',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(420),
  );
  static const VerificationMeta _lastTimezoneOffsetMinMeta =
      const VerificationMeta('lastTimezoneOffsetMin');
  @override
  late final GeneratedColumn<int> lastTimezoneOffsetMin = GeneratedColumn<int>(
    'last_timezone_offset_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    enabled,
    startMinute,
    endMinute,
    frequencyMinutes,
    weekdaysMask,
    quietHoursStartMin,
    quietHoursEndMin,
    lastTimezoneOffsetMin,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'hydration_reminder_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<HydrationReminderSetting> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('enabled')) {
      context.handle(
        _enabledMeta,
        enabled.isAcceptableOrUnknown(data['enabled']!, _enabledMeta),
      );
    }
    if (data.containsKey('start_minute')) {
      context.handle(
        _startMinuteMeta,
        startMinute.isAcceptableOrUnknown(
          data['start_minute']!,
          _startMinuteMeta,
        ),
      );
    }
    if (data.containsKey('end_minute')) {
      context.handle(
        _endMinuteMeta,
        endMinute.isAcceptableOrUnknown(data['end_minute']!, _endMinuteMeta),
      );
    }
    if (data.containsKey('frequency_minutes')) {
      context.handle(
        _frequencyMinutesMeta,
        frequencyMinutes.isAcceptableOrUnknown(
          data['frequency_minutes']!,
          _frequencyMinutesMeta,
        ),
      );
    }
    if (data.containsKey('weekdays_mask')) {
      context.handle(
        _weekdaysMaskMeta,
        weekdaysMask.isAcceptableOrUnknown(
          data['weekdays_mask']!,
          _weekdaysMaskMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_start_min')) {
      context.handle(
        _quietHoursStartMinMeta,
        quietHoursStartMin.isAcceptableOrUnknown(
          data['quiet_hours_start_min']!,
          _quietHoursStartMinMeta,
        ),
      );
    }
    if (data.containsKey('quiet_hours_end_min')) {
      context.handle(
        _quietHoursEndMinMeta,
        quietHoursEndMin.isAcceptableOrUnknown(
          data['quiet_hours_end_min']!,
          _quietHoursEndMinMeta,
        ),
      );
    }
    if (data.containsKey('last_timezone_offset_min')) {
      context.handle(
        _lastTimezoneOffsetMinMeta,
        lastTimezoneOffsetMin.isAcceptableOrUnknown(
          data['last_timezone_offset_min']!,
          _lastTimezoneOffsetMinMeta,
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
  Set<GeneratedColumn> get $primaryKey => {profileId};
  @override
  HydrationReminderSetting map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return HydrationReminderSetting(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      enabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enabled'],
      )!,
      startMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minute'],
      )!,
      endMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}end_minute'],
      )!,
      frequencyMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}frequency_minutes'],
      )!,
      weekdaysMask: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekdays_mask'],
      )!,
      quietHoursStartMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_start_min'],
      )!,
      quietHoursEndMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}quiet_hours_end_min'],
      )!,
      lastTimezoneOffsetMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_timezone_offset_min'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $HydrationReminderSettingsTable createAlias(String alias) {
    return $HydrationReminderSettingsTable(attachedDatabase, alias);
  }
}

class HydrationReminderSetting extends DataClass
    implements Insertable<HydrationReminderSetting> {
  final String profileId;
  final bool enabled;
  final int startMinute;
  final int endMinute;
  final int frequencyMinutes;
  final int weekdaysMask;
  final int quietHoursStartMin;
  final int quietHoursEndMin;
  final int? lastTimezoneOffsetMin;
  final int updatedAt;
  const HydrationReminderSetting({
    required this.profileId,
    required this.enabled,
    required this.startMinute,
    required this.endMinute,
    required this.frequencyMinutes,
    required this.weekdaysMask,
    required this.quietHoursStartMin,
    required this.quietHoursEndMin,
    this.lastTimezoneOffsetMin,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['enabled'] = Variable<bool>(enabled);
    map['start_minute'] = Variable<int>(startMinute);
    map['end_minute'] = Variable<int>(endMinute);
    map['frequency_minutes'] = Variable<int>(frequencyMinutes);
    map['weekdays_mask'] = Variable<int>(weekdaysMask);
    map['quiet_hours_start_min'] = Variable<int>(quietHoursStartMin);
    map['quiet_hours_end_min'] = Variable<int>(quietHoursEndMin);
    if (!nullToAbsent || lastTimezoneOffsetMin != null) {
      map['last_timezone_offset_min'] = Variable<int>(lastTimezoneOffsetMin);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  HydrationReminderSettingsCompanion toCompanion(bool nullToAbsent) {
    return HydrationReminderSettingsCompanion(
      profileId: Value(profileId),
      enabled: Value(enabled),
      startMinute: Value(startMinute),
      endMinute: Value(endMinute),
      frequencyMinutes: Value(frequencyMinutes),
      weekdaysMask: Value(weekdaysMask),
      quietHoursStartMin: Value(quietHoursStartMin),
      quietHoursEndMin: Value(quietHoursEndMin),
      lastTimezoneOffsetMin: lastTimezoneOffsetMin == null && nullToAbsent
          ? const Value.absent()
          : Value(lastTimezoneOffsetMin),
      updatedAt: Value(updatedAt),
    );
  }

  factory HydrationReminderSetting.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return HydrationReminderSetting(
      profileId: serializer.fromJson<String>(json['profileId']),
      enabled: serializer.fromJson<bool>(json['enabled']),
      startMinute: serializer.fromJson<int>(json['startMinute']),
      endMinute: serializer.fromJson<int>(json['endMinute']),
      frequencyMinutes: serializer.fromJson<int>(json['frequencyMinutes']),
      weekdaysMask: serializer.fromJson<int>(json['weekdaysMask']),
      quietHoursStartMin: serializer.fromJson<int>(json['quietHoursStartMin']),
      quietHoursEndMin: serializer.fromJson<int>(json['quietHoursEndMin']),
      lastTimezoneOffsetMin: serializer.fromJson<int?>(
        json['lastTimezoneOffsetMin'],
      ),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'enabled': serializer.toJson<bool>(enabled),
      'startMinute': serializer.toJson<int>(startMinute),
      'endMinute': serializer.toJson<int>(endMinute),
      'frequencyMinutes': serializer.toJson<int>(frequencyMinutes),
      'weekdaysMask': serializer.toJson<int>(weekdaysMask),
      'quietHoursStartMin': serializer.toJson<int>(quietHoursStartMin),
      'quietHoursEndMin': serializer.toJson<int>(quietHoursEndMin),
      'lastTimezoneOffsetMin': serializer.toJson<int?>(lastTimezoneOffsetMin),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  HydrationReminderSetting copyWith({
    String? profileId,
    bool? enabled,
    int? startMinute,
    int? endMinute,
    int? frequencyMinutes,
    int? weekdaysMask,
    int? quietHoursStartMin,
    int? quietHoursEndMin,
    Value<int?> lastTimezoneOffsetMin = const Value.absent(),
    int? updatedAt,
  }) => HydrationReminderSetting(
    profileId: profileId ?? this.profileId,
    enabled: enabled ?? this.enabled,
    startMinute: startMinute ?? this.startMinute,
    endMinute: endMinute ?? this.endMinute,
    frequencyMinutes: frequencyMinutes ?? this.frequencyMinutes,
    weekdaysMask: weekdaysMask ?? this.weekdaysMask,
    quietHoursStartMin: quietHoursStartMin ?? this.quietHoursStartMin,
    quietHoursEndMin: quietHoursEndMin ?? this.quietHoursEndMin,
    lastTimezoneOffsetMin: lastTimezoneOffsetMin.present
        ? lastTimezoneOffsetMin.value
        : this.lastTimezoneOffsetMin,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  HydrationReminderSetting copyWithCompanion(
    HydrationReminderSettingsCompanion data,
  ) {
    return HydrationReminderSetting(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      enabled: data.enabled.present ? data.enabled.value : this.enabled,
      startMinute: data.startMinute.present
          ? data.startMinute.value
          : this.startMinute,
      endMinute: data.endMinute.present ? data.endMinute.value : this.endMinute,
      frequencyMinutes: data.frequencyMinutes.present
          ? data.frequencyMinutes.value
          : this.frequencyMinutes,
      weekdaysMask: data.weekdaysMask.present
          ? data.weekdaysMask.value
          : this.weekdaysMask,
      quietHoursStartMin: data.quietHoursStartMin.present
          ? data.quietHoursStartMin.value
          : this.quietHoursStartMin,
      quietHoursEndMin: data.quietHoursEndMin.present
          ? data.quietHoursEndMin.value
          : this.quietHoursEndMin,
      lastTimezoneOffsetMin: data.lastTimezoneOffsetMin.present
          ? data.lastTimezoneOffsetMin.value
          : this.lastTimezoneOffsetMin,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('HydrationReminderSetting(')
          ..write('profileId: $profileId, ')
          ..write('enabled: $enabled, ')
          ..write('startMinute: $startMinute, ')
          ..write('endMinute: $endMinute, ')
          ..write('frequencyMinutes: $frequencyMinutes, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('quietHoursStartMin: $quietHoursStartMin, ')
          ..write('quietHoursEndMin: $quietHoursEndMin, ')
          ..write('lastTimezoneOffsetMin: $lastTimezoneOffsetMin, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    profileId,
    enabled,
    startMinute,
    endMinute,
    frequencyMinutes,
    weekdaysMask,
    quietHoursStartMin,
    quietHoursEndMin,
    lastTimezoneOffsetMin,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is HydrationReminderSetting &&
          other.profileId == this.profileId &&
          other.enabled == this.enabled &&
          other.startMinute == this.startMinute &&
          other.endMinute == this.endMinute &&
          other.frequencyMinutes == this.frequencyMinutes &&
          other.weekdaysMask == this.weekdaysMask &&
          other.quietHoursStartMin == this.quietHoursStartMin &&
          other.quietHoursEndMin == this.quietHoursEndMin &&
          other.lastTimezoneOffsetMin == this.lastTimezoneOffsetMin &&
          other.updatedAt == this.updatedAt);
}

class HydrationReminderSettingsCompanion
    extends UpdateCompanion<HydrationReminderSetting> {
  final Value<String> profileId;
  final Value<bool> enabled;
  final Value<int> startMinute;
  final Value<int> endMinute;
  final Value<int> frequencyMinutes;
  final Value<int> weekdaysMask;
  final Value<int> quietHoursStartMin;
  final Value<int> quietHoursEndMin;
  final Value<int?> lastTimezoneOffsetMin;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const HydrationReminderSettingsCompanion({
    this.profileId = const Value.absent(),
    this.enabled = const Value.absent(),
    this.startMinute = const Value.absent(),
    this.endMinute = const Value.absent(),
    this.frequencyMinutes = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.quietHoursStartMin = const Value.absent(),
    this.quietHoursEndMin = const Value.absent(),
    this.lastTimezoneOffsetMin = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  HydrationReminderSettingsCompanion.insert({
    required String profileId,
    this.enabled = const Value.absent(),
    this.startMinute = const Value.absent(),
    this.endMinute = const Value.absent(),
    this.frequencyMinutes = const Value.absent(),
    this.weekdaysMask = const Value.absent(),
    this.quietHoursStartMin = const Value.absent(),
    this.quietHoursEndMin = const Value.absent(),
    this.lastTimezoneOffsetMin = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       updatedAt = Value(updatedAt);
  static Insertable<HydrationReminderSetting> custom({
    Expression<String>? profileId,
    Expression<bool>? enabled,
    Expression<int>? startMinute,
    Expression<int>? endMinute,
    Expression<int>? frequencyMinutes,
    Expression<int>? weekdaysMask,
    Expression<int>? quietHoursStartMin,
    Expression<int>? quietHoursEndMin,
    Expression<int>? lastTimezoneOffsetMin,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (enabled != null) 'enabled': enabled,
      if (startMinute != null) 'start_minute': startMinute,
      if (endMinute != null) 'end_minute': endMinute,
      if (frequencyMinutes != null) 'frequency_minutes': frequencyMinutes,
      if (weekdaysMask != null) 'weekdays_mask': weekdaysMask,
      if (quietHoursStartMin != null)
        'quiet_hours_start_min': quietHoursStartMin,
      if (quietHoursEndMin != null) 'quiet_hours_end_min': quietHoursEndMin,
      if (lastTimezoneOffsetMin != null)
        'last_timezone_offset_min': lastTimezoneOffsetMin,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  HydrationReminderSettingsCompanion copyWith({
    Value<String>? profileId,
    Value<bool>? enabled,
    Value<int>? startMinute,
    Value<int>? endMinute,
    Value<int>? frequencyMinutes,
    Value<int>? weekdaysMask,
    Value<int>? quietHoursStartMin,
    Value<int>? quietHoursEndMin,
    Value<int?>? lastTimezoneOffsetMin,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return HydrationReminderSettingsCompanion(
      profileId: profileId ?? this.profileId,
      enabled: enabled ?? this.enabled,
      startMinute: startMinute ?? this.startMinute,
      endMinute: endMinute ?? this.endMinute,
      frequencyMinutes: frequencyMinutes ?? this.frequencyMinutes,
      weekdaysMask: weekdaysMask ?? this.weekdaysMask,
      quietHoursStartMin: quietHoursStartMin ?? this.quietHoursStartMin,
      quietHoursEndMin: quietHoursEndMin ?? this.quietHoursEndMin,
      lastTimezoneOffsetMin:
          lastTimezoneOffsetMin ?? this.lastTimezoneOffsetMin,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (enabled.present) {
      map['enabled'] = Variable<bool>(enabled.value);
    }
    if (startMinute.present) {
      map['start_minute'] = Variable<int>(startMinute.value);
    }
    if (endMinute.present) {
      map['end_minute'] = Variable<int>(endMinute.value);
    }
    if (frequencyMinutes.present) {
      map['frequency_minutes'] = Variable<int>(frequencyMinutes.value);
    }
    if (weekdaysMask.present) {
      map['weekdays_mask'] = Variable<int>(weekdaysMask.value);
    }
    if (quietHoursStartMin.present) {
      map['quiet_hours_start_min'] = Variable<int>(quietHoursStartMin.value);
    }
    if (quietHoursEndMin.present) {
      map['quiet_hours_end_min'] = Variable<int>(quietHoursEndMin.value);
    }
    if (lastTimezoneOffsetMin.present) {
      map['last_timezone_offset_min'] = Variable<int>(
        lastTimezoneOffsetMin.value,
      );
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('HydrationReminderSettingsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('enabled: $enabled, ')
          ..write('startMinute: $startMinute, ')
          ..write('endMinute: $endMinute, ')
          ..write('frequencyMinutes: $frequencyMinutes, ')
          ..write('weekdaysMask: $weekdaysMask, ')
          ..write('quietHoursStartMin: $quietHoursStartMin, ')
          ..write('quietHoursEndMin: $quietHoursEndMin, ')
          ..write('lastTimezoneOffsetMin: $lastTimezoneOffsetMin, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExercisesTable extends Exercises
    with TableInfo<$ExercisesTable, Exercise> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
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
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('strength'),
  );
  static const VerificationMeta _primaryMuscleMeta = const VerificationMeta(
    'primaryMuscle',
  );
  @override
  late final GeneratedColumn<String> primaryMuscle = GeneratedColumn<String>(
    'primary_muscle',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _equipmentMeta = const VerificationMeta(
    'equipment',
  );
  @override
  late final GeneratedColumn<String> equipment = GeneratedColumn<String>(
    'equipment',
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
  static const VerificationMeta _isCustomMeta = const VerificationMeta(
    'isCustom',
  );
  @override
  late final GeneratedColumn<bool> isCustom = GeneratedColumn<bool>(
    'is_custom',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_custom" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    name,
    category,
    primaryMuscle,
    equipment,
    notes,
    isCustom,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<Exercise> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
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
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    }
    if (data.containsKey('primary_muscle')) {
      context.handle(
        _primaryMuscleMeta,
        primaryMuscle.isAcceptableOrUnknown(
          data['primary_muscle']!,
          _primaryMuscleMeta,
        ),
      );
    }
    if (data.containsKey('equipment')) {
      context.handle(
        _equipmentMeta,
        equipment.isAcceptableOrUnknown(data['equipment']!, _equipmentMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    if (data.containsKey('is_custom')) {
      context.handle(
        _isCustomMeta,
        isCustom.isAcceptableOrUnknown(data['is_custom']!, _isCustomMeta),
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
  Exercise map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Exercise(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      primaryMuscle: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}primary_muscle'],
      ),
      equipment: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}equipment'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      isCustom: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_custom'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ExercisesTable createAlias(String alias) {
    return $ExercisesTable(attachedDatabase, alias);
  }
}

class Exercise extends DataClass implements Insertable<Exercise> {
  final String id;
  final String? profileId;
  final String name;
  final String category;
  final String? primaryMuscle;
  final String? equipment;
  final String? notes;
  final bool isCustom;
  final int createdAt;
  final int updatedAt;
  const Exercise({
    required this.id,
    this.profileId,
    required this.name,
    required this.category,
    this.primaryMuscle,
    this.equipment,
    this.notes,
    required this.isCustom,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || profileId != null) {
      map['profile_id'] = Variable<String>(profileId);
    }
    map['name'] = Variable<String>(name);
    map['category'] = Variable<String>(category);
    if (!nullToAbsent || primaryMuscle != null) {
      map['primary_muscle'] = Variable<String>(primaryMuscle);
    }
    if (!nullToAbsent || equipment != null) {
      map['equipment'] = Variable<String>(equipment);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['is_custom'] = Variable<bool>(isCustom);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ExercisesCompanion toCompanion(bool nullToAbsent) {
    return ExercisesCompanion(
      id: Value(id),
      profileId: profileId == null && nullToAbsent
          ? const Value.absent()
          : Value(profileId),
      name: Value(name),
      category: Value(category),
      primaryMuscle: primaryMuscle == null && nullToAbsent
          ? const Value.absent()
          : Value(primaryMuscle),
      equipment: equipment == null && nullToAbsent
          ? const Value.absent()
          : Value(equipment),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      isCustom: Value(isCustom),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory Exercise.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Exercise(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String?>(json['profileId']),
      name: serializer.fromJson<String>(json['name']),
      category: serializer.fromJson<String>(json['category']),
      primaryMuscle: serializer.fromJson<String?>(json['primaryMuscle']),
      equipment: serializer.fromJson<String?>(json['equipment']),
      notes: serializer.fromJson<String?>(json['notes']),
      isCustom: serializer.fromJson<bool>(json['isCustom']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String?>(profileId),
      'name': serializer.toJson<String>(name),
      'category': serializer.toJson<String>(category),
      'primaryMuscle': serializer.toJson<String?>(primaryMuscle),
      'equipment': serializer.toJson<String?>(equipment),
      'notes': serializer.toJson<String?>(notes),
      'isCustom': serializer.toJson<bool>(isCustom),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  Exercise copyWith({
    String? id,
    Value<String?> profileId = const Value.absent(),
    String? name,
    String? category,
    Value<String?> primaryMuscle = const Value.absent(),
    Value<String?> equipment = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    bool? isCustom,
    int? createdAt,
    int? updatedAt,
  }) => Exercise(
    id: id ?? this.id,
    profileId: profileId.present ? profileId.value : this.profileId,
    name: name ?? this.name,
    category: category ?? this.category,
    primaryMuscle: primaryMuscle.present
        ? primaryMuscle.value
        : this.primaryMuscle,
    equipment: equipment.present ? equipment.value : this.equipment,
    notes: notes.present ? notes.value : this.notes,
    isCustom: isCustom ?? this.isCustom,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  Exercise copyWithCompanion(ExercisesCompanion data) {
    return Exercise(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      name: data.name.present ? data.name.value : this.name,
      category: data.category.present ? data.category.value : this.category,
      primaryMuscle: data.primaryMuscle.present
          ? data.primaryMuscle.value
          : this.primaryMuscle,
      equipment: data.equipment.present ? data.equipment.value : this.equipment,
      notes: data.notes.present ? data.notes.value : this.notes,
      isCustom: data.isCustom.present ? data.isCustom.value : this.isCustom,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Exercise(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('primaryMuscle: $primaryMuscle, ')
          ..write('equipment: $equipment, ')
          ..write('notes: $notes, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    name,
    category,
    primaryMuscle,
    equipment,
    notes,
    isCustom,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Exercise &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.name == this.name &&
          other.category == this.category &&
          other.primaryMuscle == this.primaryMuscle &&
          other.equipment == this.equipment &&
          other.notes == this.notes &&
          other.isCustom == this.isCustom &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ExercisesCompanion extends UpdateCompanion<Exercise> {
  final Value<String> id;
  final Value<String?> profileId;
  final Value<String> name;
  final Value<String> category;
  final Value<String?> primaryMuscle;
  final Value<String?> equipment;
  final Value<String?> notes;
  final Value<bool> isCustom;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ExercisesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.name = const Value.absent(),
    this.category = const Value.absent(),
    this.primaryMuscle = const Value.absent(),
    this.equipment = const Value.absent(),
    this.notes = const Value.absent(),
    this.isCustom = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisesCompanion.insert({
    required String id,
    this.profileId = const Value.absent(),
    required String name,
    this.category = const Value.absent(),
    this.primaryMuscle = const Value.absent(),
    this.equipment = const Value.absent(),
    this.notes = const Value.absent(),
    this.isCustom = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<Exercise> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? name,
    Expression<String>? category,
    Expression<String>? primaryMuscle,
    Expression<String>? equipment,
    Expression<String>? notes,
    Expression<bool>? isCustom,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (name != null) 'name': name,
      if (category != null) 'category': category,
      if (primaryMuscle != null) 'primary_muscle': primaryMuscle,
      if (equipment != null) 'equipment': equipment,
      if (notes != null) 'notes': notes,
      if (isCustom != null) 'is_custom': isCustom,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisesCompanion copyWith({
    Value<String>? id,
    Value<String?>? profileId,
    Value<String>? name,
    Value<String>? category,
    Value<String?>? primaryMuscle,
    Value<String?>? equipment,
    Value<String?>? notes,
    Value<bool>? isCustom,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ExercisesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      name: name ?? this.name,
      category: category ?? this.category,
      primaryMuscle: primaryMuscle ?? this.primaryMuscle,
      equipment: equipment ?? this.equipment,
      notes: notes ?? this.notes,
      isCustom: isCustom ?? this.isCustom,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (primaryMuscle.present) {
      map['primary_muscle'] = Variable<String>(primaryMuscle.value);
    }
    if (equipment.present) {
      map['equipment'] = Variable<String>(equipment.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (isCustom.present) {
      map['is_custom'] = Variable<bool>(isCustom.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExercisesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('name: $name, ')
          ..write('category: $category, ')
          ..write('primaryMuscle: $primaryMuscle, ')
          ..write('equipment: $equipment, ')
          ..write('notes: $notes, ')
          ..write('isCustom: $isCustom, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutRecordsTable extends WorkoutRecords
    with TableInfo<$WorkoutRecordsTable, WorkoutRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateKeyMeta = const VerificationMeta(
    'localDateKey',
  );
  @override
  late final GeneratedColumn<String> localDateKey = GeneratedColumn<String>(
    'local_date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('planned'),
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<int> startedAt = GeneratedColumn<int>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _completedAtMeta = const VerificationMeta(
    'completedAt',
  );
  @override
  late final GeneratedColumn<int> completedAt = GeneratedColumn<int>(
    'completed_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    true,
    type: DriftSqlType.int,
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
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDateKey,
    title,
    status,
    startedAt,
    completedAt,
    durationSec,
    notes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date_key')) {
      context.handle(
        _localDateKeyMeta,
        localDateKey.isAcceptableOrUnknown(
          data['local_date_key']!,
          _localDateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateKeyMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('completed_at')) {
      context.handle(
        _completedAtMeta,
        completedAt.isAcceptableOrUnknown(
          data['completed_at']!,
          _completedAtMeta,
        ),
      );
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
        _durationSecMeta,
        durationSec.isAcceptableOrUnknown(
          data['duration_sec']!,
          _durationSecMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  WorkoutRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_key'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at'],
      ),
      completedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at'],
      ),
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $WorkoutRecordsTable createAlias(String alias) {
    return $WorkoutRecordsTable(attachedDatabase, alias);
  }
}

class WorkoutRecord extends DataClass implements Insertable<WorkoutRecord> {
  final String id;
  final String profileId;
  final String localDateKey;
  final String title;
  final String status;
  final int? startedAt;
  final int? completedAt;
  final int? durationSec;
  final String? notes;
  final int createdAt;
  final int updatedAt;
  const WorkoutRecord({
    required this.id,
    required this.profileId,
    required this.localDateKey,
    required this.title,
    required this.status,
    this.startedAt,
    this.completedAt,
    this.durationSec,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date_key'] = Variable<String>(localDateKey);
    map['title'] = Variable<String>(title);
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<int>(startedAt);
    }
    if (!nullToAbsent || completedAt != null) {
      map['completed_at'] = Variable<int>(completedAt);
    }
    if (!nullToAbsent || durationSec != null) {
      map['duration_sec'] = Variable<int>(durationSec);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  WorkoutRecordsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutRecordsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDateKey: Value(localDateKey),
      title: Value(title),
      status: Value(status),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      completedAt: completedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(completedAt),
      durationSec: durationSec == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSec),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory WorkoutRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutRecord(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDateKey: serializer.fromJson<String>(json['localDateKey']),
      title: serializer.fromJson<String>(json['title']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<int?>(json['startedAt']),
      completedAt: serializer.fromJson<int?>(json['completedAt']),
      durationSec: serializer.fromJson<int?>(json['durationSec']),
      notes: serializer.fromJson<String?>(json['notes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDateKey': serializer.toJson<String>(localDateKey),
      'title': serializer.toJson<String>(title),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<int?>(startedAt),
      'completedAt': serializer.toJson<int?>(completedAt),
      'durationSec': serializer.toJson<int?>(durationSec),
      'notes': serializer.toJson<String?>(notes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  WorkoutRecord copyWith({
    String? id,
    String? profileId,
    String? localDateKey,
    String? title,
    String? status,
    Value<int?> startedAt = const Value.absent(),
    Value<int?> completedAt = const Value.absent(),
    Value<int?> durationSec = const Value.absent(),
    Value<String?> notes = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => WorkoutRecord(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDateKey: localDateKey ?? this.localDateKey,
    title: title ?? this.title,
    status: status ?? this.status,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    completedAt: completedAt.present ? completedAt.value : this.completedAt,
    durationSec: durationSec.present ? durationSec.value : this.durationSec,
    notes: notes.present ? notes.value : this.notes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WorkoutRecord copyWithCompanion(WorkoutRecordsCompanion data) {
    return WorkoutRecord(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDateKey: data.localDateKey.present
          ? data.localDateKey.value
          : this.localDateKey,
      title: data.title.present ? data.title.value : this.title,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      completedAt: data.completedAt.present
          ? data.completedAt.value
          : this.completedAt,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      notes: data.notes.present ? data.notes.value : this.notes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRecord(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('durationSec: $durationSec, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDateKey,
    title,
    status,
    startedAt,
    completedAt,
    durationSec,
    notes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutRecord &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDateKey == this.localDateKey &&
          other.title == this.title &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.completedAt == this.completedAt &&
          other.durationSec == this.durationSec &&
          other.notes == this.notes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class WorkoutRecordsCompanion extends UpdateCompanion<WorkoutRecord> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDateKey;
  final Value<String> title;
  final Value<String> status;
  final Value<int?> startedAt;
  final Value<int?> completedAt;
  final Value<int?> durationSec;
  final Value<String?> notes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const WorkoutRecordsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDateKey = const Value.absent(),
    this.title = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.notes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutRecordsCompanion.insert({
    required String id,
    required String profileId,
    required String localDateKey,
    required String title,
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.completedAt = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.notes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDateKey = Value(localDateKey),
       title = Value(title),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<WorkoutRecord> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDateKey,
    Expression<String>? title,
    Expression<String>? status,
    Expression<int>? startedAt,
    Expression<int>? completedAt,
    Expression<int>? durationSec,
    Expression<String>? notes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDateKey != null) 'local_date_key': localDateKey,
      if (title != null) 'title': title,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (completedAt != null) 'completed_at': completedAt,
      if (durationSec != null) 'duration_sec': durationSec,
      if (notes != null) 'notes': notes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDateKey,
    Value<String>? title,
    Value<String>? status,
    Value<int?>? startedAt,
    Value<int?>? completedAt,
    Value<int?>? durationSec,
    Value<String?>? notes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return WorkoutRecordsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDateKey: localDateKey ?? this.localDateKey,
      title: title ?? this.title,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      durationSec: durationSec ?? this.durationSec,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDateKey.present) {
      map['local_date_key'] = Variable<String>(localDateKey.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<int>(startedAt.value);
    }
    if (completedAt.present) {
      map['completed_at'] = Variable<int>(completedAt.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutRecordsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('title: $title, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('completedAt: $completedAt, ')
          ..write('durationSec: $durationSec, ')
          ..write('notes: $notes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WorkoutSetRecordsTable extends WorkoutSetRecords
    with TableInfo<$WorkoutSetRecordsTable, WorkoutSetRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WorkoutSetRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _workoutIdMeta = const VerificationMeta(
    'workoutId',
  );
  @override
  late final GeneratedColumn<String> workoutId = GeneratedColumn<String>(
    'workout_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES workout_records (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES exercises (id) ON DELETE SET NULL',
    ),
  );
  static const VerificationMeta _exerciseNameSnapshotMeta =
      const VerificationMeta('exerciseNameSnapshot');
  @override
  late final GeneratedColumn<String> exerciseNameSnapshot =
      GeneratedColumn<String>(
        'exercise_name_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _exerciseOrderMeta = const VerificationMeta(
    'exerciseOrder',
  );
  @override
  late final GeneratedColumn<int> exerciseOrder = GeneratedColumn<int>(
    'exercise_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _setOrderMeta = const VerificationMeta(
    'setOrder',
  );
  @override
  late final GeneratedColumn<int> setOrder = GeneratedColumn<int>(
    'set_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _weightKgMeta = const VerificationMeta(
    'weightKg',
  );
  @override
  late final GeneratedColumn<double> weightKg = GeneratedColumn<double>(
    'weight_kg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationSecMeta = const VerificationMeta(
    'durationSec',
  );
  @override
  late final GeneratedColumn<int> durationSec = GeneratedColumn<int>(
    'duration_sec',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restSecMeta = const VerificationMeta(
    'restSec',
  );
  @override
  late final GeneratedColumn<int> restSec = GeneratedColumn<int>(
    'rest_sec',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    workoutId,
    exerciseId,
    exerciseNameSnapshot,
    exerciseOrder,
    setOrder,
    reps,
    weightKg,
    durationSec,
    restSec,
    isCompleted,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'workout_set_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<WorkoutSetRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('workout_id')) {
      context.handle(
        _workoutIdMeta,
        workoutId.isAcceptableOrUnknown(data['workout_id']!, _workoutIdMeta),
      );
    } else if (isInserting) {
      context.missing(_workoutIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    }
    if (data.containsKey('exercise_name_snapshot')) {
      context.handle(
        _exerciseNameSnapshotMeta,
        exerciseNameSnapshot.isAcceptableOrUnknown(
          data['exercise_name_snapshot']!,
          _exerciseNameSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_exerciseNameSnapshotMeta);
    }
    if (data.containsKey('exercise_order')) {
      context.handle(
        _exerciseOrderMeta,
        exerciseOrder.isAcceptableOrUnknown(
          data['exercise_order']!,
          _exerciseOrderMeta,
        ),
      );
    }
    if (data.containsKey('set_order')) {
      context.handle(
        _setOrderMeta,
        setOrder.isAcceptableOrUnknown(data['set_order']!, _setOrderMeta),
      );
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    }
    if (data.containsKey('weight_kg')) {
      context.handle(
        _weightKgMeta,
        weightKg.isAcceptableOrUnknown(data['weight_kg']!, _weightKgMeta),
      );
    }
    if (data.containsKey('duration_sec')) {
      context.handle(
        _durationSecMeta,
        durationSec.isAcceptableOrUnknown(
          data['duration_sec']!,
          _durationSecMeta,
        ),
      );
    }
    if (data.containsKey('rest_sec')) {
      context.handle(
        _restSecMeta,
        restSec.isAcceptableOrUnknown(data['rest_sec']!, _restSecMeta),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WorkoutSetRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WorkoutSetRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      workoutId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}workout_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      ),
      exerciseNameSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_name_snapshot'],
      )!,
      exerciseOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}exercise_order'],
      )!,
      setOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}set_order'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      ),
      weightKg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}weight_kg'],
      ),
      durationSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_sec'],
      ),
      restSec: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_sec'],
      ),
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  $WorkoutSetRecordsTable createAlias(String alias) {
    return $WorkoutSetRecordsTable(attachedDatabase, alias);
  }
}

class WorkoutSetRecord extends DataClass
    implements Insertable<WorkoutSetRecord> {
  final String id;
  final String profileId;
  final String workoutId;
  final String? exerciseId;
  final String exerciseNameSnapshot;
  final int exerciseOrder;
  final int setOrder;
  final int? reps;
  final double? weightKg;
  final int? durationSec;
  final int? restSec;
  final bool isCompleted;
  final String? notes;
  const WorkoutSetRecord({
    required this.id,
    required this.profileId,
    required this.workoutId,
    this.exerciseId,
    required this.exerciseNameSnapshot,
    required this.exerciseOrder,
    required this.setOrder,
    this.reps,
    this.weightKg,
    this.durationSec,
    this.restSec,
    required this.isCompleted,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['workout_id'] = Variable<String>(workoutId);
    if (!nullToAbsent || exerciseId != null) {
      map['exercise_id'] = Variable<String>(exerciseId);
    }
    map['exercise_name_snapshot'] = Variable<String>(exerciseNameSnapshot);
    map['exercise_order'] = Variable<int>(exerciseOrder);
    map['set_order'] = Variable<int>(setOrder);
    if (!nullToAbsent || reps != null) {
      map['reps'] = Variable<int>(reps);
    }
    if (!nullToAbsent || weightKg != null) {
      map['weight_kg'] = Variable<double>(weightKg);
    }
    if (!nullToAbsent || durationSec != null) {
      map['duration_sec'] = Variable<int>(durationSec);
    }
    if (!nullToAbsent || restSec != null) {
      map['rest_sec'] = Variable<int>(restSec);
    }
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  WorkoutSetRecordsCompanion toCompanion(bool nullToAbsent) {
    return WorkoutSetRecordsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      workoutId: Value(workoutId),
      exerciseId: exerciseId == null && nullToAbsent
          ? const Value.absent()
          : Value(exerciseId),
      exerciseNameSnapshot: Value(exerciseNameSnapshot),
      exerciseOrder: Value(exerciseOrder),
      setOrder: Value(setOrder),
      reps: reps == null && nullToAbsent ? const Value.absent() : Value(reps),
      weightKg: weightKg == null && nullToAbsent
          ? const Value.absent()
          : Value(weightKg),
      durationSec: durationSec == null && nullToAbsent
          ? const Value.absent()
          : Value(durationSec),
      restSec: restSec == null && nullToAbsent
          ? const Value.absent()
          : Value(restSec),
      isCompleted: Value(isCompleted),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory WorkoutSetRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WorkoutSetRecord(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      workoutId: serializer.fromJson<String>(json['workoutId']),
      exerciseId: serializer.fromJson<String?>(json['exerciseId']),
      exerciseNameSnapshot: serializer.fromJson<String>(
        json['exerciseNameSnapshot'],
      ),
      exerciseOrder: serializer.fromJson<int>(json['exerciseOrder']),
      setOrder: serializer.fromJson<int>(json['setOrder']),
      reps: serializer.fromJson<int?>(json['reps']),
      weightKg: serializer.fromJson<double?>(json['weightKg']),
      durationSec: serializer.fromJson<int?>(json['durationSec']),
      restSec: serializer.fromJson<int?>(json['restSec']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'workoutId': serializer.toJson<String>(workoutId),
      'exerciseId': serializer.toJson<String?>(exerciseId),
      'exerciseNameSnapshot': serializer.toJson<String>(exerciseNameSnapshot),
      'exerciseOrder': serializer.toJson<int>(exerciseOrder),
      'setOrder': serializer.toJson<int>(setOrder),
      'reps': serializer.toJson<int?>(reps),
      'weightKg': serializer.toJson<double?>(weightKg),
      'durationSec': serializer.toJson<int?>(durationSec),
      'restSec': serializer.toJson<int?>(restSec),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  WorkoutSetRecord copyWith({
    String? id,
    String? profileId,
    String? workoutId,
    Value<String?> exerciseId = const Value.absent(),
    String? exerciseNameSnapshot,
    int? exerciseOrder,
    int? setOrder,
    Value<int?> reps = const Value.absent(),
    Value<double?> weightKg = const Value.absent(),
    Value<int?> durationSec = const Value.absent(),
    Value<int?> restSec = const Value.absent(),
    bool? isCompleted,
    Value<String?> notes = const Value.absent(),
  }) => WorkoutSetRecord(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    workoutId: workoutId ?? this.workoutId,
    exerciseId: exerciseId.present ? exerciseId.value : this.exerciseId,
    exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
    exerciseOrder: exerciseOrder ?? this.exerciseOrder,
    setOrder: setOrder ?? this.setOrder,
    reps: reps.present ? reps.value : this.reps,
    weightKg: weightKg.present ? weightKg.value : this.weightKg,
    durationSec: durationSec.present ? durationSec.value : this.durationSec,
    restSec: restSec.present ? restSec.value : this.restSec,
    isCompleted: isCompleted ?? this.isCompleted,
    notes: notes.present ? notes.value : this.notes,
  );
  WorkoutSetRecord copyWithCompanion(WorkoutSetRecordsCompanion data) {
    return WorkoutSetRecord(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      workoutId: data.workoutId.present ? data.workoutId.value : this.workoutId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      exerciseNameSnapshot: data.exerciseNameSnapshot.present
          ? data.exerciseNameSnapshot.value
          : this.exerciseNameSnapshot,
      exerciseOrder: data.exerciseOrder.present
          ? data.exerciseOrder.value
          : this.exerciseOrder,
      setOrder: data.setOrder.present ? data.setOrder.value : this.setOrder,
      reps: data.reps.present ? data.reps.value : this.reps,
      weightKg: data.weightKg.present ? data.weightKg.value : this.weightKg,
      durationSec: data.durationSec.present
          ? data.durationSec.value
          : this.durationSec,
      restSec: data.restSec.present ? data.restSec.value : this.restSec,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetRecord(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('workoutId: $workoutId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('exerciseOrder: $exerciseOrder, ')
          ..write('setOrder: $setOrder, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('durationSec: $durationSec, ')
          ..write('restSec: $restSec, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    workoutId,
    exerciseId,
    exerciseNameSnapshot,
    exerciseOrder,
    setOrder,
    reps,
    weightKg,
    durationSec,
    restSec,
    isCompleted,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WorkoutSetRecord &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.workoutId == this.workoutId &&
          other.exerciseId == this.exerciseId &&
          other.exerciseNameSnapshot == this.exerciseNameSnapshot &&
          other.exerciseOrder == this.exerciseOrder &&
          other.setOrder == this.setOrder &&
          other.reps == this.reps &&
          other.weightKg == this.weightKg &&
          other.durationSec == this.durationSec &&
          other.restSec == this.restSec &&
          other.isCompleted == this.isCompleted &&
          other.notes == this.notes);
}

class WorkoutSetRecordsCompanion extends UpdateCompanion<WorkoutSetRecord> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> workoutId;
  final Value<String?> exerciseId;
  final Value<String> exerciseNameSnapshot;
  final Value<int> exerciseOrder;
  final Value<int> setOrder;
  final Value<int?> reps;
  final Value<double?> weightKg;
  final Value<int?> durationSec;
  final Value<int?> restSec;
  final Value<bool> isCompleted;
  final Value<String?> notes;
  final Value<int> rowid;
  const WorkoutSetRecordsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.workoutId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.exerciseNameSnapshot = const Value.absent(),
    this.exerciseOrder = const Value.absent(),
    this.setOrder = const Value.absent(),
    this.reps = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.restSec = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WorkoutSetRecordsCompanion.insert({
    required String id,
    required String profileId,
    required String workoutId,
    this.exerciseId = const Value.absent(),
    required String exerciseNameSnapshot,
    this.exerciseOrder = const Value.absent(),
    this.setOrder = const Value.absent(),
    this.reps = const Value.absent(),
    this.weightKg = const Value.absent(),
    this.durationSec = const Value.absent(),
    this.restSec = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       workoutId = Value(workoutId),
       exerciseNameSnapshot = Value(exerciseNameSnapshot);
  static Insertable<WorkoutSetRecord> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? workoutId,
    Expression<String>? exerciseId,
    Expression<String>? exerciseNameSnapshot,
    Expression<int>? exerciseOrder,
    Expression<int>? setOrder,
    Expression<int>? reps,
    Expression<double>? weightKg,
    Expression<int>? durationSec,
    Expression<int>? restSec,
    Expression<bool>? isCompleted,
    Expression<String>? notes,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (workoutId != null) 'workout_id': workoutId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (exerciseNameSnapshot != null)
        'exercise_name_snapshot': exerciseNameSnapshot,
      if (exerciseOrder != null) 'exercise_order': exerciseOrder,
      if (setOrder != null) 'set_order': setOrder,
      if (reps != null) 'reps': reps,
      if (weightKg != null) 'weight_kg': weightKg,
      if (durationSec != null) 'duration_sec': durationSec,
      if (restSec != null) 'rest_sec': restSec,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (notes != null) 'notes': notes,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WorkoutSetRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? workoutId,
    Value<String?>? exerciseId,
    Value<String>? exerciseNameSnapshot,
    Value<int>? exerciseOrder,
    Value<int>? setOrder,
    Value<int?>? reps,
    Value<double?>? weightKg,
    Value<int?>? durationSec,
    Value<int?>? restSec,
    Value<bool>? isCompleted,
    Value<String?>? notes,
    Value<int>? rowid,
  }) {
    return WorkoutSetRecordsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      workoutId: workoutId ?? this.workoutId,
      exerciseId: exerciseId ?? this.exerciseId,
      exerciseNameSnapshot: exerciseNameSnapshot ?? this.exerciseNameSnapshot,
      exerciseOrder: exerciseOrder ?? this.exerciseOrder,
      setOrder: setOrder ?? this.setOrder,
      reps: reps ?? this.reps,
      weightKg: weightKg ?? this.weightKg,
      durationSec: durationSec ?? this.durationSec,
      restSec: restSec ?? this.restSec,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (workoutId.present) {
      map['workout_id'] = Variable<String>(workoutId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (exerciseNameSnapshot.present) {
      map['exercise_name_snapshot'] = Variable<String>(
        exerciseNameSnapshot.value,
      );
    }
    if (exerciseOrder.present) {
      map['exercise_order'] = Variable<int>(exerciseOrder.value);
    }
    if (setOrder.present) {
      map['set_order'] = Variable<int>(setOrder.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (weightKg.present) {
      map['weight_kg'] = Variable<double>(weightKg.value);
    }
    if (durationSec.present) {
      map['duration_sec'] = Variable<int>(durationSec.value);
    }
    if (restSec.present) {
      map['rest_sec'] = Variable<int>(restSec.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WorkoutSetRecordsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('workoutId: $workoutId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('exerciseNameSnapshot: $exerciseNameSnapshot, ')
          ..write('exerciseOrder: $exerciseOrder, ')
          ..write('setOrder: $setOrder, ')
          ..write('reps: $reps, ')
          ..write('weightKg: $weightKg, ')
          ..write('durationSec: $durationSec, ')
          ..write('restSec: $restSec, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SleepRecordsTable extends SleepRecords
    with TableInfo<$SleepRecordsTable, SleepRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateKeyMeta = const VerificationMeta(
    'localDateKey',
  );
  @override
  late final GeneratedColumn<String> localDateKey = GeneratedColumn<String>(
    'local_date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _bedtimeAtMeta = const VerificationMeta(
    'bedtimeAt',
  );
  @override
  late final GeneratedColumn<int> bedtimeAt = GeneratedColumn<int>(
    'bedtime_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _wakeAtMeta = const VerificationMeta('wakeAt');
  @override
  late final GeneratedColumn<int> wakeAt = GeneratedColumn<int>(
    'wake_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _durationMinMeta = const VerificationMeta(
    'durationMin',
  );
  @override
  late final GeneratedColumn<int> durationMin = GeneratedColumn<int>(
    'duration_min',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _sleepQualityMeta = const VerificationMeta(
    'sleepQuality',
  );
  @override
  late final GeneratedColumn<int> sleepQuality = GeneratedColumn<int>(
    'sleep_quality',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _energyLevelMeta = const VerificationMeta(
    'energyLevel',
  );
  @override
  late final GeneratedColumn<int> energyLevel = GeneratedColumn<int>(
    'energy_level',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _recoveryNotesMeta = const VerificationMeta(
    'recoveryNotes',
  );
  @override
  late final GeneratedColumn<String> recoveryNotes = GeneratedColumn<String>(
    'recovery_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDateKey,
    bedtimeAt,
    wakeAt,
    durationMin,
    sleepQuality,
    energyLevel,
    recoveryNotes,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date_key')) {
      context.handle(
        _localDateKeyMeta,
        localDateKey.isAcceptableOrUnknown(
          data['local_date_key']!,
          _localDateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateKeyMeta);
    }
    if (data.containsKey('bedtime_at')) {
      context.handle(
        _bedtimeAtMeta,
        bedtimeAt.isAcceptableOrUnknown(data['bedtime_at']!, _bedtimeAtMeta),
      );
    }
    if (data.containsKey('wake_at')) {
      context.handle(
        _wakeAtMeta,
        wakeAt.isAcceptableOrUnknown(data['wake_at']!, _wakeAtMeta),
      );
    }
    if (data.containsKey('duration_min')) {
      context.handle(
        _durationMinMeta,
        durationMin.isAcceptableOrUnknown(
          data['duration_min']!,
          _durationMinMeta,
        ),
      );
    }
    if (data.containsKey('sleep_quality')) {
      context.handle(
        _sleepQualityMeta,
        sleepQuality.isAcceptableOrUnknown(
          data['sleep_quality']!,
          _sleepQualityMeta,
        ),
      );
    }
    if (data.containsKey('energy_level')) {
      context.handle(
        _energyLevelMeta,
        energyLevel.isAcceptableOrUnknown(
          data['energy_level']!,
          _energyLevelMeta,
        ),
      );
    }
    if (data.containsKey('recovery_notes')) {
      context.handle(
        _recoveryNotesMeta,
        recoveryNotes.isAcceptableOrUnknown(
          data['recovery_notes']!,
          _recoveryNotesMeta,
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
  SleepRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_key'],
      )!,
      bedtimeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}bedtime_at'],
      ),
      wakeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}wake_at'],
      ),
      durationMin: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}duration_min'],
      ),
      sleepQuality: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sleep_quality'],
      ),
      energyLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}energy_level'],
      ),
      recoveryNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recovery_notes'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SleepRecordsTable createAlias(String alias) {
    return $SleepRecordsTable(attachedDatabase, alias);
  }
}

class SleepRecord extends DataClass implements Insertable<SleepRecord> {
  final String id;
  final String profileId;
  final String localDateKey;
  final int? bedtimeAt;
  final int? wakeAt;
  final int? durationMin;
  final int? sleepQuality;
  final int? energyLevel;
  final String? recoveryNotes;
  final int createdAt;
  final int updatedAt;
  const SleepRecord({
    required this.id,
    required this.profileId,
    required this.localDateKey,
    this.bedtimeAt,
    this.wakeAt,
    this.durationMin,
    this.sleepQuality,
    this.energyLevel,
    this.recoveryNotes,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date_key'] = Variable<String>(localDateKey);
    if (!nullToAbsent || bedtimeAt != null) {
      map['bedtime_at'] = Variable<int>(bedtimeAt);
    }
    if (!nullToAbsent || wakeAt != null) {
      map['wake_at'] = Variable<int>(wakeAt);
    }
    if (!nullToAbsent || durationMin != null) {
      map['duration_min'] = Variable<int>(durationMin);
    }
    if (!nullToAbsent || sleepQuality != null) {
      map['sleep_quality'] = Variable<int>(sleepQuality);
    }
    if (!nullToAbsent || energyLevel != null) {
      map['energy_level'] = Variable<int>(energyLevel);
    }
    if (!nullToAbsent || recoveryNotes != null) {
      map['recovery_notes'] = Variable<String>(recoveryNotes);
    }
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  SleepRecordsCompanion toCompanion(bool nullToAbsent) {
    return SleepRecordsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDateKey: Value(localDateKey),
      bedtimeAt: bedtimeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(bedtimeAt),
      wakeAt: wakeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(wakeAt),
      durationMin: durationMin == null && nullToAbsent
          ? const Value.absent()
          : Value(durationMin),
      sleepQuality: sleepQuality == null && nullToAbsent
          ? const Value.absent()
          : Value(sleepQuality),
      energyLevel: energyLevel == null && nullToAbsent
          ? const Value.absent()
          : Value(energyLevel),
      recoveryNotes: recoveryNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(recoveryNotes),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory SleepRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepRecord(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDateKey: serializer.fromJson<String>(json['localDateKey']),
      bedtimeAt: serializer.fromJson<int?>(json['bedtimeAt']),
      wakeAt: serializer.fromJson<int?>(json['wakeAt']),
      durationMin: serializer.fromJson<int?>(json['durationMin']),
      sleepQuality: serializer.fromJson<int?>(json['sleepQuality']),
      energyLevel: serializer.fromJson<int?>(json['energyLevel']),
      recoveryNotes: serializer.fromJson<String?>(json['recoveryNotes']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDateKey': serializer.toJson<String>(localDateKey),
      'bedtimeAt': serializer.toJson<int?>(bedtimeAt),
      'wakeAt': serializer.toJson<int?>(wakeAt),
      'durationMin': serializer.toJson<int?>(durationMin),
      'sleepQuality': serializer.toJson<int?>(sleepQuality),
      'energyLevel': serializer.toJson<int?>(energyLevel),
      'recoveryNotes': serializer.toJson<String?>(recoveryNotes),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  SleepRecord copyWith({
    String? id,
    String? profileId,
    String? localDateKey,
    Value<int?> bedtimeAt = const Value.absent(),
    Value<int?> wakeAt = const Value.absent(),
    Value<int?> durationMin = const Value.absent(),
    Value<int?> sleepQuality = const Value.absent(),
    Value<int?> energyLevel = const Value.absent(),
    Value<String?> recoveryNotes = const Value.absent(),
    int? createdAt,
    int? updatedAt,
  }) => SleepRecord(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDateKey: localDateKey ?? this.localDateKey,
    bedtimeAt: bedtimeAt.present ? bedtimeAt.value : this.bedtimeAt,
    wakeAt: wakeAt.present ? wakeAt.value : this.wakeAt,
    durationMin: durationMin.present ? durationMin.value : this.durationMin,
    sleepQuality: sleepQuality.present ? sleepQuality.value : this.sleepQuality,
    energyLevel: energyLevel.present ? energyLevel.value : this.energyLevel,
    recoveryNotes: recoveryNotes.present
        ? recoveryNotes.value
        : this.recoveryNotes,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SleepRecord copyWithCompanion(SleepRecordsCompanion data) {
    return SleepRecord(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDateKey: data.localDateKey.present
          ? data.localDateKey.value
          : this.localDateKey,
      bedtimeAt: data.bedtimeAt.present ? data.bedtimeAt.value : this.bedtimeAt,
      wakeAt: data.wakeAt.present ? data.wakeAt.value : this.wakeAt,
      durationMin: data.durationMin.present
          ? data.durationMin.value
          : this.durationMin,
      sleepQuality: data.sleepQuality.present
          ? data.sleepQuality.value
          : this.sleepQuality,
      energyLevel: data.energyLevel.present
          ? data.energyLevel.value
          : this.energyLevel,
      recoveryNotes: data.recoveryNotes.present
          ? data.recoveryNotes.value
          : this.recoveryNotes,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepRecord(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('bedtimeAt: $bedtimeAt, ')
          ..write('wakeAt: $wakeAt, ')
          ..write('durationMin: $durationMin, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('energyLevel: $energyLevel, ')
          ..write('recoveryNotes: $recoveryNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDateKey,
    bedtimeAt,
    wakeAt,
    durationMin,
    sleepQuality,
    energyLevel,
    recoveryNotes,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepRecord &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDateKey == this.localDateKey &&
          other.bedtimeAt == this.bedtimeAt &&
          other.wakeAt == this.wakeAt &&
          other.durationMin == this.durationMin &&
          other.sleepQuality == this.sleepQuality &&
          other.energyLevel == this.energyLevel &&
          other.recoveryNotes == this.recoveryNotes &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class SleepRecordsCompanion extends UpdateCompanion<SleepRecord> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDateKey;
  final Value<int?> bedtimeAt;
  final Value<int?> wakeAt;
  final Value<int?> durationMin;
  final Value<int?> sleepQuality;
  final Value<int?> energyLevel;
  final Value<String?> recoveryNotes;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const SleepRecordsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDateKey = const Value.absent(),
    this.bedtimeAt = const Value.absent(),
    this.wakeAt = const Value.absent(),
    this.durationMin = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.energyLevel = const Value.absent(),
    this.recoveryNotes = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SleepRecordsCompanion.insert({
    required String id,
    required String profileId,
    required String localDateKey,
    this.bedtimeAt = const Value.absent(),
    this.wakeAt = const Value.absent(),
    this.durationMin = const Value.absent(),
    this.sleepQuality = const Value.absent(),
    this.energyLevel = const Value.absent(),
    this.recoveryNotes = const Value.absent(),
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDateKey = Value(localDateKey),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<SleepRecord> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDateKey,
    Expression<int>? bedtimeAt,
    Expression<int>? wakeAt,
    Expression<int>? durationMin,
    Expression<int>? sleepQuality,
    Expression<int>? energyLevel,
    Expression<String>? recoveryNotes,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDateKey != null) 'local_date_key': localDateKey,
      if (bedtimeAt != null) 'bedtime_at': bedtimeAt,
      if (wakeAt != null) 'wake_at': wakeAt,
      if (durationMin != null) 'duration_min': durationMin,
      if (sleepQuality != null) 'sleep_quality': sleepQuality,
      if (energyLevel != null) 'energy_level': energyLevel,
      if (recoveryNotes != null) 'recovery_notes': recoveryNotes,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SleepRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDateKey,
    Value<int?>? bedtimeAt,
    Value<int?>? wakeAt,
    Value<int?>? durationMin,
    Value<int?>? sleepQuality,
    Value<int?>? energyLevel,
    Value<String?>? recoveryNotes,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return SleepRecordsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDateKey: localDateKey ?? this.localDateKey,
      bedtimeAt: bedtimeAt ?? this.bedtimeAt,
      wakeAt: wakeAt ?? this.wakeAt,
      durationMin: durationMin ?? this.durationMin,
      sleepQuality: sleepQuality ?? this.sleepQuality,
      energyLevel: energyLevel ?? this.energyLevel,
      recoveryNotes: recoveryNotes ?? this.recoveryNotes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDateKey.present) {
      map['local_date_key'] = Variable<String>(localDateKey.value);
    }
    if (bedtimeAt.present) {
      map['bedtime_at'] = Variable<int>(bedtimeAt.value);
    }
    if (wakeAt.present) {
      map['wake_at'] = Variable<int>(wakeAt.value);
    }
    if (durationMin.present) {
      map['duration_min'] = Variable<int>(durationMin.value);
    }
    if (sleepQuality.present) {
      map['sleep_quality'] = Variable<int>(sleepQuality.value);
    }
    if (energyLevel.present) {
      map['energy_level'] = Variable<int>(energyLevel.value);
    }
    if (recoveryNotes.present) {
      map['recovery_notes'] = Variable<String>(recoveryNotes.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepRecordsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('bedtimeAt: $bedtimeAt, ')
          ..write('wakeAt: $wakeAt, ')
          ..write('durationMin: $durationMin, ')
          ..write('sleepQuality: $sleepQuality, ')
          ..write('energyLevel: $energyLevel, ')
          ..write('recoveryNotes: $recoveryNotes, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReflectionRecordsTable extends ReflectionRecords
    with TableInfo<$ReflectionRecordsTable, ReflectionRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReflectionRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateKeyMeta = const VerificationMeta(
    'localDateKey',
  );
  @override
  late final GeneratedColumn<String> localDateKey = GeneratedColumn<String>(
    'local_date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _promptKeyMeta = const VerificationMeta(
    'promptKey',
  );
  @override
  late final GeneratedColumn<String> promptKey = GeneratedColumn<String>(
    'prompt_key',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _promptTextMeta = const VerificationMeta(
    'promptText',
  );
  @override
  late final GeneratedColumn<String> promptText = GeneratedColumn<String>(
    'prompt_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _answerTextMeta = const VerificationMeta(
    'answerText',
  );
  @override
  late final GeneratedColumn<String> answerText = GeneratedColumn<String>(
    'answer_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<int> createdAt = GeneratedColumn<int>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDateKey,
    promptKey,
    promptText,
    answerText,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reflection_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReflectionRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date_key')) {
      context.handle(
        _localDateKeyMeta,
        localDateKey.isAcceptableOrUnknown(
          data['local_date_key']!,
          _localDateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateKeyMeta);
    }
    if (data.containsKey('prompt_key')) {
      context.handle(
        _promptKeyMeta,
        promptKey.isAcceptableOrUnknown(data['prompt_key']!, _promptKeyMeta),
      );
    }
    if (data.containsKey('prompt_text')) {
      context.handle(
        _promptTextMeta,
        promptText.isAcceptableOrUnknown(data['prompt_text']!, _promptTextMeta),
      );
    }
    if (data.containsKey('answer_text')) {
      context.handle(
        _answerTextMeta,
        answerText.isAcceptableOrUnknown(data['answer_text']!, _answerTextMeta),
      );
    } else if (isInserting) {
      context.missing(_answerTextMeta);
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
  ReflectionRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReflectionRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_key'],
      )!,
      promptKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_key'],
      ),
      promptText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}prompt_text'],
      ),
      answerText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer_text'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ReflectionRecordsTable createAlias(String alias) {
    return $ReflectionRecordsTable(attachedDatabase, alias);
  }
}

class ReflectionRecord extends DataClass
    implements Insertable<ReflectionRecord> {
  final String id;
  final String profileId;
  final String localDateKey;
  final String? promptKey;
  final String? promptText;
  final String answerText;
  final int createdAt;
  final int updatedAt;
  const ReflectionRecord({
    required this.id,
    required this.profileId,
    required this.localDateKey,
    this.promptKey,
    this.promptText,
    required this.answerText,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date_key'] = Variable<String>(localDateKey);
    if (!nullToAbsent || promptKey != null) {
      map['prompt_key'] = Variable<String>(promptKey);
    }
    if (!nullToAbsent || promptText != null) {
      map['prompt_text'] = Variable<String>(promptText);
    }
    map['answer_text'] = Variable<String>(answerText);
    map['created_at'] = Variable<int>(createdAt);
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ReflectionRecordsCompanion toCompanion(bool nullToAbsent) {
    return ReflectionRecordsCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDateKey: Value(localDateKey),
      promptKey: promptKey == null && nullToAbsent
          ? const Value.absent()
          : Value(promptKey),
      promptText: promptText == null && nullToAbsent
          ? const Value.absent()
          : Value(promptText),
      answerText: Value(answerText),
      createdAt: Value(createdAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ReflectionRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReflectionRecord(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDateKey: serializer.fromJson<String>(json['localDateKey']),
      promptKey: serializer.fromJson<String?>(json['promptKey']),
      promptText: serializer.fromJson<String?>(json['promptText']),
      answerText: serializer.fromJson<String>(json['answerText']),
      createdAt: serializer.fromJson<int>(json['createdAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDateKey': serializer.toJson<String>(localDateKey),
      'promptKey': serializer.toJson<String?>(promptKey),
      'promptText': serializer.toJson<String?>(promptText),
      'answerText': serializer.toJson<String>(answerText),
      'createdAt': serializer.toJson<int>(createdAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ReflectionRecord copyWith({
    String? id,
    String? profileId,
    String? localDateKey,
    Value<String?> promptKey = const Value.absent(),
    Value<String?> promptText = const Value.absent(),
    String? answerText,
    int? createdAt,
    int? updatedAt,
  }) => ReflectionRecord(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDateKey: localDateKey ?? this.localDateKey,
    promptKey: promptKey.present ? promptKey.value : this.promptKey,
    promptText: promptText.present ? promptText.value : this.promptText,
    answerText: answerText ?? this.answerText,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ReflectionRecord copyWithCompanion(ReflectionRecordsCompanion data) {
    return ReflectionRecord(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDateKey: data.localDateKey.present
          ? data.localDateKey.value
          : this.localDateKey,
      promptKey: data.promptKey.present ? data.promptKey.value : this.promptKey,
      promptText: data.promptText.present
          ? data.promptText.value
          : this.promptText,
      answerText: data.answerText.present
          ? data.answerText.value
          : this.answerText,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReflectionRecord(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('promptKey: $promptKey, ')
          ..write('promptText: $promptText, ')
          ..write('answerText: $answerText, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDateKey,
    promptKey,
    promptText,
    answerText,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReflectionRecord &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDateKey == this.localDateKey &&
          other.promptKey == this.promptKey &&
          other.promptText == this.promptText &&
          other.answerText == this.answerText &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class ReflectionRecordsCompanion extends UpdateCompanion<ReflectionRecord> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDateKey;
  final Value<String?> promptKey;
  final Value<String?> promptText;
  final Value<String> answerText;
  final Value<int> createdAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ReflectionRecordsCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDateKey = const Value.absent(),
    this.promptKey = const Value.absent(),
    this.promptText = const Value.absent(),
    this.answerText = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReflectionRecordsCompanion.insert({
    required String id,
    required String profileId,
    required String localDateKey,
    this.promptKey = const Value.absent(),
    this.promptText = const Value.absent(),
    required String answerText,
    required int createdAt,
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDateKey = Value(localDateKey),
       answerText = Value(answerText),
       createdAt = Value(createdAt),
       updatedAt = Value(updatedAt);
  static Insertable<ReflectionRecord> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDateKey,
    Expression<String>? promptKey,
    Expression<String>? promptText,
    Expression<String>? answerText,
    Expression<int>? createdAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDateKey != null) 'local_date_key': localDateKey,
      if (promptKey != null) 'prompt_key': promptKey,
      if (promptText != null) 'prompt_text': promptText,
      if (answerText != null) 'answer_text': answerText,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReflectionRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDateKey,
    Value<String?>? promptKey,
    Value<String?>? promptText,
    Value<String>? answerText,
    Value<int>? createdAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ReflectionRecordsCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDateKey: localDateKey ?? this.localDateKey,
      promptKey: promptKey ?? this.promptKey,
      promptText: promptText ?? this.promptText,
      answerText: answerText ?? this.answerText,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDateKey.present) {
      map['local_date_key'] = Variable<String>(localDateKey.value);
    }
    if (promptKey.present) {
      map['prompt_key'] = Variable<String>(promptKey.value);
    }
    if (promptText.present) {
      map['prompt_text'] = Variable<String>(promptText.value);
    }
    if (answerText.present) {
      map['answer_text'] = Variable<String>(answerText.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<int>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReflectionRecordsCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('promptKey: $promptKey, ')
          ..write('promptText: $promptText, ')
          ..write('answerText: $answerText, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $AchievementDefinitionsTable extends AchievementDefinitions
    with TableInfo<$AchievementDefinitionsTable, AchievementDefinition> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AchievementDefinitionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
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
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryMeta = const VerificationMeta(
    'category',
  );
  @override
  late final GeneratedColumn<String> category = GeneratedColumn<String>(
    'category',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetValueMeta = const VerificationMeta(
    'targetValue',
  );
  @override
  late final GeneratedColumn<int> targetValue = GeneratedColumn<int>(
    'target_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isSeedMeta = const VerificationMeta('isSeed');
  @override
  late final GeneratedColumn<bool> isSeed = GeneratedColumn<bool>(
    'is_seed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_seed" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    title,
    description,
    category,
    targetValue,
    isSeed,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'achievement_definitions';
  @override
  VerificationContext validateIntegrity(
    Insertable<AchievementDefinition> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('category')) {
      context.handle(
        _categoryMeta,
        category.isAcceptableOrUnknown(data['category']!, _categoryMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryMeta);
    }
    if (data.containsKey('target_value')) {
      context.handle(
        _targetValueMeta,
        targetValue.isAcceptableOrUnknown(
          data['target_value']!,
          _targetValueMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetValueMeta);
    }
    if (data.containsKey('is_seed')) {
      context.handle(
        _isSeedMeta,
        isSeed.isAcceptableOrUnknown(data['is_seed']!, _isSeedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  AchievementDefinition map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AchievementDefinition(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      )!,
      category: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}category'],
      )!,
      targetValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}target_value'],
      )!,
      isSeed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_seed'],
      )!,
    );
  }

  @override
  $AchievementDefinitionsTable createAlias(String alias) {
    return $AchievementDefinitionsTable(attachedDatabase, alias);
  }
}

class AchievementDefinition extends DataClass
    implements Insertable<AchievementDefinition> {
  final String id;
  final String title;
  final String description;
  final String category;
  final int targetValue;
  final bool isSeed;
  const AchievementDefinition({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.targetValue,
    required this.isSeed,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['description'] = Variable<String>(description);
    map['category'] = Variable<String>(category);
    map['target_value'] = Variable<int>(targetValue);
    map['is_seed'] = Variable<bool>(isSeed);
    return map;
  }

  AchievementDefinitionsCompanion toCompanion(bool nullToAbsent) {
    return AchievementDefinitionsCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      category: Value(category),
      targetValue: Value(targetValue),
      isSeed: Value(isSeed),
    );
  }

  factory AchievementDefinition.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AchievementDefinition(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      description: serializer.fromJson<String>(json['description']),
      category: serializer.fromJson<String>(json['category']),
      targetValue: serializer.fromJson<int>(json['targetValue']),
      isSeed: serializer.fromJson<bool>(json['isSeed']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'description': serializer.toJson<String>(description),
      'category': serializer.toJson<String>(category),
      'targetValue': serializer.toJson<int>(targetValue),
      'isSeed': serializer.toJson<bool>(isSeed),
    };
  }

  AchievementDefinition copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    int? targetValue,
    bool? isSeed,
  }) => AchievementDefinition(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    category: category ?? this.category,
    targetValue: targetValue ?? this.targetValue,
    isSeed: isSeed ?? this.isSeed,
  );
  AchievementDefinition copyWithCompanion(
    AchievementDefinitionsCompanion data,
  ) {
    return AchievementDefinition(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      description: data.description.present
          ? data.description.value
          : this.description,
      category: data.category.present ? data.category.value : this.category,
      targetValue: data.targetValue.present
          ? data.targetValue.value
          : this.targetValue,
      isSeed: data.isSeed.present ? data.isSeed.value : this.isSeed,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AchievementDefinition(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('targetValue: $targetValue, ')
          ..write('isSeed: $isSeed')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, title, description, category, targetValue, isSeed);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AchievementDefinition &&
          other.id == this.id &&
          other.title == this.title &&
          other.description == this.description &&
          other.category == this.category &&
          other.targetValue == this.targetValue &&
          other.isSeed == this.isSeed);
}

class AchievementDefinitionsCompanion
    extends UpdateCompanion<AchievementDefinition> {
  final Value<String> id;
  final Value<String> title;
  final Value<String> description;
  final Value<String> category;
  final Value<int> targetValue;
  final Value<bool> isSeed;
  final Value<int> rowid;
  const AchievementDefinitionsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.description = const Value.absent(),
    this.category = const Value.absent(),
    this.targetValue = const Value.absent(),
    this.isSeed = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AchievementDefinitionsCompanion.insert({
    required String id,
    required String title,
    required String description,
    required String category,
    required int targetValue,
    this.isSeed = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title),
       description = Value(description),
       category = Value(category),
       targetValue = Value(targetValue);
  static Insertable<AchievementDefinition> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<String>? description,
    Expression<String>? category,
    Expression<int>? targetValue,
    Expression<bool>? isSeed,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (description != null) 'description': description,
      if (category != null) 'category': category,
      if (targetValue != null) 'target_value': targetValue,
      if (isSeed != null) 'is_seed': isSeed,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AchievementDefinitionsCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<String>? description,
    Value<String>? category,
    Value<int>? targetValue,
    Value<bool>? isSeed,
    Value<int>? rowid,
  }) {
    return AchievementDefinitionsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      targetValue: targetValue ?? this.targetValue,
      isSeed: isSeed ?? this.isSeed,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (category.present) {
      map['category'] = Variable<String>(category.value);
    }
    if (targetValue.present) {
      map['target_value'] = Variable<int>(targetValue.value);
    }
    if (isSeed.present) {
      map['is_seed'] = Variable<bool>(isSeed.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AchievementDefinitionsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('description: $description, ')
          ..write('category: $category, ')
          ..write('targetValue: $targetValue, ')
          ..write('isSeed: $isSeed, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProfileAchievementsTable extends ProfileAchievements
    with TableInfo<$ProfileAchievementsTable, ProfileAchievement> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProfileAchievementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _achievementIdMeta = const VerificationMeta(
    'achievementId',
  );
  @override
  late final GeneratedColumn<String> achievementId = GeneratedColumn<String>(
    'achievement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES achievement_definitions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _progressValueMeta = const VerificationMeta(
    'progressValue',
  );
  @override
  late final GeneratedColumn<int> progressValue = GeneratedColumn<int>(
    'progress_value',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isUnlockedMeta = const VerificationMeta(
    'isUnlocked',
  );
  @override
  late final GeneratedColumn<bool> isUnlocked = GeneratedColumn<bool>(
    'is_unlocked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_unlocked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _unlockedAtMeta = const VerificationMeta(
    'unlockedAt',
  );
  @override
  late final GeneratedColumn<int> unlockedAt = GeneratedColumn<int>(
    'unlocked_at',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    profileId,
    achievementId,
    progressValue,
    isUnlocked,
    unlockedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'profile_achievements';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProfileAchievement> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('achievement_id')) {
      context.handle(
        _achievementIdMeta,
        achievementId.isAcceptableOrUnknown(
          data['achievement_id']!,
          _achievementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_achievementIdMeta);
    }
    if (data.containsKey('progress_value')) {
      context.handle(
        _progressValueMeta,
        progressValue.isAcceptableOrUnknown(
          data['progress_value']!,
          _progressValueMeta,
        ),
      );
    }
    if (data.containsKey('is_unlocked')) {
      context.handle(
        _isUnlockedMeta,
        isUnlocked.isAcceptableOrUnknown(data['is_unlocked']!, _isUnlockedMeta),
      );
    }
    if (data.containsKey('unlocked_at')) {
      context.handle(
        _unlockedAtMeta,
        unlockedAt.isAcceptableOrUnknown(data['unlocked_at']!, _unlockedAtMeta),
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
  Set<GeneratedColumn> get $primaryKey => {profileId, achievementId};
  @override
  ProfileAchievement map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProfileAchievement(
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      achievementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}achievement_id'],
      )!,
      progressValue: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}progress_value'],
      )!,
      isUnlocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_unlocked'],
      )!,
      unlockedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unlocked_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProfileAchievementsTable createAlias(String alias) {
    return $ProfileAchievementsTable(attachedDatabase, alias);
  }
}

class ProfileAchievement extends DataClass
    implements Insertable<ProfileAchievement> {
  final String profileId;
  final String achievementId;
  final int progressValue;
  final bool isUnlocked;
  final int? unlockedAt;
  final int updatedAt;
  const ProfileAchievement({
    required this.profileId,
    required this.achievementId,
    required this.progressValue,
    required this.isUnlocked,
    this.unlockedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['profile_id'] = Variable<String>(profileId);
    map['achievement_id'] = Variable<String>(achievementId);
    map['progress_value'] = Variable<int>(progressValue);
    map['is_unlocked'] = Variable<bool>(isUnlocked);
    if (!nullToAbsent || unlockedAt != null) {
      map['unlocked_at'] = Variable<int>(unlockedAt);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  ProfileAchievementsCompanion toCompanion(bool nullToAbsent) {
    return ProfileAchievementsCompanion(
      profileId: Value(profileId),
      achievementId: Value(achievementId),
      progressValue: Value(progressValue),
      isUnlocked: Value(isUnlocked),
      unlockedAt: unlockedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(unlockedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProfileAchievement.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProfileAchievement(
      profileId: serializer.fromJson<String>(json['profileId']),
      achievementId: serializer.fromJson<String>(json['achievementId']),
      progressValue: serializer.fromJson<int>(json['progressValue']),
      isUnlocked: serializer.fromJson<bool>(json['isUnlocked']),
      unlockedAt: serializer.fromJson<int?>(json['unlockedAt']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'profileId': serializer.toJson<String>(profileId),
      'achievementId': serializer.toJson<String>(achievementId),
      'progressValue': serializer.toJson<int>(progressValue),
      'isUnlocked': serializer.toJson<bool>(isUnlocked),
      'unlockedAt': serializer.toJson<int?>(unlockedAt),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  ProfileAchievement copyWith({
    String? profileId,
    String? achievementId,
    int? progressValue,
    bool? isUnlocked,
    Value<int?> unlockedAt = const Value.absent(),
    int? updatedAt,
  }) => ProfileAchievement(
    profileId: profileId ?? this.profileId,
    achievementId: achievementId ?? this.achievementId,
    progressValue: progressValue ?? this.progressValue,
    isUnlocked: isUnlocked ?? this.isUnlocked,
    unlockedAt: unlockedAt.present ? unlockedAt.value : this.unlockedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProfileAchievement copyWithCompanion(ProfileAchievementsCompanion data) {
    return ProfileAchievement(
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      achievementId: data.achievementId.present
          ? data.achievementId.value
          : this.achievementId,
      progressValue: data.progressValue.present
          ? data.progressValue.value
          : this.progressValue,
      isUnlocked: data.isUnlocked.present
          ? data.isUnlocked.value
          : this.isUnlocked,
      unlockedAt: data.unlockedAt.present
          ? data.unlockedAt.value
          : this.unlockedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProfileAchievement(')
          ..write('profileId: $profileId, ')
          ..write('achievementId: $achievementId, ')
          ..write('progressValue: $progressValue, ')
          ..write('isUnlocked: $isUnlocked, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    profileId,
    achievementId,
    progressValue,
    isUnlocked,
    unlockedAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProfileAchievement &&
          other.profileId == this.profileId &&
          other.achievementId == this.achievementId &&
          other.progressValue == this.progressValue &&
          other.isUnlocked == this.isUnlocked &&
          other.unlockedAt == this.unlockedAt &&
          other.updatedAt == this.updatedAt);
}

class ProfileAchievementsCompanion extends UpdateCompanion<ProfileAchievement> {
  final Value<String> profileId;
  final Value<String> achievementId;
  final Value<int> progressValue;
  final Value<bool> isUnlocked;
  final Value<int?> unlockedAt;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const ProfileAchievementsCompanion({
    this.profileId = const Value.absent(),
    this.achievementId = const Value.absent(),
    this.progressValue = const Value.absent(),
    this.isUnlocked = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProfileAchievementsCompanion.insert({
    required String profileId,
    required String achievementId,
    this.progressValue = const Value.absent(),
    this.isUnlocked = const Value.absent(),
    this.unlockedAt = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : profileId = Value(profileId),
       achievementId = Value(achievementId),
       updatedAt = Value(updatedAt);
  static Insertable<ProfileAchievement> custom({
    Expression<String>? profileId,
    Expression<String>? achievementId,
    Expression<int>? progressValue,
    Expression<bool>? isUnlocked,
    Expression<int>? unlockedAt,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (profileId != null) 'profile_id': profileId,
      if (achievementId != null) 'achievement_id': achievementId,
      if (progressValue != null) 'progress_value': progressValue,
      if (isUnlocked != null) 'is_unlocked': isUnlocked,
      if (unlockedAt != null) 'unlocked_at': unlockedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProfileAchievementsCompanion copyWith({
    Value<String>? profileId,
    Value<String>? achievementId,
    Value<int>? progressValue,
    Value<bool>? isUnlocked,
    Value<int?>? unlockedAt,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProfileAchievementsCompanion(
      profileId: profileId ?? this.profileId,
      achievementId: achievementId ?? this.achievementId,
      progressValue: progressValue ?? this.progressValue,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (achievementId.present) {
      map['achievement_id'] = Variable<String>(achievementId.value);
    }
    if (progressValue.present) {
      map['progress_value'] = Variable<int>(progressValue.value);
    }
    if (isUnlocked.present) {
      map['is_unlocked'] = Variable<bool>(isUnlocked.value);
    }
    if (unlockedAt.present) {
      map['unlocked_at'] = Variable<int>(unlockedAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProfileAchievementsCompanion(')
          ..write('profileId: $profileId, ')
          ..write('achievementId: $achievementId, ')
          ..write('progressValue: $progressValue, ')
          ..write('isUnlocked: $isUnlocked, ')
          ..write('unlockedAt: $unlockedAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DisciplineCalendarEntriesTable extends DisciplineCalendarEntries
    with TableInfo<$DisciplineCalendarEntriesTable, DisciplineCalendarEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DisciplineCalendarEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _profileIdMeta = const VerificationMeta(
    'profileId',
  );
  @override
  late final GeneratedColumn<String> profileId = GeneratedColumn<String>(
    'profile_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES profiles (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _localDateKeyMeta = const VerificationMeta(
    'localDateKey',
  );
  @override
  late final GeneratedColumn<String> localDateKey = GeneratedColumn<String>(
    'local_date_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _activityTypeMeta = const VerificationMeta(
    'activityType',
  );
  @override
  late final GeneratedColumn<String> activityType = GeneratedColumn<String>(
    'activity_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isRestDayMeta = const VerificationMeta(
    'isRestDay',
  );
  @override
  late final GeneratedColumn<bool> isRestDay = GeneratedColumn<bool>(
    'is_rest_day',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_rest_day" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isCompletedMeta = const VerificationMeta(
    'isCompleted',
  );
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
    'is_completed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_completed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<int> updatedAt = GeneratedColumn<int>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    profileId,
    localDateKey,
    activityType,
    isRestDay,
    isCompleted,
    notes,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'discipline_calendar_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<DisciplineCalendarEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('profile_id')) {
      context.handle(
        _profileIdMeta,
        profileId.isAcceptableOrUnknown(data['profile_id']!, _profileIdMeta),
      );
    } else if (isInserting) {
      context.missing(_profileIdMeta);
    }
    if (data.containsKey('local_date_key')) {
      context.handle(
        _localDateKeyMeta,
        localDateKey.isAcceptableOrUnknown(
          data['local_date_key']!,
          _localDateKeyMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_localDateKeyMeta);
    }
    if (data.containsKey('activity_type')) {
      context.handle(
        _activityTypeMeta,
        activityType.isAcceptableOrUnknown(
          data['activity_type']!,
          _activityTypeMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_activityTypeMeta);
    }
    if (data.containsKey('is_rest_day')) {
      context.handle(
        _isRestDayMeta,
        isRestDay.isAcceptableOrUnknown(data['is_rest_day']!, _isRestDayMeta),
      );
    }
    if (data.containsKey('is_completed')) {
      context.handle(
        _isCompletedMeta,
        isCompleted.isAcceptableOrUnknown(
          data['is_completed']!,
          _isCompletedMeta,
        ),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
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
  DisciplineCalendarEntry map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DisciplineCalendarEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      profileId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}profile_id'],
      )!,
      localDateKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date_key'],
      )!,
      activityType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}activity_type'],
      )!,
      isRestDay: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_rest_day'],
      )!,
      isCompleted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_completed'],
      )!,
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $DisciplineCalendarEntriesTable createAlias(String alias) {
    return $DisciplineCalendarEntriesTable(attachedDatabase, alias);
  }
}

class DisciplineCalendarEntry extends DataClass
    implements Insertable<DisciplineCalendarEntry> {
  final String id;
  final String profileId;
  final String localDateKey;
  final String activityType;
  final bool isRestDay;
  final bool isCompleted;
  final String? notes;
  final int updatedAt;
  const DisciplineCalendarEntry({
    required this.id,
    required this.profileId,
    required this.localDateKey,
    required this.activityType,
    required this.isRestDay,
    required this.isCompleted,
    this.notes,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['profile_id'] = Variable<String>(profileId);
    map['local_date_key'] = Variable<String>(localDateKey);
    map['activity_type'] = Variable<String>(activityType);
    map['is_rest_day'] = Variable<bool>(isRestDay);
    map['is_completed'] = Variable<bool>(isCompleted);
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    map['updated_at'] = Variable<int>(updatedAt);
    return map;
  }

  DisciplineCalendarEntriesCompanion toCompanion(bool nullToAbsent) {
    return DisciplineCalendarEntriesCompanion(
      id: Value(id),
      profileId: Value(profileId),
      localDateKey: Value(localDateKey),
      activityType: Value(activityType),
      isRestDay: Value(isRestDay),
      isCompleted: Value(isCompleted),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
      updatedAt: Value(updatedAt),
    );
  }

  factory DisciplineCalendarEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DisciplineCalendarEntry(
      id: serializer.fromJson<String>(json['id']),
      profileId: serializer.fromJson<String>(json['profileId']),
      localDateKey: serializer.fromJson<String>(json['localDateKey']),
      activityType: serializer.fromJson<String>(json['activityType']),
      isRestDay: serializer.fromJson<bool>(json['isRestDay']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      notes: serializer.fromJson<String?>(json['notes']),
      updatedAt: serializer.fromJson<int>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'profileId': serializer.toJson<String>(profileId),
      'localDateKey': serializer.toJson<String>(localDateKey),
      'activityType': serializer.toJson<String>(activityType),
      'isRestDay': serializer.toJson<bool>(isRestDay),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'notes': serializer.toJson<String?>(notes),
      'updatedAt': serializer.toJson<int>(updatedAt),
    };
  }

  DisciplineCalendarEntry copyWith({
    String? id,
    String? profileId,
    String? localDateKey,
    String? activityType,
    bool? isRestDay,
    bool? isCompleted,
    Value<String?> notes = const Value.absent(),
    int? updatedAt,
  }) => DisciplineCalendarEntry(
    id: id ?? this.id,
    profileId: profileId ?? this.profileId,
    localDateKey: localDateKey ?? this.localDateKey,
    activityType: activityType ?? this.activityType,
    isRestDay: isRestDay ?? this.isRestDay,
    isCompleted: isCompleted ?? this.isCompleted,
    notes: notes.present ? notes.value : this.notes,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  DisciplineCalendarEntry copyWithCompanion(
    DisciplineCalendarEntriesCompanion data,
  ) {
    return DisciplineCalendarEntry(
      id: data.id.present ? data.id.value : this.id,
      profileId: data.profileId.present ? data.profileId.value : this.profileId,
      localDateKey: data.localDateKey.present
          ? data.localDateKey.value
          : this.localDateKey,
      activityType: data.activityType.present
          ? data.activityType.value
          : this.activityType,
      isRestDay: data.isRestDay.present ? data.isRestDay.value : this.isRestDay,
      isCompleted: data.isCompleted.present
          ? data.isCompleted.value
          : this.isCompleted,
      notes: data.notes.present ? data.notes.value : this.notes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DisciplineCalendarEntry(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('activityType: $activityType, ')
          ..write('isRestDay: $isRestDay, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    profileId,
    localDateKey,
    activityType,
    isRestDay,
    isCompleted,
    notes,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DisciplineCalendarEntry &&
          other.id == this.id &&
          other.profileId == this.profileId &&
          other.localDateKey == this.localDateKey &&
          other.activityType == this.activityType &&
          other.isRestDay == this.isRestDay &&
          other.isCompleted == this.isCompleted &&
          other.notes == this.notes &&
          other.updatedAt == this.updatedAt);
}

class DisciplineCalendarEntriesCompanion
    extends UpdateCompanion<DisciplineCalendarEntry> {
  final Value<String> id;
  final Value<String> profileId;
  final Value<String> localDateKey;
  final Value<String> activityType;
  final Value<bool> isRestDay;
  final Value<bool> isCompleted;
  final Value<String?> notes;
  final Value<int> updatedAt;
  final Value<int> rowid;
  const DisciplineCalendarEntriesCompanion({
    this.id = const Value.absent(),
    this.profileId = const Value.absent(),
    this.localDateKey = const Value.absent(),
    this.activityType = const Value.absent(),
    this.isRestDay = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DisciplineCalendarEntriesCompanion.insert({
    required String id,
    required String profileId,
    required String localDateKey,
    required String activityType,
    this.isRestDay = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.notes = const Value.absent(),
    required int updatedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       profileId = Value(profileId),
       localDateKey = Value(localDateKey),
       activityType = Value(activityType),
       updatedAt = Value(updatedAt);
  static Insertable<DisciplineCalendarEntry> custom({
    Expression<String>? id,
    Expression<String>? profileId,
    Expression<String>? localDateKey,
    Expression<String>? activityType,
    Expression<bool>? isRestDay,
    Expression<bool>? isCompleted,
    Expression<String>? notes,
    Expression<int>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (profileId != null) 'profile_id': profileId,
      if (localDateKey != null) 'local_date_key': localDateKey,
      if (activityType != null) 'activity_type': activityType,
      if (isRestDay != null) 'is_rest_day': isRestDay,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (notes != null) 'notes': notes,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DisciplineCalendarEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? profileId,
    Value<String>? localDateKey,
    Value<String>? activityType,
    Value<bool>? isRestDay,
    Value<bool>? isCompleted,
    Value<String?>? notes,
    Value<int>? updatedAt,
    Value<int>? rowid,
  }) {
    return DisciplineCalendarEntriesCompanion(
      id: id ?? this.id,
      profileId: profileId ?? this.profileId,
      localDateKey: localDateKey ?? this.localDateKey,
      activityType: activityType ?? this.activityType,
      isRestDay: isRestDay ?? this.isRestDay,
      isCompleted: isCompleted ?? this.isCompleted,
      notes: notes ?? this.notes,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (profileId.present) {
      map['profile_id'] = Variable<String>(profileId.value);
    }
    if (localDateKey.present) {
      map['local_date_key'] = Variable<String>(localDateKey.value);
    }
    if (activityType.present) {
      map['activity_type'] = Variable<String>(activityType.value);
    }
    if (isRestDay.present) {
      map['is_rest_day'] = Variable<bool>(isRestDay.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<int>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DisciplineCalendarEntriesCompanion(')
          ..write('id: $id, ')
          ..write('profileId: $profileId, ')
          ..write('localDateKey: $localDateKey, ')
          ..write('activityType: $activityType, ')
          ..write('isRestDay: $isRestDay, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('notes: $notes, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $ProfilesTable profiles = $ProfilesTable(this);
  late final $ProfileSettingsTable profileSettings = $ProfileSettingsTable(
    this,
  );
  late final $FoodsTable foods = $FoodsTable(this);
  late final $MealRecordsTable mealRecords = $MealRecordsTable(this);
  late final $MealEntriesTable mealEntries = $MealEntriesTable(this);
  late final $HydrationRecordsTable hydrationRecords = $HydrationRecordsTable(
    this,
  );
  late final $HydrationGoalHistoryTable hydrationGoalHistory =
      $HydrationGoalHistoryTable(this);
  late final $HydrationReminderSettingsTable hydrationReminderSettings =
      $HydrationReminderSettingsTable(this);
  late final $ExercisesTable exercises = $ExercisesTable(this);
  late final $WorkoutRecordsTable workoutRecords = $WorkoutRecordsTable(this);
  late final $WorkoutSetRecordsTable workoutSetRecords =
      $WorkoutSetRecordsTable(this);
  late final $SleepRecordsTable sleepRecords = $SleepRecordsTable(this);
  late final $ReflectionRecordsTable reflectionRecords =
      $ReflectionRecordsTable(this);
  late final $AchievementDefinitionsTable achievementDefinitions =
      $AchievementDefinitionsTable(this);
  late final $ProfileAchievementsTable profileAchievements =
      $ProfileAchievementsTable(this);
  late final $DisciplineCalendarEntriesTable disciplineCalendarEntries =
      $DisciplineCalendarEntriesTable(this);
  late final Index idxFoodsName = Index(
    'idx_foods_name',
    'CREATE INDEX idx_foods_name ON foods (name)',
  );
  late final Index idxFoodsProfile = Index(
    'idx_foods_profile',
    'CREATE INDEX idx_foods_profile ON foods (profile_id)',
  );
  late final Index idxMealRecordsProfileDate = Index(
    'idx_meal_records_profile_date',
    'CREATE INDEX idx_meal_records_profile_date ON meal_records (profile_id, local_date_key)',
  );
  late final Index idxMealEntriesProfileMeal = Index(
    'idx_meal_entries_profile_meal',
    'CREATE INDEX idx_meal_entries_profile_meal ON meal_entries (profile_id, meal_record_id)',
  );
  late final Index idxHydrationProfileDate = Index(
    'idx_hydration_profile_date',
    'CREATE INDEX idx_hydration_profile_date ON hydration_records (profile_id, local_date_key)',
  );
  late final Index idxHydrationGoalsProfileDate = Index(
    'idx_hydration_goals_profile_date',
    'CREATE UNIQUE INDEX idx_hydration_goals_profile_date ON hydration_goal_history (profile_id, effective_from_date_key)',
  );
  late final Index idxExercisesProfile = Index(
    'idx_exercises_profile',
    'CREATE INDEX idx_exercises_profile ON exercises (profile_id)',
  );
  late final Index idxWorkoutsProfileDate = Index(
    'idx_workouts_profile_date',
    'CREATE INDEX idx_workouts_profile_date ON workout_records (profile_id, local_date_key)',
  );
  late final Index idxWorkoutSetsProfileWorkout = Index(
    'idx_workout_sets_profile_workout',
    'CREATE INDEX idx_workout_sets_profile_workout ON workout_set_records (profile_id, workout_id)',
  );
  late final Index idxSleepProfileDate = Index(
    'idx_sleep_profile_date',
    'CREATE INDEX idx_sleep_profile_date ON sleep_records (profile_id, local_date_key)',
  );
  late final Index idxReflectionsProfileDate = Index(
    'idx_reflections_profile_date',
    'CREATE INDEX idx_reflections_profile_date ON reflection_records (profile_id, local_date_key)',
  );
  late final Index idxDisciplineProfileDate = Index(
    'idx_discipline_profile_date',
    'CREATE INDEX idx_discipline_profile_date ON discipline_calendar_entries (profile_id, local_date_key)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    profiles,
    profileSettings,
    foods,
    mealRecords,
    mealEntries,
    hydrationRecords,
    hydrationGoalHistory,
    hydrationReminderSettings,
    exercises,
    workoutRecords,
    workoutSetRecords,
    sleepRecords,
    reflectionRecords,
    achievementDefinitions,
    profileAchievements,
    disciplineCalendarEntries,
    idxFoodsName,
    idxFoodsProfile,
    idxMealRecordsProfileDate,
    idxMealEntriesProfileMeal,
    idxHydrationProfileDate,
    idxHydrationGoalsProfileDate,
    idxExercisesProfile,
    idxWorkoutsProfileDate,
    idxWorkoutSetsProfileWorkout,
    idxSleepProfileDate,
    idxReflectionsProfileDate,
    idxDisciplineProfileDate,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('profile_settings', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('foods', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'meal_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_entries', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'foods',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('meal_entries', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hydration_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('hydration_goal_history', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('hydration_reminder_settings', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_set_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'workout_records',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_set_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('workout_set_records', kind: UpdateKind.update)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('sleep_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reflection_records', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('profile_achievements', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'achievement_definitions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('profile_achievements', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'profiles',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('discipline_calendar_entries', kind: UpdateKind.delete),
      ],
    ),
  ]);
}

typedef $$ProfilesTableCreateCompanionBuilder = ProfilesCompanion Function({
  required String id,
  required String displayName,
  Value<String?> avatarKey,
  Value<bool> securityEnabled,
  Value<bool> biometricEnabled,
  Value<bool> leagueOptIn,
  Value<bool> isActive,
  Value<bool> isDeleted,
  required int createdAt,
  required int lastActiveAt,
  Value<int> rowid,
});
typedef $$ProfilesTableUpdateCompanionBuilder = ProfilesCompanion Function({
  Value<String> id,
  Value<String> displayName,
  Value<String?> avatarKey,
  Value<bool> securityEnabled,
  Value<bool> biometricEnabled,
  Value<bool> leagueOptIn,
  Value<bool> isActive,
  Value<bool> isDeleted,
  Value<int> createdAt,
  Value<int> lastActiveAt,
  Value<int> rowid,
});

final class $$ProfilesTableReferences
    extends BaseReferences<_$AppDatabase, $ProfilesTable, Profile> {
  $$ProfilesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$ProfileSettingsTable, List<ProfileSetting>>
  _profileSettingsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.profileSettings,
    aliasName: 'profiles__id__profile_settings__profile_id',
  );

  $$ProfileSettingsTableProcessedTableManager get profileSettingsRefs {
    final manager = $$ProfileSettingsTableTableManager(
      $_db,
      $_db.profileSettings,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _profileSettingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$FoodsTable, List<Food>> _foodsRefsTable(
    _$AppDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.foods,
    aliasName: 'profiles__id__foods__profile_id',
  );

  $$FoodsTableProcessedTableManager get foodsRefs {
    final manager = $$FoodsTableTableManager(
      $_db,
      $_db.foods,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_foodsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MealRecordsTable, List<MealRecord>>
  _mealRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealRecords,
    aliasName: 'profiles__id__meal_records__profile_id',
  );

  $$MealRecordsTableProcessedTableManager get mealRecordsRefs {
    final manager = $$MealRecordsTableTableManager(
      $_db,
      $_db.mealRecords,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MealEntriesTable, List<MealEntry>>
  _mealEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealEntries,
    aliasName: 'profiles__id__meal_entries__profile_id',
  );

  $$MealEntriesTableProcessedTableManager get mealEntriesRefs {
    final manager = $$MealEntriesTableTableManager(
      $_db,
      $_db.mealEntries,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$HydrationRecordsTable, List<HydrationRecord>>
  _hydrationRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.hydrationRecords,
    aliasName: 'profiles__id__hydration_records__profile_id',
  );

  $$HydrationRecordsTableProcessedTableManager get hydrationRecordsRefs {
    final manager = $$HydrationRecordsTableTableManager(
      $_db,
      $_db.hydrationRecords,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hydrationRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $HydrationGoalHistoryTable,
    List<HydrationGoalHistoryData>
  >
  _hydrationGoalHistoryRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hydrationGoalHistory,
        aliasName: 'profiles__id__hydration_goal_history__profile_id',
      );

  $$HydrationGoalHistoryTableProcessedTableManager
  get hydrationGoalHistoryRefs {
    final manager = $$HydrationGoalHistoryTableTableManager(
      $_db,
      $_db.hydrationGoalHistory,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hydrationGoalHistoryRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $HydrationReminderSettingsTable,
    List<HydrationReminderSetting>
  >
  _hydrationReminderSettingsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.hydrationReminderSettings,
        aliasName: 'profiles__id__hydration_reminder_settings__profile_id',
      );

  $$HydrationReminderSettingsTableProcessedTableManager
  get hydrationReminderSettingsRefs {
    final manager = $$HydrationReminderSettingsTableTableManager(
      $_db,
      $_db.hydrationReminderSettings,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _hydrationReminderSettingsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExercisesTable, List<Exercise>>
  _exercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.exercises,
    aliasName: 'profiles__id__exercises__profile_id',
  );

  $$ExercisesTableProcessedTableManager get exercisesRefs {
    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_exercisesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WorkoutRecordsTable, List<WorkoutRecord>>
  _workoutRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.workoutRecords,
    aliasName: 'profiles__id__workout_records__profile_id',
  );

  $$WorkoutRecordsTableProcessedTableManager get workoutRecordsRefs {
    final manager = $$WorkoutRecordsTableTableManager(
      $_db,
      $_db.workoutRecords,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_workoutRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$WorkoutSetRecordsTable, List<WorkoutSetRecord>>
  _workoutSetRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.workoutSetRecords,
        aliasName: 'profiles__id__workout_set_records__profile_id',
      );

  $$WorkoutSetRecordsTableProcessedTableManager get workoutSetRecordsRefs {
    final manager = $$WorkoutSetRecordsTableTableManager(
      $_db,
      $_db.workoutSetRecords,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _workoutSetRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$SleepRecordsTable, List<SleepRecord>>
  _sleepRecordsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.sleepRecords,
    aliasName: 'profiles__id__sleep_records__profile_id',
  );

  $$SleepRecordsTableProcessedTableManager get sleepRecordsRefs {
    final manager = $$SleepRecordsTableTableManager(
      $_db,
      $_db.sleepRecords,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_sleepRecordsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReflectionRecordsTable, List<ReflectionRecord>>
  _reflectionRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.reflectionRecords,
        aliasName: 'profiles__id__reflection_records__profile_id',
      );

  $$ReflectionRecordsTableProcessedTableManager get reflectionRecordsRefs {
    final manager = $$ReflectionRecordsTableTableManager(
      $_db,
      $_db.reflectionRecords,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _reflectionRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ProfileAchievementsTable,
    List<ProfileAchievement>
  >
  _profileAchievementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.profileAchievements,
        aliasName: 'profiles__id__profile_achievements__profile_id',
      );

  $$ProfileAchievementsTableProcessedTableManager get profileAchievementsRefs {
    final manager = $$ProfileAchievementsTableTableManager(
      $_db,
      $_db.profileAchievements,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _profileAchievementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $DisciplineCalendarEntriesTable,
    List<DisciplineCalendarEntry>
  >
  _disciplineCalendarEntriesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.disciplineCalendarEntries,
        aliasName: 'profiles__id__discipline_calendar_entries__profile_id',
      );

  $$DisciplineCalendarEntriesTableProcessedTableManager
  get disciplineCalendarEntriesRefs {
    final manager = $$DisciplineCalendarEntriesTableTableManager(
      $_db,
      $_db.disciplineCalendarEntries,
    ).filter((f) => f.profileId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _disciplineCalendarEntriesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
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

  ColumnFilters<bool> get leagueOptIn => $composableBuilder(
    column: $table.leagueOptIn,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastActiveAt => $composableBuilder(
    column: $table.lastActiveAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> profileSettingsRefs(
    Expression<bool> Function($$ProfileSettingsTableFilterComposer f) f,
  ) {
    final $$ProfileSettingsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.profileSettings,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfileSettingsTableFilterComposer(
            $db: $db,
            $table: $db.profileSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> foodsRefs(
    Expression<bool> Function($$FoodsTableFilterComposer f) f,
  ) {
    final $$FoodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableFilterComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealRecordsRefs(
    Expression<bool> Function($$MealRecordsTableFilterComposer f) f,
  ) {
    final $$MealRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableFilterComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> mealEntriesRefs(
    Expression<bool> Function($$MealEntriesTableFilterComposer f) f,
  ) {
    final $$MealEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntries,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableFilterComposer(
            $db: $db,
            $table: $db.mealEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hydrationRecordsRefs(
    Expression<bool> Function($$HydrationRecordsTableFilterComposer f) f,
  ) {
    final $$HydrationRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hydrationRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HydrationRecordsTableFilterComposer(
            $db: $db,
            $table: $db.hydrationRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hydrationGoalHistoryRefs(
    Expression<bool> Function($$HydrationGoalHistoryTableFilterComposer f) f,
  ) {
    final $$HydrationGoalHistoryTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hydrationGoalHistory,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HydrationGoalHistoryTableFilterComposer(
            $db: $db,
            $table: $db.hydrationGoalHistory,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> hydrationReminderSettingsRefs(
    Expression<bool> Function($$HydrationReminderSettingsTableFilterComposer f)
    f,
  ) {
    final $$HydrationReminderSettingsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hydrationReminderSettings,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HydrationReminderSettingsTableFilterComposer(
                $db: $db,
                $table: $db.hydrationReminderSettings,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> exercisesRefs(
    Expression<bool> Function($$ExercisesTableFilterComposer f) f,
  ) {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> workoutRecordsRefs(
    Expression<bool> Function($$WorkoutRecordsTableFilterComposer f) f,
  ) {
    final $$WorkoutRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutRecordsTableFilterComposer(
            $db: $db,
            $table: $db.workoutRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> workoutSetRecordsRefs(
    Expression<bool> Function($$WorkoutSetRecordsTableFilterComposer f) f,
  ) {
    final $$WorkoutSetRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSetRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSetRecordsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSetRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> sleepRecordsRefs(
    Expression<bool> Function($$SleepRecordsTableFilterComposer f) f,
  ) {
    final $$SleepRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepRecordsTableFilterComposer(
            $db: $db,
            $table: $db.sleepRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reflectionRecordsRefs(
    Expression<bool> Function($$ReflectionRecordsTableFilterComposer f) f,
  ) {
    final $$ReflectionRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reflectionRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReflectionRecordsTableFilterComposer(
            $db: $db,
            $table: $db.reflectionRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> profileAchievementsRefs(
    Expression<bool> Function($$ProfileAchievementsTableFilterComposer f) f,
  ) {
    final $$ProfileAchievementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.profileAchievements,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfileAchievementsTableFilterComposer(
            $db: $db,
            $table: $db.profileAchievements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> disciplineCalendarEntriesRefs(
    Expression<bool> Function($$DisciplineCalendarEntriesTableFilterComposer f)
    f,
  ) {
    final $$DisciplineCalendarEntriesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.disciplineCalendarEntries,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DisciplineCalendarEntriesTableFilterComposer(
                $db: $db,
                $table: $db.disciplineCalendarEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarKey => $composableBuilder(
    column: $table.avatarKey,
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

  ColumnOrderings<bool> get leagueOptIn => $composableBuilder(
    column: $table.leagueOptIn,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDeleted => $composableBuilder(
    column: $table.isDeleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastActiveAt => $composableBuilder(
    column: $table.lastActiveAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfilesTable> {
  $$ProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get avatarKey =>
      $composableBuilder(column: $table.avatarKey, builder: (column) => column);

  GeneratedColumn<bool> get securityEnabled => $composableBuilder(
    column: $table.securityEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get biometricEnabled => $composableBuilder(
    column: $table.biometricEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get leagueOptIn => $composableBuilder(
    column: $table.leagueOptIn,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<bool> get isDeleted =>
      $composableBuilder(column: $table.isDeleted, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get lastActiveAt => $composableBuilder(
    column: $table.lastActiveAt,
    builder: (column) => column,
  );

  Expression<T> profileSettingsRefs<T extends Object>(
    Expression<T> Function($$ProfileSettingsTableAnnotationComposer a) f,
  ) {
    final $$ProfileSettingsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.profileSettings,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfileSettingsTableAnnotationComposer(
            $db: $db,
            $table: $db.profileSettings,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> foodsRefs<T extends Object>(
    Expression<T> Function($$FoodsTableAnnotationComposer a) f,
  ) {
    final $$FoodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableAnnotationComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mealRecordsRefs<T extends Object>(
    Expression<T> Function($$MealRecordsTableAnnotationComposer a) f,
  ) {
    final $$MealRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> mealEntriesRefs<T extends Object>(
    Expression<T> Function($$MealEntriesTableAnnotationComposer a) f,
  ) {
    final $$MealEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntries,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.mealEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hydrationRecordsRefs<T extends Object>(
    Expression<T> Function($$HydrationRecordsTableAnnotationComposer a) f,
  ) {
    final $$HydrationRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.hydrationRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$HydrationRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.hydrationRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> hydrationGoalHistoryRefs<T extends Object>(
    Expression<T> Function($$HydrationGoalHistoryTableAnnotationComposer a) f,
  ) {
    final $$HydrationGoalHistoryTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hydrationGoalHistory,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HydrationGoalHistoryTableAnnotationComposer(
                $db: $db,
                $table: $db.hydrationGoalHistory,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> hydrationReminderSettingsRefs<T extends Object>(
    Expression<T> Function($$HydrationReminderSettingsTableAnnotationComposer a)
    f,
  ) {
    final $$HydrationReminderSettingsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.hydrationReminderSettings,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$HydrationReminderSettingsTableAnnotationComposer(
                $db: $db,
                $table: $db.hydrationReminderSettings,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> exercisesRefs<T extends Object>(
    Expression<T> Function($$ExercisesTableAnnotationComposer a) f,
  ) {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> workoutRecordsRefs<T extends Object>(
    Expression<T> Function($$WorkoutRecordsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> workoutSetRecordsRefs<T extends Object>(
    Expression<T> Function($$WorkoutSetRecordsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutSetRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.workoutSetRecords,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WorkoutSetRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.workoutSetRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> sleepRecordsRefs<T extends Object>(
    Expression<T> Function($$SleepRecordsTableAnnotationComposer a) f,
  ) {
    final $$SleepRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.sleepRecords,
      getReferencedColumn: (t) => t.profileId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SleepRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.sleepRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reflectionRecordsRefs<T extends Object>(
    Expression<T> Function($$ReflectionRecordsTableAnnotationComposer a) f,
  ) {
    final $$ReflectionRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.reflectionRecords,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ReflectionRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.reflectionRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> profileAchievementsRefs<T extends Object>(
    Expression<T> Function($$ProfileAchievementsTableAnnotationComposer a) f,
  ) {
    final $$ProfileAchievementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.profileAchievements,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProfileAchievementsTableAnnotationComposer(
                $db: $db,
                $table: $db.profileAchievements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> disciplineCalendarEntriesRefs<T extends Object>(
    Expression<T> Function($$DisciplineCalendarEntriesTableAnnotationComposer a)
    f,
  ) {
    final $$DisciplineCalendarEntriesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.disciplineCalendarEntries,
          getReferencedColumn: (t) => t.profileId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$DisciplineCalendarEntriesTableAnnotationComposer(
                $db: $db,
                $table: $db.disciplineCalendarEntries,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfilesTable,
          Profile,
          $$ProfilesTableFilterComposer,
          $$ProfilesTableOrderingComposer,
          $$ProfilesTableAnnotationComposer,
          $$ProfilesTableCreateCompanionBuilder,
          $$ProfilesTableUpdateCompanionBuilder,
          (Profile, $$ProfilesTableReferences),
          Profile,
          PrefetchHooks Function({
            bool profileSettingsRefs,
            bool foodsRefs,
            bool mealRecordsRefs,
            bool mealEntriesRefs,
            bool hydrationRecordsRefs,
            bool hydrationGoalHistoryRefs,
            bool hydrationReminderSettingsRefs,
            bool exercisesRefs,
            bool workoutRecordsRefs,
            bool workoutSetRecordsRefs,
            bool sleepRecordsRefs,
            bool reflectionRecordsRefs,
            bool profileAchievementsRefs,
            bool disciplineCalendarEntriesRefs,
          })
        > {
  $$ProfilesTableTableManager(_$AppDatabase db, $ProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String?> avatarKey = const Value.absent(),
                Value<bool> securityEnabled = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<bool> leagueOptIn = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> lastActiveAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion(
                id: id,
                displayName: displayName,
                avatarKey: avatarKey,
                securityEnabled: securityEnabled,
                biometricEnabled: biometricEnabled,
                leagueOptIn: leagueOptIn,
                isActive: isActive,
                isDeleted: isDeleted,
                createdAt: createdAt,
                lastActiveAt: lastActiveAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String displayName,
                Value<String?> avatarKey = const Value.absent(),
                Value<bool> securityEnabled = const Value.absent(),
                Value<bool> biometricEnabled = const Value.absent(),
                Value<bool> leagueOptIn = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<bool> isDeleted = const Value.absent(),
                required int createdAt,
                required int lastActiveAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfilesCompanion.insert(
                id: id,
                displayName: displayName,
                avatarKey: avatarKey,
                securityEnabled: securityEnabled,
                biometricEnabled: biometricEnabled,
                leagueOptIn: leagueOptIn,
                isActive: isActive,
                isDeleted: isDeleted,
                createdAt: createdAt,
                lastActiveAt: lastActiveAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfilesTable, Profile>(table),
                  $$ProfilesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                profileSettingsRefs = false,
                foodsRefs = false,
                mealRecordsRefs = false,
                mealEntriesRefs = false,
                hydrationRecordsRefs = false,
                hydrationGoalHistoryRefs = false,
                hydrationReminderSettingsRefs = false,
                exercisesRefs = false,
                workoutRecordsRefs = false,
                workoutSetRecordsRefs = false,
                sleepRecordsRefs = false,
                reflectionRecordsRefs = false,
                profileAchievementsRefs = false,
                disciplineCalendarEntriesRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (profileSettingsRefs) db.profileSettings,
                    if (foodsRefs) db.foods,
                    if (mealRecordsRefs) db.mealRecords,
                    if (mealEntriesRefs) db.mealEntries,
                    if (hydrationRecordsRefs) db.hydrationRecords,
                    if (hydrationGoalHistoryRefs) db.hydrationGoalHistory,
                    if (hydrationReminderSettingsRefs)
                      db.hydrationReminderSettings,
                    if (exercisesRefs) db.exercises,
                    if (workoutRecordsRefs) db.workoutRecords,
                    if (workoutSetRecordsRefs) db.workoutSetRecords,
                    if (sleepRecordsRefs) db.sleepRecords,
                    if (reflectionRecordsRefs) db.reflectionRecords,
                    if (profileAchievementsRefs) db.profileAchievements,
                    if (disciplineCalendarEntriesRefs)
                      db.disciplineCalendarEntries,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (profileSettingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          ProfileSetting,
                          $ProfileSettingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._profileSettingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).profileSettingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (foodsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          Food,
                          $FoodsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._foodsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).foodsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (mealRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          MealRecord,
                          $MealRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._mealRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).mealRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (mealEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          MealEntry,
                          $MealEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._mealEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).mealEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (hydrationRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          HydrationRecord,
                          $HydrationRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._hydrationRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).hydrationRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (hydrationGoalHistoryRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          HydrationGoalHistoryData,
                          $HydrationGoalHistoryTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._hydrationGoalHistoryRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).hydrationGoalHistoryRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (hydrationReminderSettingsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          HydrationReminderSetting,
                          $HydrationReminderSettingsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._hydrationReminderSettingsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).hydrationReminderSettingsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (exercisesRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          Exercise,
                          $ExercisesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._exercisesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).exercisesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (workoutRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          WorkoutRecord,
                          $WorkoutRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._workoutRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (workoutSetRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          WorkoutSetRecord,
                          $WorkoutSetRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._workoutSetRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutSetRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (sleepRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          SleepRecord,
                          $SleepRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._sleepRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).sleepRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (reflectionRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          ReflectionRecord,
                          $ReflectionRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._reflectionRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).reflectionRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (profileAchievementsRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          ProfileAchievement,
                          $ProfileAchievementsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._profileAchievementsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).profileAchievementsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                      if (disciplineCalendarEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Profile,
                          $ProfilesTable,
                          DisciplineCalendarEntry,
                          $DisciplineCalendarEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ProfilesTableReferences
                              ._disciplineCalendarEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ProfilesTableReferences(
                                db,
                                table,
                                p0,
                              ).disciplineCalendarEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'profile_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfilesTable,
      Profile,
      $$ProfilesTableFilterComposer,
      $$ProfilesTableOrderingComposer,
      $$ProfilesTableAnnotationComposer,
      $$ProfilesTableCreateCompanionBuilder,
      $$ProfilesTableUpdateCompanionBuilder,
      (Profile, $$ProfilesTableReferences),
      Profile,
      PrefetchHooks Function({
        bool profileSettingsRefs,
        bool foodsRefs,
        bool mealRecordsRefs,
        bool mealEntriesRefs,
        bool hydrationRecordsRefs,
        bool hydrationGoalHistoryRefs,
        bool hydrationReminderSettingsRefs,
        bool exercisesRefs,
        bool workoutRecordsRefs,
        bool workoutSetRecordsRefs,
        bool sleepRecordsRefs,
        bool reflectionRecordsRefs,
        bool profileAchievementsRefs,
        bool disciplineCalendarEntriesRefs,
      })
    >;
typedef $$ProfileSettingsTableCreateCompanionBuilder =
    ProfileSettingsCompanion Function({
      required String profileId,
      Value<String> weightUnit,
      Value<String> volumeUnit,
      Value<String> energyUnit,
      Value<String> themeMode,
      Value<String> localeCode,
      Value<int?> dailyCalorieTarget,
      Value<double?> dailyProteinTargetG,
      Value<int> dailyHydrationTargetMl,
      Value<bool> notificationsEnabled,
      Value<int> quietHoursStartMin,
      Value<int> quietHoursEndMin,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ProfileSettingsTableUpdateCompanionBuilder =
    ProfileSettingsCompanion Function({
      Value<String> profileId,
      Value<String> weightUnit,
      Value<String> volumeUnit,
      Value<String> energyUnit,
      Value<String> themeMode,
      Value<String> localeCode,
      Value<int?> dailyCalorieTarget,
      Value<double?> dailyProteinTargetG,
      Value<int> dailyHydrationTargetMl,
      Value<bool> notificationsEnabled,
      Value<int> quietHoursStartMin,
      Value<int> quietHoursEndMin,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$ProfileSettingsTableReferences
    extends
        BaseReferences<_$AppDatabase, $ProfileSettingsTable, ProfileSetting> {
  $$ProfileSettingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('profile_settings__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProfileSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $ProfileSettingsTable> {
  $$ProfileSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get weightUnit => $composableBuilder(
    column: $table.weightUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get volumeUnit => $composableBuilder(
    column: $table.volumeUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get energyUnit => $composableBuilder(
    column: $table.energyUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyCalorieTarget => $composableBuilder(
    column: $table.dailyCalorieTarget,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get dailyProteinTargetG => $composableBuilder(
    column: $table.dailyProteinTargetG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dailyHydrationTargetMl => $composableBuilder(
    column: $table.dailyHydrationTargetMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursStartMin => $composableBuilder(
    column: $table.quietHoursStartMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursEndMin => $composableBuilder(
    column: $table.quietHoursEndMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProfileSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfileSettingsTable> {
  $$ProfileSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get weightUnit => $composableBuilder(
    column: $table.weightUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get volumeUnit => $composableBuilder(
    column: $table.volumeUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get energyUnit => $composableBuilder(
    column: $table.energyUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get themeMode => $composableBuilder(
    column: $table.themeMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyCalorieTarget => $composableBuilder(
    column: $table.dailyCalorieTarget,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get dailyProteinTargetG => $composableBuilder(
    column: $table.dailyProteinTargetG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dailyHydrationTargetMl => $composableBuilder(
    column: $table.dailyHydrationTargetMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursStartMin => $composableBuilder(
    column: $table.quietHoursStartMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursEndMin => $composableBuilder(
    column: $table.quietHoursEndMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProfileSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfileSettingsTable> {
  $$ProfileSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get weightUnit => $composableBuilder(
    column: $table.weightUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get volumeUnit => $composableBuilder(
    column: $table.volumeUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get energyUnit => $composableBuilder(
    column: $table.energyUnit,
    builder: (column) => column,
  );

  GeneratedColumn<String> get themeMode =>
      $composableBuilder(column: $table.themeMode, builder: (column) => column);

  GeneratedColumn<String> get localeCode => $composableBuilder(
    column: $table.localeCode,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyCalorieTarget => $composableBuilder(
    column: $table.dailyCalorieTarget,
    builder: (column) => column,
  );

  GeneratedColumn<double> get dailyProteinTargetG => $composableBuilder(
    column: $table.dailyProteinTargetG,
    builder: (column) => column,
  );

  GeneratedColumn<int> get dailyHydrationTargetMl => $composableBuilder(
    column: $table.dailyHydrationTargetMl,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get notificationsEnabled => $composableBuilder(
    column: $table.notificationsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursStartMin => $composableBuilder(
    column: $table.quietHoursStartMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursEndMin => $composableBuilder(
    column: $table.quietHoursEndMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ProfileSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfileSettingsTable,
          ProfileSetting,
          $$ProfileSettingsTableFilterComposer,
          $$ProfileSettingsTableOrderingComposer,
          $$ProfileSettingsTableAnnotationComposer,
          $$ProfileSettingsTableCreateCompanionBuilder,
          $$ProfileSettingsTableUpdateCompanionBuilder,
          (ProfileSetting, $$ProfileSettingsTableReferences),
          ProfileSetting,
          PrefetchHooks Function({bool profileId})
        > {
  $$ProfileSettingsTableTableManager(
    _$AppDatabase db,
    $ProfileSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProfileSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> profileId = const Value.absent(),
                Value<String> weightUnit = const Value.absent(),
                Value<String> volumeUnit = const Value.absent(),
                Value<String> energyUnit = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> localeCode = const Value.absent(),
                Value<int?> dailyCalorieTarget = const Value.absent(),
                Value<double?> dailyProteinTargetG = const Value.absent(),
                Value<int> dailyHydrationTargetMl = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> quietHoursStartMin = const Value.absent(),
                Value<int> quietHoursEndMin = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfileSettingsCompanion(
                profileId: profileId,
                weightUnit: weightUnit,
                volumeUnit: volumeUnit,
                energyUnit: energyUnit,
                themeMode: themeMode,
                localeCode: localeCode,
                dailyCalorieTarget: dailyCalorieTarget,
                dailyProteinTargetG: dailyProteinTargetG,
                dailyHydrationTargetMl: dailyHydrationTargetMl,
                notificationsEnabled: notificationsEnabled,
                quietHoursStartMin: quietHoursStartMin,
                quietHoursEndMin: quietHoursEndMin,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String profileId,
                Value<String> weightUnit = const Value.absent(),
                Value<String> volumeUnit = const Value.absent(),
                Value<String> energyUnit = const Value.absent(),
                Value<String> themeMode = const Value.absent(),
                Value<String> localeCode = const Value.absent(),
                Value<int?> dailyCalorieTarget = const Value.absent(),
                Value<double?> dailyProteinTargetG = const Value.absent(),
                Value<int> dailyHydrationTargetMl = const Value.absent(),
                Value<bool> notificationsEnabled = const Value.absent(),
                Value<int> quietHoursStartMin = const Value.absent(),
                Value<int> quietHoursEndMin = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfileSettingsCompanion.insert(
                profileId: profileId,
                weightUnit: weightUnit,
                volumeUnit: volumeUnit,
                energyUnit: energyUnit,
                themeMode: themeMode,
                localeCode: localeCode,
                dailyCalorieTarget: dailyCalorieTarget,
                dailyProteinTargetG: dailyProteinTargetG,
                dailyHydrationTargetMl: dailyHydrationTargetMl,
                notificationsEnabled: notificationsEnabled,
                quietHoursStartMin: quietHoursStartMin,
                quietHoursEndMin: quietHoursEndMin,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfileSettingsTable, ProfileSetting>(table),
                  $$ProfileSettingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$ProfileSettingsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$ProfileSettingsTableReferences
                            ._profileIdTable(db)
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

typedef $$ProfileSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfileSettingsTable,
      ProfileSetting,
      $$ProfileSettingsTableFilterComposer,
      $$ProfileSettingsTableOrderingComposer,
      $$ProfileSettingsTableAnnotationComposer,
      $$ProfileSettingsTableCreateCompanionBuilder,
      $$ProfileSettingsTableUpdateCompanionBuilder,
      (ProfileSetting, $$ProfileSettingsTableReferences),
      ProfileSetting,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$FoodsTableCreateCompanionBuilder = FoodsCompanion Function({
  required String id,
  Value<String?> profileId,
  required String name,
  Value<String> category,
  Value<String> servingUnitLabel,
  Value<double> servingSizeG,
  Value<double?> caloriesKcal,
  Value<double?> proteinG,
  Value<double?> carbsG,
  Value<double?> fatG,
  Value<double?> fiberG,
  Value<String> dataSource,
  Value<String> verificationStatus,
  Value<bool> isCustom,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$FoodsTableUpdateCompanionBuilder = FoodsCompanion Function({
  Value<String> id,
  Value<String?> profileId,
  Value<String> name,
  Value<String> category,
  Value<String> servingUnitLabel,
  Value<double> servingSizeG,
  Value<double?> caloriesKcal,
  Value<double?> proteinG,
  Value<double?> carbsG,
  Value<double?> fatG,
  Value<double?> fiberG,
  Value<String> dataSource,
  Value<String> verificationStatus,
  Value<bool> isCustom,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$FoodsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodsTable, Food> {
  $$FoodsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('foods__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager? get profileId {
    final $_column = $_itemColumn<String>('profile_id');
    if ($_column == null) return null;
    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MealEntriesTable, List<MealEntry>>
  _mealEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealEntries,
    aliasName: 'foods__id__meal_entries__food_id',
  );

  $$MealEntriesTableProcessedTableManager get mealEntriesRefs {
    final manager = $$MealEntriesTableTableManager(
      $_db,
      $_db.mealEntries,
    ).filter((f) => f.foodId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoodsTableFilterComposer extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingUnitLabel => $composableBuilder(
    column: $table.servingUnitLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get servingSizeG => $composableBuilder(
    column: $table.servingSizeG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiberG => $composableBuilder(
    column: $table.fiberG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataSource => $composableBuilder(
    column: $table.dataSource,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mealEntriesRefs(
    Expression<bool> Function($$MealEntriesTableFilterComposer f) f,
  ) {
    final $$MealEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntries,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableFilterComposer(
            $db: $db,
            $table: $db.mealEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingUnitLabel => $composableBuilder(
    column: $table.servingUnitLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get servingSizeG => $composableBuilder(
    column: $table.servingSizeG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsG => $composableBuilder(
    column: $table.carbsG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiberG => $composableBuilder(
    column: $table.fiberG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataSource => $composableBuilder(
    column: $table.dataSource,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodsTable> {
  $$FoodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get servingUnitLabel => $composableBuilder(
    column: $table.servingUnitLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get servingSizeG => $composableBuilder(
    column: $table.servingSizeG,
    builder: (column) => column,
  );

  GeneratedColumn<double> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<double> get carbsG =>
      $composableBuilder(column: $table.carbsG, builder: (column) => column);

  GeneratedColumn<double> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<double> get fiberG =>
      $composableBuilder(column: $table.fiberG, builder: (column) => column);

  GeneratedColumn<String> get dataSource => $composableBuilder(
    column: $table.dataSource,
    builder: (column) => column,
  );

  GeneratedColumn<String> get verificationStatus => $composableBuilder(
    column: $table.verificationStatus,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> mealEntriesRefs<T extends Object>(
    Expression<T> Function($$MealEntriesTableAnnotationComposer a) f,
  ) {
    final $$MealEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntries,
      getReferencedColumn: (t) => t.foodId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.mealEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodsTable,
          Food,
          $$FoodsTableFilterComposer,
          $$FoodsTableOrderingComposer,
          $$FoodsTableAnnotationComposer,
          $$FoodsTableCreateCompanionBuilder,
          $$FoodsTableUpdateCompanionBuilder,
          (Food, $$FoodsTableReferences),
          Food,
          PrefetchHooks Function({bool profileId, bool mealEntriesRefs})
        > {
  $$FoodsTableTableManager(_$AppDatabase db, $FoodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> profileId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String> servingUnitLabel = const Value.absent(),
                Value<double> servingSizeG = const Value.absent(),
                Value<double?> caloriesKcal = const Value.absent(),
                Value<double?> proteinG = const Value.absent(),
                Value<double?> carbsG = const Value.absent(),
                Value<double?> fatG = const Value.absent(),
                Value<double?> fiberG = const Value.absent(),
                Value<String> dataSource = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodsCompanion(
                id: id,
                profileId: profileId,
                name: name,
                category: category,
                servingUnitLabel: servingUnitLabel,
                servingSizeG: servingSizeG,
                caloriesKcal: caloriesKcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                fiberG: fiberG,
                dataSource: dataSource,
                verificationStatus: verificationStatus,
                isCustom: isCustom,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> profileId = const Value.absent(),
                required String name,
                Value<String> category = const Value.absent(),
                Value<String> servingUnitLabel = const Value.absent(),
                Value<double> servingSizeG = const Value.absent(),
                Value<double?> caloriesKcal = const Value.absent(),
                Value<double?> proteinG = const Value.absent(),
                Value<double?> carbsG = const Value.absent(),
                Value<double?> fatG = const Value.absent(),
                Value<double?> fiberG = const Value.absent(),
                Value<String> dataSource = const Value.absent(),
                Value<String> verificationStatus = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => FoodsCompanion.insert(
                id: id,
                profileId: profileId,
                name: name,
                category: category,
                servingUnitLabel: servingUnitLabel,
                servingSizeG: servingSizeG,
                caloriesKcal: caloriesKcal,
                proteinG: proteinG,
                carbsG: carbsG,
                fatG: fatG,
                fiberG: fiberG,
                dataSource: dataSource,
                verificationStatus: verificationStatus,
                isCustom: isCustom,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodsTable, Food>(table),
                  $$FoodsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profileId = false, mealEntriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealEntriesRefs) db.mealEntries,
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
                        if (profileId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$FoodsTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$FoodsTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mealEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          Food,
                          $FoodsTable,
                          MealEntry,
                          $MealEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$FoodsTableReferences
                              ._mealEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$FoodsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'food_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$FoodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodsTable,
      Food,
      $$FoodsTableFilterComposer,
      $$FoodsTableOrderingComposer,
      $$FoodsTableAnnotationComposer,
      $$FoodsTableCreateCompanionBuilder,
      $$FoodsTableUpdateCompanionBuilder,
      (Food, $$FoodsTableReferences),
      Food,
      PrefetchHooks Function({bool profileId, bool mealEntriesRefs})
    >;
typedef $$MealRecordsTableCreateCompanionBuilder =
    MealRecordsCompanion Function({
      required String id,
      required String profileId,
      required String localDateKey,
      required String mealSlot,
      required int loggedAt,
      Value<String> status,
      Value<String?> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$MealRecordsTableUpdateCompanionBuilder =
    MealRecordsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDateKey,
      Value<String> mealSlot,
      Value<int> loggedAt,
      Value<String> status,
      Value<String?> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$MealRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $MealRecordsTable, MealRecord> {
  $$MealRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('meal_records__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$MealEntriesTable, List<MealEntry>>
  _mealEntriesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.mealEntries,
    aliasName: 'meal_records__id__meal_entries__meal_record_id',
  );

  $$MealEntriesTableProcessedTableManager get mealEntriesRefs {
    final manager = $$MealEntriesTableTableManager(
      $_db,
      $_db.mealEntries,
    ).filter((f) => f.mealRecordId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_mealEntriesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MealRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealSlot => $composableBuilder(
    column: $table.mealSlot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> mealEntriesRefs(
    Expression<bool> Function($$MealEntriesTableFilterComposer f) f,
  ) {
    final $$MealEntriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntries,
      getReferencedColumn: (t) => t.mealRecordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableFilterComposer(
            $db: $db,
            $table: $db.mealEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealSlot => $composableBuilder(
    column: $table.mealSlot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealRecordsTable> {
  $$MealRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get mealSlot =>
      $composableBuilder(column: $table.mealSlot, builder: (column) => column);

  GeneratedColumn<int> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> mealEntriesRefs<T extends Object>(
    Expression<T> Function($$MealEntriesTableAnnotationComposer a) f,
  ) {
    final $$MealEntriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.mealEntries,
      getReferencedColumn: (t) => t.mealRecordId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealEntriesTableAnnotationComposer(
            $db: $db,
            $table: $db.mealEntries,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MealRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealRecordsTable,
          MealRecord,
          $$MealRecordsTableFilterComposer,
          $$MealRecordsTableOrderingComposer,
          $$MealRecordsTableAnnotationComposer,
          $$MealRecordsTableCreateCompanionBuilder,
          $$MealRecordsTableUpdateCompanionBuilder,
          (MealRecord, $$MealRecordsTableReferences),
          MealRecord,
          PrefetchHooks Function({bool profileId, bool mealEntriesRefs})
        > {
  $$MealRecordsTableTableManager(_$AppDatabase db, $MealRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDateKey = const Value.absent(),
                Value<String> mealSlot = const Value.absent(),
                Value<int> loggedAt = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealRecordsCompanion(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                mealSlot: mealSlot,
                loggedAt: loggedAt,
                status: status,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDateKey,
                required String mealSlot,
                required int loggedAt,
                Value<String> status = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MealRecordsCompanion.insert(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                mealSlot: mealSlot,
                loggedAt: loggedAt,
                status: status,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealRecordsTable, MealRecord>(table),
                  $$MealRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profileId = false, mealEntriesRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (mealEntriesRefs) db.mealEntries,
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
                        if (profileId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$MealRecordsTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$MealRecordsTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (mealEntriesRefs)
                        await $_getPrefetchedDataByColumns<
                          MealRecord,
                          $MealRecordsTable,
                          MealEntry,
                          $MealEntriesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MealRecordsTableReferences
                              ._mealEntriesRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$MealRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).mealEntriesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'meal_record_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MealRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealRecordsTable,
      MealRecord,
      $$MealRecordsTableFilterComposer,
      $$MealRecordsTableOrderingComposer,
      $$MealRecordsTableAnnotationComposer,
      $$MealRecordsTableCreateCompanionBuilder,
      $$MealRecordsTableUpdateCompanionBuilder,
      (MealRecord, $$MealRecordsTableReferences),
      MealRecord,
      PrefetchHooks Function({bool profileId, bool mealEntriesRefs})
    >;
typedef $$MealEntriesTableCreateCompanionBuilder =
    MealEntriesCompanion Function({
      required String id,
      required String profileId,
      required String mealRecordId,
      Value<String?> foodId,
      required String foodNameSnapshot,
      required double quantity,
      required String servingUnitLabel,
      Value<double?> caloriesSnapshot,
      Value<double?> proteinGSnapshot,
      Value<double?> carbsGSnapshot,
      Value<double?> fatGSnapshot,
      Value<double?> fiberGSnapshot,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$MealEntriesTableUpdateCompanionBuilder =
    MealEntriesCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> mealRecordId,
      Value<String?> foodId,
      Value<String> foodNameSnapshot,
      Value<double> quantity,
      Value<String> servingUnitLabel,
      Value<double?> caloriesSnapshot,
      Value<double?> proteinGSnapshot,
      Value<double?> carbsGSnapshot,
      Value<double?> fatGSnapshot,
      Value<double?> fiberGSnapshot,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$MealEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $MealEntriesTable, MealEntry> {
  $$MealEntriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('meal_entries__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MealRecordsTable _mealRecordIdTable(_$AppDatabase db) => db
      .mealRecords
      .createAlias('meal_entries__meal_record_id__meal_records__id');

  $$MealRecordsTableProcessedTableManager get mealRecordId {
    final $_column = $_itemColumn<String>('meal_record_id')!;

    final manager = $$MealRecordsTableTableManager(
      $_db,
      $_db.mealRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_mealRecordIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $FoodsTable _foodIdTable(_$AppDatabase db) =>
      db.foods.createAlias('meal_entries__food_id__foods__id');

  $$FoodsTableProcessedTableManager? get foodId {
    final $_column = $_itemColumn<String>('food_id');
    if ($_column == null) return null;
    final manager = $$FoodsTableTableManager(
      $_db,
      $_db.foods,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_foodIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MealEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $MealEntriesTable> {
  $$MealEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingUnitLabel => $composableBuilder(
    column: $table.servingUnitLabel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get caloriesSnapshot => $composableBuilder(
    column: $table.caloriesSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinGSnapshot => $composableBuilder(
    column: $table.proteinGSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbsGSnapshot => $composableBuilder(
    column: $table.carbsGSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatGSnapshot => $composableBuilder(
    column: $table.fatGSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fiberGSnapshot => $composableBuilder(
    column: $table.fiberGSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealRecordsTableFilterComposer get mealRecordId {
    final $$MealRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealRecordId,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableFilterComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodsTableFilterComposer get foodId {
    final $$FoodsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableFilterComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $MealEntriesTable> {
  $$MealEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingUnitLabel => $composableBuilder(
    column: $table.servingUnitLabel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get caloriesSnapshot => $composableBuilder(
    column: $table.caloriesSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinGSnapshot => $composableBuilder(
    column: $table.proteinGSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbsGSnapshot => $composableBuilder(
    column: $table.carbsGSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatGSnapshot => $composableBuilder(
    column: $table.fatGSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fiberGSnapshot => $composableBuilder(
    column: $table.fiberGSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealRecordsTableOrderingComposer get mealRecordId {
    final $$MealRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealRecordId,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodsTableOrderingComposer get foodId {
    final $$FoodsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableOrderingComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $MealEntriesTable> {
  $$MealEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get foodNameSnapshot => $composableBuilder(
    column: $table.foodNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<String> get servingUnitLabel => $composableBuilder(
    column: $table.servingUnitLabel,
    builder: (column) => column,
  );

  GeneratedColumn<double> get caloriesSnapshot => $composableBuilder(
    column: $table.caloriesSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get proteinGSnapshot => $composableBuilder(
    column: $table.proteinGSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get carbsGSnapshot => $composableBuilder(
    column: $table.carbsGSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fatGSnapshot => $composableBuilder(
    column: $table.fatGSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<double> get fiberGSnapshot => $composableBuilder(
    column: $table.fiberGSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MealRecordsTableAnnotationComposer get mealRecordId {
    final $$MealRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.mealRecordId,
      referencedTable: $db.mealRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MealRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.mealRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$FoodsTableAnnotationComposer get foodId {
    final $$FoodsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.foodId,
      referencedTable: $db.foods,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodsTableAnnotationComposer(
            $db: $db,
            $table: $db.foods,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MealEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MealEntriesTable,
          MealEntry,
          $$MealEntriesTableFilterComposer,
          $$MealEntriesTableOrderingComposer,
          $$MealEntriesTableAnnotationComposer,
          $$MealEntriesTableCreateCompanionBuilder,
          $$MealEntriesTableUpdateCompanionBuilder,
          (MealEntry, $$MealEntriesTableReferences),
          MealEntry,
          PrefetchHooks Function({
            bool profileId,
            bool mealRecordId,
            bool foodId,
          })
        > {
  $$MealEntriesTableTableManager(_$AppDatabase db, $MealEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MealEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MealEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MealEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> mealRecordId = const Value.absent(),
                Value<String?> foodId = const Value.absent(),
                Value<String> foodNameSnapshot = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<String> servingUnitLabel = const Value.absent(),
                Value<double?> caloriesSnapshot = const Value.absent(),
                Value<double?> proteinGSnapshot = const Value.absent(),
                Value<double?> carbsGSnapshot = const Value.absent(),
                Value<double?> fatGSnapshot = const Value.absent(),
                Value<double?> fiberGSnapshot = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MealEntriesCompanion(
                id: id,
                profileId: profileId,
                mealRecordId: mealRecordId,
                foodId: foodId,
                foodNameSnapshot: foodNameSnapshot,
                quantity: quantity,
                servingUnitLabel: servingUnitLabel,
                caloriesSnapshot: caloriesSnapshot,
                proteinGSnapshot: proteinGSnapshot,
                carbsGSnapshot: carbsGSnapshot,
                fatGSnapshot: fatGSnapshot,
                fiberGSnapshot: fiberGSnapshot,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String mealRecordId,
                Value<String?> foodId = const Value.absent(),
                required String foodNameSnapshot,
                required double quantity,
                required String servingUnitLabel,
                Value<double?> caloriesSnapshot = const Value.absent(),
                Value<double?> proteinGSnapshot = const Value.absent(),
                Value<double?> carbsGSnapshot = const Value.absent(),
                Value<double?> fatGSnapshot = const Value.absent(),
                Value<double?> fiberGSnapshot = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => MealEntriesCompanion.insert(
                id: id,
                profileId: profileId,
                mealRecordId: mealRecordId,
                foodId: foodId,
                foodNameSnapshot: foodNameSnapshot,
                quantity: quantity,
                servingUnitLabel: servingUnitLabel,
                caloriesSnapshot: caloriesSnapshot,
                proteinGSnapshot: proteinGSnapshot,
                carbsGSnapshot: carbsGSnapshot,
                fatGSnapshot: fatGSnapshot,
                fiberGSnapshot: fiberGSnapshot,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MealEntriesTable, MealEntry>(table),
                  $$MealEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profileId = false, mealRecordId = false, foodId = false}) {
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
                        if (profileId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$MealEntriesTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$MealEntriesTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (mealRecordId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.mealRecordId,
                            referencedTable: $$MealEntriesTableReferences
                                ._mealRecordIdTable(db),
                            referencedColumn: $$MealEntriesTableReferences
                                ._mealRecordIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (foodId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.foodId,
                            referencedTable: $$MealEntriesTableReferences
                                ._foodIdTable(db),
                            referencedColumn: $$MealEntriesTableReferences
                                ._foodIdTable(db)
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

typedef $$MealEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MealEntriesTable,
      MealEntry,
      $$MealEntriesTableFilterComposer,
      $$MealEntriesTableOrderingComposer,
      $$MealEntriesTableAnnotationComposer,
      $$MealEntriesTableCreateCompanionBuilder,
      $$MealEntriesTableUpdateCompanionBuilder,
      (MealEntry, $$MealEntriesTableReferences),
      MealEntry,
      PrefetchHooks Function({bool profileId, bool mealRecordId, bool foodId})
    >;
typedef $$HydrationRecordsTableCreateCompanionBuilder =
    HydrationRecordsCompanion Function({
      required String id,
      required String profileId,
      required String localDateKey,
      required int amountMl,
      Value<String> displayUnit,
      required int loggedAt,
      Value<String?> note,
      Value<int> rowid,
    });
typedef $$HydrationRecordsTableUpdateCompanionBuilder =
    HydrationRecordsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDateKey,
      Value<int> amountMl,
      Value<String> displayUnit,
      Value<int> loggedAt,
      Value<String?> note,
      Value<int> rowid,
    });

final class $$HydrationRecordsTableReferences
    extends
        BaseReferences<_$AppDatabase, $HydrationRecordsTable, HydrationRecord> {
  $$HydrationRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('hydration_records__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HydrationRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $HydrationRecordsTable> {
  $$HydrationRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayUnit => $composableBuilder(
    column: $table.displayUnit,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $HydrationRecordsTable> {
  $$HydrationRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get amountMl => $composableBuilder(
    column: $table.amountMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayUnit => $composableBuilder(
    column: $table.displayUnit,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get note => $composableBuilder(
    column: $table.note,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HydrationRecordsTable> {
  $$HydrationRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get amountMl =>
      $composableBuilder(column: $table.amountMl, builder: (column) => column);

  GeneratedColumn<String> get displayUnit => $composableBuilder(
    column: $table.displayUnit,
    builder: (column) => column,
  );

  GeneratedColumn<int> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);

  GeneratedColumn<String> get note =>
      $composableBuilder(column: $table.note, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HydrationRecordsTable,
          HydrationRecord,
          $$HydrationRecordsTableFilterComposer,
          $$HydrationRecordsTableOrderingComposer,
          $$HydrationRecordsTableAnnotationComposer,
          $$HydrationRecordsTableCreateCompanionBuilder,
          $$HydrationRecordsTableUpdateCompanionBuilder,
          (HydrationRecord, $$HydrationRecordsTableReferences),
          HydrationRecord,
          PrefetchHooks Function({bool profileId})
        > {
  $$HydrationRecordsTableTableManager(
    _$AppDatabase db,
    $HydrationRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HydrationRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HydrationRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$HydrationRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDateKey = const Value.absent(),
                Value<int> amountMl = const Value.absent(),
                Value<String> displayUnit = const Value.absent(),
                Value<int> loggedAt = const Value.absent(),
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HydrationRecordsCompanion(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                amountMl: amountMl,
                displayUnit: displayUnit,
                loggedAt: loggedAt,
                note: note,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDateKey,
                required int amountMl,
                Value<String> displayUnit = const Value.absent(),
                required int loggedAt,
                Value<String?> note = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HydrationRecordsCompanion.insert(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                amountMl: amountMl,
                displayUnit: displayUnit,
                loggedAt: loggedAt,
                note: note,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$HydrationRecordsTable, HydrationRecord>(table),
                  $$HydrationRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$HydrationRecordsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$HydrationRecordsTableReferences
                            ._profileIdTable(db)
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

typedef $$HydrationRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HydrationRecordsTable,
      HydrationRecord,
      $$HydrationRecordsTableFilterComposer,
      $$HydrationRecordsTableOrderingComposer,
      $$HydrationRecordsTableAnnotationComposer,
      $$HydrationRecordsTableCreateCompanionBuilder,
      $$HydrationRecordsTableUpdateCompanionBuilder,
      (HydrationRecord, $$HydrationRecordsTableReferences),
      HydrationRecord,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$HydrationGoalHistoryTableCreateCompanionBuilder =
    HydrationGoalHistoryCompanion Function({
      required String id,
      required String profileId,
      required String effectiveFromDateKey,
      required int targetMl,
      required int createdAt,
      Value<int> rowid,
    });
typedef $$HydrationGoalHistoryTableUpdateCompanionBuilder =
    HydrationGoalHistoryCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> effectiveFromDateKey,
      Value<int> targetMl,
      Value<int> createdAt,
      Value<int> rowid,
    });

final class $$HydrationGoalHistoryTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HydrationGoalHistoryTable,
          HydrationGoalHistoryData
        > {
  $$HydrationGoalHistoryTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) => db.profiles
      .createAlias('hydration_goal_history__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HydrationGoalHistoryTableFilterComposer
    extends Composer<_$AppDatabase, $HydrationGoalHistoryTable> {
  $$HydrationGoalHistoryTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get effectiveFromDateKey => $composableBuilder(
    column: $table.effectiveFromDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetMl => $composableBuilder(
    column: $table.targetMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationGoalHistoryTableOrderingComposer
    extends Composer<_$AppDatabase, $HydrationGoalHistoryTable> {
  $$HydrationGoalHistoryTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get effectiveFromDateKey => $composableBuilder(
    column: $table.effectiveFromDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetMl => $composableBuilder(
    column: $table.targetMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationGoalHistoryTableAnnotationComposer
    extends Composer<_$AppDatabase, $HydrationGoalHistoryTable> {
  $$HydrationGoalHistoryTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get effectiveFromDateKey => $composableBuilder(
    column: $table.effectiveFromDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get targetMl =>
      $composableBuilder(column: $table.targetMl, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationGoalHistoryTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HydrationGoalHistoryTable,
          HydrationGoalHistoryData,
          $$HydrationGoalHistoryTableFilterComposer,
          $$HydrationGoalHistoryTableOrderingComposer,
          $$HydrationGoalHistoryTableAnnotationComposer,
          $$HydrationGoalHistoryTableCreateCompanionBuilder,
          $$HydrationGoalHistoryTableUpdateCompanionBuilder,
          (HydrationGoalHistoryData, $$HydrationGoalHistoryTableReferences),
          HydrationGoalHistoryData,
          PrefetchHooks Function({bool profileId})
        > {
  $$HydrationGoalHistoryTableTableManager(
    _$AppDatabase db,
    $HydrationGoalHistoryTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HydrationGoalHistoryTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$HydrationGoalHistoryTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HydrationGoalHistoryTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> effectiveFromDateKey = const Value.absent(),
                Value<int> targetMl = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HydrationGoalHistoryCompanion(
                id: id,
                profileId: profileId,
                effectiveFromDateKey: effectiveFromDateKey,
                targetMl: targetMl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String effectiveFromDateKey,
                required int targetMl,
                required int createdAt,
                Value<int> rowid = const Value.absent(),
              }) => HydrationGoalHistoryCompanion.insert(
                id: id,
                profileId: profileId,
                effectiveFromDateKey: effectiveFromDateKey,
                targetMl: targetMl,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $HydrationGoalHistoryTable,
                    HydrationGoalHistoryData
                  >(table),
                  $$HydrationGoalHistoryTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$HydrationGoalHistoryTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$HydrationGoalHistoryTableReferences
                            ._profileIdTable(db)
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

typedef $$HydrationGoalHistoryTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HydrationGoalHistoryTable,
      HydrationGoalHistoryData,
      $$HydrationGoalHistoryTableFilterComposer,
      $$HydrationGoalHistoryTableOrderingComposer,
      $$HydrationGoalHistoryTableAnnotationComposer,
      $$HydrationGoalHistoryTableCreateCompanionBuilder,
      $$HydrationGoalHistoryTableUpdateCompanionBuilder,
      (HydrationGoalHistoryData, $$HydrationGoalHistoryTableReferences),
      HydrationGoalHistoryData,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$HydrationReminderSettingsTableCreateCompanionBuilder =
    HydrationReminderSettingsCompanion Function({
      required String profileId,
      Value<bool> enabled,
      Value<int> startMinute,
      Value<int> endMinute,
      Value<int> frequencyMinutes,
      Value<int> weekdaysMask,
      Value<int> quietHoursStartMin,
      Value<int> quietHoursEndMin,
      Value<int?> lastTimezoneOffsetMin,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$HydrationReminderSettingsTableUpdateCompanionBuilder =
    HydrationReminderSettingsCompanion Function({
      Value<String> profileId,
      Value<bool> enabled,
      Value<int> startMinute,
      Value<int> endMinute,
      Value<int> frequencyMinutes,
      Value<int> weekdaysMask,
      Value<int> quietHoursStartMin,
      Value<int> quietHoursEndMin,
      Value<int?> lastTimezoneOffsetMin,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$HydrationReminderSettingsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $HydrationReminderSettingsTable,
          HydrationReminderSetting
        > {
  $$HydrationReminderSettingsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) => db.profiles
      .createAlias('hydration_reminder_settings__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$HydrationReminderSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $HydrationReminderSettingsTable> {
  $$HydrationReminderSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get frequencyMinutes => $composableBuilder(
    column: $table.frequencyMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursStartMin => $composableBuilder(
    column: $table.quietHoursStartMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get quietHoursEndMin => $composableBuilder(
    column: $table.quietHoursEndMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastTimezoneOffsetMin => $composableBuilder(
    column: $table.lastTimezoneOffsetMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationReminderSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $HydrationReminderSettingsTable> {
  $$HydrationReminderSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<bool> get enabled => $composableBuilder(
    column: $table.enabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endMinute => $composableBuilder(
    column: $table.endMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get frequencyMinutes => $composableBuilder(
    column: $table.frequencyMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursStartMin => $composableBuilder(
    column: $table.quietHoursStartMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get quietHoursEndMin => $composableBuilder(
    column: $table.quietHoursEndMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastTimezoneOffsetMin => $composableBuilder(
    column: $table.lastTimezoneOffsetMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationReminderSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $HydrationReminderSettingsTable> {
  $$HydrationReminderSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<bool> get enabled =>
      $composableBuilder(column: $table.enabled, builder: (column) => column);

  GeneratedColumn<int> get startMinute => $composableBuilder(
    column: $table.startMinute,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endMinute =>
      $composableBuilder(column: $table.endMinute, builder: (column) => column);

  GeneratedColumn<int> get frequencyMinutes => $composableBuilder(
    column: $table.frequencyMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weekdaysMask => $composableBuilder(
    column: $table.weekdaysMask,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursStartMin => $composableBuilder(
    column: $table.quietHoursStartMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get quietHoursEndMin => $composableBuilder(
    column: $table.quietHoursEndMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastTimezoneOffsetMin => $composableBuilder(
    column: $table.lastTimezoneOffsetMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$HydrationReminderSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $HydrationReminderSettingsTable,
          HydrationReminderSetting,
          $$HydrationReminderSettingsTableFilterComposer,
          $$HydrationReminderSettingsTableOrderingComposer,
          $$HydrationReminderSettingsTableAnnotationComposer,
          $$HydrationReminderSettingsTableCreateCompanionBuilder,
          $$HydrationReminderSettingsTableUpdateCompanionBuilder,
          (
            HydrationReminderSetting,
            $$HydrationReminderSettingsTableReferences,
          ),
          HydrationReminderSetting,
          PrefetchHooks Function({bool profileId})
        > {
  $$HydrationReminderSettingsTableTableManager(
    _$AppDatabase db,
    $HydrationReminderSettingsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$HydrationReminderSettingsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$HydrationReminderSettingsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$HydrationReminderSettingsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> profileId = const Value.absent(),
                Value<bool> enabled = const Value.absent(),
                Value<int> startMinute = const Value.absent(),
                Value<int> endMinute = const Value.absent(),
                Value<int> frequencyMinutes = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<int> quietHoursStartMin = const Value.absent(),
                Value<int> quietHoursEndMin = const Value.absent(),
                Value<int?> lastTimezoneOffsetMin = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => HydrationReminderSettingsCompanion(
                profileId: profileId,
                enabled: enabled,
                startMinute: startMinute,
                endMinute: endMinute,
                frequencyMinutes: frequencyMinutes,
                weekdaysMask: weekdaysMask,
                quietHoursStartMin: quietHoursStartMin,
                quietHoursEndMin: quietHoursEndMin,
                lastTimezoneOffsetMin: lastTimezoneOffsetMin,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String profileId,
                Value<bool> enabled = const Value.absent(),
                Value<int> startMinute = const Value.absent(),
                Value<int> endMinute = const Value.absent(),
                Value<int> frequencyMinutes = const Value.absent(),
                Value<int> weekdaysMask = const Value.absent(),
                Value<int> quietHoursStartMin = const Value.absent(),
                Value<int> quietHoursEndMin = const Value.absent(),
                Value<int?> lastTimezoneOffsetMin = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => HydrationReminderSettingsCompanion.insert(
                profileId: profileId,
                enabled: enabled,
                startMinute: startMinute,
                endMinute: endMinute,
                frequencyMinutes: frequencyMinutes,
                weekdaysMask: weekdaysMask,
                quietHoursStartMin: quietHoursStartMin,
                quietHoursEndMin: quietHoursEndMin,
                lastTimezoneOffsetMin: lastTimezoneOffsetMin,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $HydrationReminderSettingsTable,
                    HydrationReminderSetting
                  >(table),
                  $$HydrationReminderSettingsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable:
                            $$HydrationReminderSettingsTableReferences
                                ._profileIdTable(db),
                        referencedColumn:
                            $$HydrationReminderSettingsTableReferences
                                ._profileIdTable(db)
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

typedef $$HydrationReminderSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $HydrationReminderSettingsTable,
      HydrationReminderSetting,
      $$HydrationReminderSettingsTableFilterComposer,
      $$HydrationReminderSettingsTableOrderingComposer,
      $$HydrationReminderSettingsTableAnnotationComposer,
      $$HydrationReminderSettingsTableCreateCompanionBuilder,
      $$HydrationReminderSettingsTableUpdateCompanionBuilder,
      (HydrationReminderSetting, $$HydrationReminderSettingsTableReferences),
      HydrationReminderSetting,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$ExercisesTableCreateCompanionBuilder = ExercisesCompanion Function({
  required String id,
  Value<String?> profileId,
  required String name,
  Value<String> category,
  Value<String?> primaryMuscle,
  Value<String?> equipment,
  Value<String?> notes,
  Value<bool> isCustom,
  required int createdAt,
  required int updatedAt,
  Value<int> rowid,
});
typedef $$ExercisesTableUpdateCompanionBuilder = ExercisesCompanion Function({
  Value<String> id,
  Value<String?> profileId,
  Value<String> name,
  Value<String> category,
  Value<String?> primaryMuscle,
  Value<String?> equipment,
  Value<String?> notes,
  Value<bool> isCustom,
  Value<int> createdAt,
  Value<int> updatedAt,
  Value<int> rowid,
});

final class $$ExercisesTableReferences
    extends BaseReferences<_$AppDatabase, $ExercisesTable, Exercise> {
  $$ExercisesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('exercises__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager? get profileId {
    final $_column = $_itemColumn<String>('profile_id');
    if ($_column == null) return null;
    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WorkoutSetRecordsTable, List<WorkoutSetRecord>>
  _workoutSetRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.workoutSetRecords,
        aliasName: 'exercises__id__workout_set_records__exercise_id',
      );

  $$WorkoutSetRecordsTableProcessedTableManager get workoutSetRecordsRefs {
    final manager = $$WorkoutSetRecordsTableTableManager(
      $_db,
      $_db.workoutSetRecords,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _workoutSetRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get primaryMuscle => $composableBuilder(
    column: $table.primaryMuscle,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutSetRecordsRefs(
    Expression<bool> Function($$WorkoutSetRecordsTableFilterComposer f) f,
  ) {
    final $$WorkoutSetRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSetRecords,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSetRecordsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSetRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get primaryMuscle => $composableBuilder(
    column: $table.primaryMuscle,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get equipment => $composableBuilder(
    column: $table.equipment,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCustom => $composableBuilder(
    column: $table.isCustom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisesTable> {
  $$ExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<String> get primaryMuscle => $composableBuilder(
    column: $table.primaryMuscle,
    builder: (column) => column,
  );

  GeneratedColumn<String> get equipment =>
      $composableBuilder(column: $table.equipment, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<bool> get isCustom =>
      $composableBuilder(column: $table.isCustom, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutSetRecordsRefs<T extends Object>(
    Expression<T> Function($$WorkoutSetRecordsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutSetRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.workoutSetRecords,
          getReferencedColumn: (t) => t.exerciseId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WorkoutSetRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.workoutSetRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$ExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExercisesTable,
          Exercise,
          $$ExercisesTableFilterComposer,
          $$ExercisesTableOrderingComposer,
          $$ExercisesTableAnnotationComposer,
          $$ExercisesTableCreateCompanionBuilder,
          $$ExercisesTableUpdateCompanionBuilder,
          (Exercise, $$ExercisesTableReferences),
          Exercise,
          PrefetchHooks Function({bool profileId, bool workoutSetRecordsRefs})
        > {
  $$ExercisesTableTableManager(_$AppDatabase db, $ExercisesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> profileId = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<String?> primaryMuscle = const Value.absent(),
                Value<String?> equipment = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion(
                id: id,
                profileId: profileId,
                name: name,
                category: category,
                primaryMuscle: primaryMuscle,
                equipment: equipment,
                notes: notes,
                isCustom: isCustom,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> profileId = const Value.absent(),
                required String name,
                Value<String> category = const Value.absent(),
                Value<String?> primaryMuscle = const Value.absent(),
                Value<String?> equipment = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<bool> isCustom = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ExercisesCompanion.insert(
                id: id,
                profileId: profileId,
                name: name,
                category: category,
                primaryMuscle: primaryMuscle,
                equipment: equipment,
                notes: notes,
                isCustom: isCustom,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExercisesTable, Exercise>(table),
                  $$ExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profileId = false, workoutSetRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workoutSetRecordsRefs) db.workoutSetRecords,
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
                        if (profileId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$ExercisesTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$ExercisesTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutSetRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          Exercise,
                          $ExercisesTable,
                          WorkoutSetRecord,
                          $WorkoutSetRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ExercisesTableReferences
                              ._workoutSetRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutSetRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExercisesTable,
      Exercise,
      $$ExercisesTableFilterComposer,
      $$ExercisesTableOrderingComposer,
      $$ExercisesTableAnnotationComposer,
      $$ExercisesTableCreateCompanionBuilder,
      $$ExercisesTableUpdateCompanionBuilder,
      (Exercise, $$ExercisesTableReferences),
      Exercise,
      PrefetchHooks Function({bool profileId, bool workoutSetRecordsRefs})
    >;
typedef $$WorkoutRecordsTableCreateCompanionBuilder =
    WorkoutRecordsCompanion Function({
      required String id,
      required String profileId,
      required String localDateKey,
      required String title,
      Value<String> status,
      Value<int?> startedAt,
      Value<int?> completedAt,
      Value<int?> durationSec,
      Value<String?> notes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$WorkoutRecordsTableUpdateCompanionBuilder =
    WorkoutRecordsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDateKey,
      Value<String> title,
      Value<String> status,
      Value<int?> startedAt,
      Value<int?> completedAt,
      Value<int?> durationSec,
      Value<String?> notes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$WorkoutRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $WorkoutRecordsTable, WorkoutRecord> {
  $$WorkoutRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('workout_records__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$WorkoutSetRecordsTable, List<WorkoutSetRecord>>
  _workoutSetRecordsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.workoutSetRecords,
        aliasName: 'workout_records__id__workout_set_records__workout_id',
      );

  $$WorkoutSetRecordsTableProcessedTableManager get workoutSetRecordsRefs {
    final manager = $$WorkoutSetRecordsTableTableManager(
      $_db,
      $_db.workoutSetRecords,
    ).filter((f) => f.workoutId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _workoutSetRecordsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WorkoutRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutRecordsTable> {
  $$WorkoutRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> workoutSetRecordsRefs(
    Expression<bool> Function($$WorkoutSetRecordsTableFilterComposer f) f,
  ) {
    final $$WorkoutSetRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.workoutSetRecords,
      getReferencedColumn: (t) => t.workoutId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutSetRecordsTableFilterComposer(
            $db: $db,
            $table: $db.workoutSetRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$WorkoutRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutRecordsTable> {
  $$WorkoutRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutRecordsTable> {
  $$WorkoutRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<int> get completedAt => $composableBuilder(
    column: $table.completedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> workoutSetRecordsRefs<T extends Object>(
    Expression<T> Function($$WorkoutSetRecordsTableAnnotationComposer a) f,
  ) {
    final $$WorkoutSetRecordsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.workoutSetRecords,
          getReferencedColumn: (t) => t.workoutId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WorkoutSetRecordsTableAnnotationComposer(
                $db: $db,
                $table: $db.workoutSetRecords,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WorkoutRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutRecordsTable,
          WorkoutRecord,
          $$WorkoutRecordsTableFilterComposer,
          $$WorkoutRecordsTableOrderingComposer,
          $$WorkoutRecordsTableAnnotationComposer,
          $$WorkoutRecordsTableCreateCompanionBuilder,
          $$WorkoutRecordsTableUpdateCompanionBuilder,
          (WorkoutRecord, $$WorkoutRecordsTableReferences),
          WorkoutRecord,
          PrefetchHooks Function({bool profileId, bool workoutSetRecordsRefs})
        > {
  $$WorkoutRecordsTableTableManager(
    _$AppDatabase db,
    $WorkoutRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDateKey = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int?> startedAt = const Value.absent(),
                Value<int?> completedAt = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutRecordsCompanion(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                title: title,
                status: status,
                startedAt: startedAt,
                completedAt: completedAt,
                durationSec: durationSec,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDateKey,
                required String title,
                Value<String> status = const Value.absent(),
                Value<int?> startedAt = const Value.absent(),
                Value<int?> completedAt = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => WorkoutRecordsCompanion.insert(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                title: title,
                status: status,
                startedAt: startedAt,
                completedAt: completedAt,
                durationSec: durationSec,
                notes: notes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkoutRecordsTable, WorkoutRecord>(table),
                  $$WorkoutRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profileId = false, workoutSetRecordsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (workoutSetRecordsRefs) db.workoutSetRecords,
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
                        if (profileId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$WorkoutRecordsTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$WorkoutRecordsTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (workoutSetRecordsRefs)
                        await $_getPrefetchedDataByColumns<
                          WorkoutRecord,
                          $WorkoutRecordsTable,
                          WorkoutSetRecord,
                          $WorkoutSetRecordsTable
                        >(
                          currentTable: table,
                          referencedTable: $$WorkoutRecordsTableReferences
                              ._workoutSetRecordsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$WorkoutRecordsTableReferences(
                                db,
                                table,
                                p0,
                              ).workoutSetRecordsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'workout_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$WorkoutRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutRecordsTable,
      WorkoutRecord,
      $$WorkoutRecordsTableFilterComposer,
      $$WorkoutRecordsTableOrderingComposer,
      $$WorkoutRecordsTableAnnotationComposer,
      $$WorkoutRecordsTableCreateCompanionBuilder,
      $$WorkoutRecordsTableUpdateCompanionBuilder,
      (WorkoutRecord, $$WorkoutRecordsTableReferences),
      WorkoutRecord,
      PrefetchHooks Function({bool profileId, bool workoutSetRecordsRefs})
    >;
typedef $$WorkoutSetRecordsTableCreateCompanionBuilder =
    WorkoutSetRecordsCompanion Function({
      required String id,
      required String profileId,
      required String workoutId,
      Value<String?> exerciseId,
      required String exerciseNameSnapshot,
      Value<int> exerciseOrder,
      Value<int> setOrder,
      Value<int?> reps,
      Value<double?> weightKg,
      Value<int?> durationSec,
      Value<int?> restSec,
      Value<bool> isCompleted,
      Value<String?> notes,
      Value<int> rowid,
    });
typedef $$WorkoutSetRecordsTableUpdateCompanionBuilder =
    WorkoutSetRecordsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> workoutId,
      Value<String?> exerciseId,
      Value<String> exerciseNameSnapshot,
      Value<int> exerciseOrder,
      Value<int> setOrder,
      Value<int?> reps,
      Value<double?> weightKg,
      Value<int?> durationSec,
      Value<int?> restSec,
      Value<bool> isCompleted,
      Value<String?> notes,
      Value<int> rowid,
    });

final class $$WorkoutSetRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WorkoutSetRecordsTable,
          WorkoutSetRecord
        > {
  $$WorkoutSetRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('workout_set_records__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $WorkoutRecordsTable _workoutIdTable(_$AppDatabase db) => db
      .workoutRecords
      .createAlias('workout_set_records__workout_id__workout_records__id');

  $$WorkoutRecordsTableProcessedTableManager get workoutId {
    final $_column = $_itemColumn<String>('workout_id')!;

    final manager = $$WorkoutRecordsTableTableManager(
      $_db,
      $_db.workoutRecords,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_workoutIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ExercisesTable _exerciseIdTable(_$AppDatabase db) => db.exercises
      .createAlias('workout_set_records__exercise_id__exercises__id');

  $$ExercisesTableProcessedTableManager? get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id');
    if ($_column == null) return null;
    final manager = $$ExercisesTableTableManager(
      $_db,
      $_db.exercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$WorkoutSetRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $WorkoutSetRecordsTable> {
  $$WorkoutSetRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get exerciseNameSnapshot => $composableBuilder(
    column: $table.exerciseNameSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get setOrder => $composableBuilder(
    column: $table.setOrder,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorkoutRecordsTableFilterComposer get workoutId {
    final $$WorkoutRecordsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workoutRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutRecordsTableFilterComposer(
            $db: $db,
            $table: $db.workoutRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableFilterComposer get exerciseId {
    final $$ExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableFilterComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $WorkoutSetRecordsTable> {
  $$WorkoutSetRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get exerciseNameSnapshot => $composableBuilder(
    column: $table.exerciseNameSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get setOrder => $composableBuilder(
    column: $table.setOrder,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get weightKg => $composableBuilder(
    column: $table.weightKg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSec => $composableBuilder(
    column: $table.restSec,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorkoutRecordsTableOrderingComposer get workoutId {
    final $$WorkoutRecordsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workoutRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutRecordsTableOrderingComposer(
            $db: $db,
            $table: $db.workoutRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableOrderingComposer get exerciseId {
    final $$ExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WorkoutSetRecordsTable> {
  $$WorkoutSetRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get exerciseNameSnapshot => $composableBuilder(
    column: $table.exerciseNameSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<int> get exerciseOrder => $composableBuilder(
    column: $table.exerciseOrder,
    builder: (column) => column,
  );

  GeneratedColumn<int> get setOrder =>
      $composableBuilder(column: $table.setOrder, builder: (column) => column);

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<double> get weightKg =>
      $composableBuilder(column: $table.weightKg, builder: (column) => column);

  GeneratedColumn<int> get durationSec => $composableBuilder(
    column: $table.durationSec,
    builder: (column) => column,
  );

  GeneratedColumn<int> get restSec =>
      $composableBuilder(column: $table.restSec, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$WorkoutRecordsTableAnnotationComposer get workoutId {
    final $$WorkoutRecordsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.workoutId,
      referencedTable: $db.workoutRecords,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$WorkoutRecordsTableAnnotationComposer(
            $db: $db,
            $table: $db.workoutRecords,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ExercisesTableAnnotationComposer get exerciseId {
    final $$ExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.exercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.exercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$WorkoutSetRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WorkoutSetRecordsTable,
          WorkoutSetRecord,
          $$WorkoutSetRecordsTableFilterComposer,
          $$WorkoutSetRecordsTableOrderingComposer,
          $$WorkoutSetRecordsTableAnnotationComposer,
          $$WorkoutSetRecordsTableCreateCompanionBuilder,
          $$WorkoutSetRecordsTableUpdateCompanionBuilder,
          (WorkoutSetRecord, $$WorkoutSetRecordsTableReferences),
          WorkoutSetRecord,
          PrefetchHooks Function({
            bool profileId,
            bool workoutId,
            bool exerciseId,
          })
        > {
  $$WorkoutSetRecordsTableTableManager(
    _$AppDatabase db,
    $WorkoutSetRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WorkoutSetRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WorkoutSetRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WorkoutSetRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> workoutId = const Value.absent(),
                Value<String?> exerciseId = const Value.absent(),
                Value<String> exerciseNameSnapshot = const Value.absent(),
                Value<int> exerciseOrder = const Value.absent(),
                Value<int> setOrder = const Value.absent(),
                Value<int?> reps = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<int?> restSec = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetRecordsCompanion(
                id: id,
                profileId: profileId,
                workoutId: workoutId,
                exerciseId: exerciseId,
                exerciseNameSnapshot: exerciseNameSnapshot,
                exerciseOrder: exerciseOrder,
                setOrder: setOrder,
                reps: reps,
                weightKg: weightKg,
                durationSec: durationSec,
                restSec: restSec,
                isCompleted: isCompleted,
                notes: notes,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String workoutId,
                Value<String?> exerciseId = const Value.absent(),
                required String exerciseNameSnapshot,
                Value<int> exerciseOrder = const Value.absent(),
                Value<int> setOrder = const Value.absent(),
                Value<int?> reps = const Value.absent(),
                Value<double?> weightKg = const Value.absent(),
                Value<int?> durationSec = const Value.absent(),
                Value<int?> restSec = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WorkoutSetRecordsCompanion.insert(
                id: id,
                profileId: profileId,
                workoutId: workoutId,
                exerciseId: exerciseId,
                exerciseNameSnapshot: exerciseNameSnapshot,
                exerciseOrder: exerciseOrder,
                setOrder: setOrder,
                reps: reps,
                weightKg: weightKg,
                durationSec: durationSec,
                restSec: restSec,
                isCompleted: isCompleted,
                notes: notes,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WorkoutSetRecordsTable, WorkoutSetRecord>(table),
                  $$WorkoutSetRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({profileId = false, workoutId = false, exerciseId = false}) {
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
                        if (profileId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.profileId,
                            referencedTable: $$WorkoutSetRecordsTableReferences
                                ._profileIdTable(db),
                            referencedColumn: $$WorkoutSetRecordsTableReferences
                                ._profileIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (workoutId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.workoutId,
                            referencedTable: $$WorkoutSetRecordsTableReferences
                                ._workoutIdTable(db),
                            referencedColumn: $$WorkoutSetRecordsTableReferences
                                ._workoutIdTable(db)
                                .id,
                          ) as T;
                        }
                        if (exerciseId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.exerciseId,
                            referencedTable: $$WorkoutSetRecordsTableReferences
                                ._exerciseIdTable(db),
                            referencedColumn: $$WorkoutSetRecordsTableReferences
                                ._exerciseIdTable(db)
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

typedef $$WorkoutSetRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WorkoutSetRecordsTable,
      WorkoutSetRecord,
      $$WorkoutSetRecordsTableFilterComposer,
      $$WorkoutSetRecordsTableOrderingComposer,
      $$WorkoutSetRecordsTableAnnotationComposer,
      $$WorkoutSetRecordsTableCreateCompanionBuilder,
      $$WorkoutSetRecordsTableUpdateCompanionBuilder,
      (WorkoutSetRecord, $$WorkoutSetRecordsTableReferences),
      WorkoutSetRecord,
      PrefetchHooks Function({bool profileId, bool workoutId, bool exerciseId})
    >;
typedef $$SleepRecordsTableCreateCompanionBuilder =
    SleepRecordsCompanion Function({
      required String id,
      required String profileId,
      required String localDateKey,
      Value<int?> bedtimeAt,
      Value<int?> wakeAt,
      Value<int?> durationMin,
      Value<int?> sleepQuality,
      Value<int?> energyLevel,
      Value<String?> recoveryNotes,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$SleepRecordsTableUpdateCompanionBuilder =
    SleepRecordsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDateKey,
      Value<int?> bedtimeAt,
      Value<int?> wakeAt,
      Value<int?> durationMin,
      Value<int?> sleepQuality,
      Value<int?> energyLevel,
      Value<String?> recoveryNotes,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$SleepRecordsTableReferences
    extends BaseReferences<_$AppDatabase, $SleepRecordsTable, SleepRecord> {
  $$SleepRecordsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('sleep_records__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SleepRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepRecordsTable> {
  $$SleepRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get bedtimeAt => $composableBuilder(
    column: $table.bedtimeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get wakeAt => $composableBuilder(
    column: $table.wakeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recoveryNotes => $composableBuilder(
    column: $table.recoveryNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepRecordsTable> {
  $$SleepRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get bedtimeAt => $composableBuilder(
    column: $table.bedtimeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get wakeAt => $composableBuilder(
    column: $table.wakeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recoveryNotes => $composableBuilder(
    column: $table.recoveryNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepRecordsTable> {
  $$SleepRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<int> get bedtimeAt =>
      $composableBuilder(column: $table.bedtimeAt, builder: (column) => column);

  GeneratedColumn<int> get wakeAt =>
      $composableBuilder(column: $table.wakeAt, builder: (column) => column);

  GeneratedColumn<int> get durationMin => $composableBuilder(
    column: $table.durationMin,
    builder: (column) => column,
  );

  GeneratedColumn<int> get sleepQuality => $composableBuilder(
    column: $table.sleepQuality,
    builder: (column) => column,
  );

  GeneratedColumn<int> get energyLevel => $composableBuilder(
    column: $table.energyLevel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recoveryNotes => $composableBuilder(
    column: $table.recoveryNotes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SleepRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepRecordsTable,
          SleepRecord,
          $$SleepRecordsTableFilterComposer,
          $$SleepRecordsTableOrderingComposer,
          $$SleepRecordsTableAnnotationComposer,
          $$SleepRecordsTableCreateCompanionBuilder,
          $$SleepRecordsTableUpdateCompanionBuilder,
          (SleepRecord, $$SleepRecordsTableReferences),
          SleepRecord,
          PrefetchHooks Function({bool profileId})
        > {
  $$SleepRecordsTableTableManager(_$AppDatabase db, $SleepRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDateKey = const Value.absent(),
                Value<int?> bedtimeAt = const Value.absent(),
                Value<int?> wakeAt = const Value.absent(),
                Value<int?> durationMin = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<int?> energyLevel = const Value.absent(),
                Value<String?> recoveryNotes = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SleepRecordsCompanion(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                bedtimeAt: bedtimeAt,
                wakeAt: wakeAt,
                durationMin: durationMin,
                sleepQuality: sleepQuality,
                energyLevel: energyLevel,
                recoveryNotes: recoveryNotes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDateKey,
                Value<int?> bedtimeAt = const Value.absent(),
                Value<int?> wakeAt = const Value.absent(),
                Value<int?> durationMin = const Value.absent(),
                Value<int?> sleepQuality = const Value.absent(),
                Value<int?> energyLevel = const Value.absent(),
                Value<String?> recoveryNotes = const Value.absent(),
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => SleepRecordsCompanion.insert(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                bedtimeAt: bedtimeAt,
                wakeAt: wakeAt,
                durationMin: durationMin,
                sleepQuality: sleepQuality,
                energyLevel: energyLevel,
                recoveryNotes: recoveryNotes,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepRecordsTable, SleepRecord>(table),
                  $$SleepRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$SleepRecordsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$SleepRecordsTableReferences
                            ._profileIdTable(db)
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

typedef $$SleepRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepRecordsTable,
      SleepRecord,
      $$SleepRecordsTableFilterComposer,
      $$SleepRecordsTableOrderingComposer,
      $$SleepRecordsTableAnnotationComposer,
      $$SleepRecordsTableCreateCompanionBuilder,
      $$SleepRecordsTableUpdateCompanionBuilder,
      (SleepRecord, $$SleepRecordsTableReferences),
      SleepRecord,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$ReflectionRecordsTableCreateCompanionBuilder =
    ReflectionRecordsCompanion Function({
      required String id,
      required String profileId,
      required String localDateKey,
      Value<String?> promptKey,
      Value<String?> promptText,
      required String answerText,
      required int createdAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ReflectionRecordsTableUpdateCompanionBuilder =
    ReflectionRecordsCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDateKey,
      Value<String?> promptKey,
      Value<String?> promptText,
      Value<String> answerText,
      Value<int> createdAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$ReflectionRecordsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ReflectionRecordsTable,
          ReflectionRecord
        > {
  $$ReflectionRecordsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('reflection_records__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReflectionRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $ReflectionRecordsTable> {
  $$ReflectionRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promptKey => $composableBuilder(
    column: $table.promptKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get promptText => $composableBuilder(
    column: $table.promptText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReflectionRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $ReflectionRecordsTable> {
  $$ReflectionRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promptKey => $composableBuilder(
    column: $table.promptKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get promptText => $composableBuilder(
    column: $table.promptText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReflectionRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ReflectionRecordsTable> {
  $$ReflectionRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get promptKey =>
      $composableBuilder(column: $table.promptKey, builder: (column) => column);

  GeneratedColumn<String> get promptText => $composableBuilder(
    column: $table.promptText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => column,
  );

  GeneratedColumn<int> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReflectionRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ReflectionRecordsTable,
          ReflectionRecord,
          $$ReflectionRecordsTableFilterComposer,
          $$ReflectionRecordsTableOrderingComposer,
          $$ReflectionRecordsTableAnnotationComposer,
          $$ReflectionRecordsTableCreateCompanionBuilder,
          $$ReflectionRecordsTableUpdateCompanionBuilder,
          (ReflectionRecord, $$ReflectionRecordsTableReferences),
          ReflectionRecord,
          PrefetchHooks Function({bool profileId})
        > {
  $$ReflectionRecordsTableTableManager(
    _$AppDatabase db,
    $ReflectionRecordsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ReflectionRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ReflectionRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ReflectionRecordsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDateKey = const Value.absent(),
                Value<String?> promptKey = const Value.absent(),
                Value<String?> promptText = const Value.absent(),
                Value<String> answerText = const Value.absent(),
                Value<int> createdAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReflectionRecordsCompanion(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                promptKey: promptKey,
                promptText: promptText,
                answerText: answerText,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDateKey,
                Value<String?> promptKey = const Value.absent(),
                Value<String?> promptText = const Value.absent(),
                required String answerText,
                required int createdAt,
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ReflectionRecordsCompanion.insert(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                promptKey: promptKey,
                promptText: promptText,
                answerText: answerText,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReflectionRecordsTable, ReflectionRecord>(table),
                  $$ReflectionRecordsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$ReflectionRecordsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$ReflectionRecordsTableReferences
                            ._profileIdTable(db)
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

typedef $$ReflectionRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ReflectionRecordsTable,
      ReflectionRecord,
      $$ReflectionRecordsTableFilterComposer,
      $$ReflectionRecordsTableOrderingComposer,
      $$ReflectionRecordsTableAnnotationComposer,
      $$ReflectionRecordsTableCreateCompanionBuilder,
      $$ReflectionRecordsTableUpdateCompanionBuilder,
      (ReflectionRecord, $$ReflectionRecordsTableReferences),
      ReflectionRecord,
      PrefetchHooks Function({bool profileId})
    >;
typedef $$AchievementDefinitionsTableCreateCompanionBuilder =
    AchievementDefinitionsCompanion Function({
      required String id,
      required String title,
      required String description,
      required String category,
      required int targetValue,
      Value<bool> isSeed,
      Value<int> rowid,
    });
typedef $$AchievementDefinitionsTableUpdateCompanionBuilder =
    AchievementDefinitionsCompanion Function({
      Value<String> id,
      Value<String> title,
      Value<String> description,
      Value<String> category,
      Value<int> targetValue,
      Value<bool> isSeed,
      Value<int> rowid,
    });

final class $$AchievementDefinitionsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $AchievementDefinitionsTable,
          AchievementDefinition
        > {
  $$AchievementDefinitionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ProfileAchievementsTable,
    List<ProfileAchievement>
  >
  _profileAchievementsRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.profileAchievements,
        aliasName:
            'achievement_definitions__id__profile_achievements__achievement_id',
      );

  $$ProfileAchievementsTableProcessedTableManager get profileAchievementsRefs {
    final manager = $$ProfileAchievementsTableTableManager(
      $_db,
      $_db.profileAchievements,
    ).filter((f) => f.achievementId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _profileAchievementsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$AchievementDefinitionsTableFilterComposer
    extends Composer<_$AppDatabase, $AchievementDefinitionsTable> {
  $$AchievementDefinitionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isSeed => $composableBuilder(
    column: $table.isSeed,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> profileAchievementsRefs(
    Expression<bool> Function($$ProfileAchievementsTableFilterComposer f) f,
  ) {
    final $$ProfileAchievementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.profileAchievements,
      getReferencedColumn: (t) => t.achievementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfileAchievementsTableFilterComposer(
            $db: $db,
            $table: $db.profileAchievements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$AchievementDefinitionsTableOrderingComposer
    extends Composer<_$AppDatabase, $AchievementDefinitionsTable> {
  $$AchievementDefinitionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get category => $composableBuilder(
    column: $table.category,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isSeed => $composableBuilder(
    column: $table.isSeed,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AchievementDefinitionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $AchievementDefinitionsTable> {
  $$AchievementDefinitionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<String> get category =>
      $composableBuilder(column: $table.category, builder: (column) => column);

  GeneratedColumn<int> get targetValue => $composableBuilder(
    column: $table.targetValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isSeed =>
      $composableBuilder(column: $table.isSeed, builder: (column) => column);

  Expression<T> profileAchievementsRefs<T extends Object>(
    Expression<T> Function($$ProfileAchievementsTableAnnotationComposer a) f,
  ) {
    final $$ProfileAchievementsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.profileAchievements,
          getReferencedColumn: (t) => t.achievementId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ProfileAchievementsTableAnnotationComposer(
                $db: $db,
                $table: $db.profileAchievements,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$AchievementDefinitionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AchievementDefinitionsTable,
          AchievementDefinition,
          $$AchievementDefinitionsTableFilterComposer,
          $$AchievementDefinitionsTableOrderingComposer,
          $$AchievementDefinitionsTableAnnotationComposer,
          $$AchievementDefinitionsTableCreateCompanionBuilder,
          $$AchievementDefinitionsTableUpdateCompanionBuilder,
          (AchievementDefinition, $$AchievementDefinitionsTableReferences),
          AchievementDefinition,
          PrefetchHooks Function({bool profileAchievementsRefs})
        > {
  $$AchievementDefinitionsTableTableManager(
    _$AppDatabase db,
    $AchievementDefinitionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AchievementDefinitionsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$AchievementDefinitionsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$AchievementDefinitionsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<String> description = const Value.absent(),
                Value<String> category = const Value.absent(),
                Value<int> targetValue = const Value.absent(),
                Value<bool> isSeed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AchievementDefinitionsCompanion(
                id: id,
                title: title,
                description: description,
                category: category,
                targetValue: targetValue,
                isSeed: isSeed,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String title,
                required String description,
                required String category,
                required int targetValue,
                Value<bool> isSeed = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AchievementDefinitionsCompanion.insert(
                id: id,
                title: title,
                description: description,
                category: category,
                targetValue: targetValue,
                isSeed: isSeed,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $AchievementDefinitionsTable,
                    AchievementDefinition
                  >(table),
                  $$AchievementDefinitionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileAchievementsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (profileAchievementsRefs) db.profileAchievements,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (profileAchievementsRefs)
                    await $_getPrefetchedDataByColumns<
                      AchievementDefinition,
                      $AchievementDefinitionsTable,
                      ProfileAchievement,
                      $ProfileAchievementsTable
                    >(
                      currentTable: table,
                      referencedTable: $$AchievementDefinitionsTableReferences
                          ._profileAchievementsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$AchievementDefinitionsTableReferences(
                            db,
                            table,
                            p0,
                          ).profileAchievementsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'achievement_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$AchievementDefinitionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AchievementDefinitionsTable,
      AchievementDefinition,
      $$AchievementDefinitionsTableFilterComposer,
      $$AchievementDefinitionsTableOrderingComposer,
      $$AchievementDefinitionsTableAnnotationComposer,
      $$AchievementDefinitionsTableCreateCompanionBuilder,
      $$AchievementDefinitionsTableUpdateCompanionBuilder,
      (AchievementDefinition, $$AchievementDefinitionsTableReferences),
      AchievementDefinition,
      PrefetchHooks Function({bool profileAchievementsRefs})
    >;
typedef $$ProfileAchievementsTableCreateCompanionBuilder =
    ProfileAchievementsCompanion Function({
      required String profileId,
      required String achievementId,
      Value<int> progressValue,
      Value<bool> isUnlocked,
      Value<int?> unlockedAt,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$ProfileAchievementsTableUpdateCompanionBuilder =
    ProfileAchievementsCompanion Function({
      Value<String> profileId,
      Value<String> achievementId,
      Value<int> progressValue,
      Value<bool> isUnlocked,
      Value<int?> unlockedAt,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$ProfileAchievementsTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ProfileAchievementsTable,
          ProfileAchievement
        > {
  $$ProfileAchievementsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) =>
      db.profiles.createAlias('profile_achievements__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $AchievementDefinitionsTable _achievementIdTable(_$AppDatabase db) =>
      db.achievementDefinitions.createAlias(
        'profile_achievements__achievement_id__achievement_definitions__id',
      );

  $$AchievementDefinitionsTableProcessedTableManager get achievementId {
    final $_column = $_itemColumn<String>('achievement_id')!;

    final manager = $$AchievementDefinitionsTableTableManager(
      $_db,
      $_db.achievementDefinitions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_achievementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ProfileAchievementsTableFilterComposer
    extends Composer<_$AppDatabase, $ProfileAchievementsTable> {
  $$ProfileAchievementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get progressValue => $composableBuilder(
    column: $table.progressValue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isUnlocked => $composableBuilder(
    column: $table.isUnlocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AchievementDefinitionsTableFilterComposer get achievementId {
    final $$AchievementDefinitionsTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.achievementId,
          referencedTable: $db.achievementDefinitions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AchievementDefinitionsTableFilterComposer(
                $db: $db,
                $table: $db.achievementDefinitions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProfileAchievementsTableOrderingComposer
    extends Composer<_$AppDatabase, $ProfileAchievementsTable> {
  $$ProfileAchievementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get progressValue => $composableBuilder(
    column: $table.progressValue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isUnlocked => $composableBuilder(
    column: $table.isUnlocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AchievementDefinitionsTableOrderingComposer get achievementId {
    final $$AchievementDefinitionsTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.achievementId,
          referencedTable: $db.achievementDefinitions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AchievementDefinitionsTableOrderingComposer(
                $db: $db,
                $table: $db.achievementDefinitions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProfileAchievementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProfileAchievementsTable> {
  $$ProfileAchievementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get progressValue => $composableBuilder(
    column: $table.progressValue,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isUnlocked => $composableBuilder(
    column: $table.isUnlocked,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unlockedAt => $composableBuilder(
    column: $table.unlockedAt,
    builder: (column) => column,
  );

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$AchievementDefinitionsTableAnnotationComposer get achievementId {
    final $$AchievementDefinitionsTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.achievementId,
          referencedTable: $db.achievementDefinitions,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$AchievementDefinitionsTableAnnotationComposer(
                $db: $db,
                $table: $db.achievementDefinitions,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ProfileAchievementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProfileAchievementsTable,
          ProfileAchievement,
          $$ProfileAchievementsTableFilterComposer,
          $$ProfileAchievementsTableOrderingComposer,
          $$ProfileAchievementsTableAnnotationComposer,
          $$ProfileAchievementsTableCreateCompanionBuilder,
          $$ProfileAchievementsTableUpdateCompanionBuilder,
          (ProfileAchievement, $$ProfileAchievementsTableReferences),
          ProfileAchievement,
          PrefetchHooks Function({bool profileId, bool achievementId})
        > {
  $$ProfileAchievementsTableTableManager(
    _$AppDatabase db,
    $ProfileAchievementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProfileAchievementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProfileAchievementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ProfileAchievementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> profileId = const Value.absent(),
                Value<String> achievementId = const Value.absent(),
                Value<int> progressValue = const Value.absent(),
                Value<bool> isUnlocked = const Value.absent(),
                Value<int?> unlockedAt = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProfileAchievementsCompanion(
                profileId: profileId,
                achievementId: achievementId,
                progressValue: progressValue,
                isUnlocked: isUnlocked,
                unlockedAt: unlockedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String profileId,
                required String achievementId,
                Value<int> progressValue = const Value.absent(),
                Value<bool> isUnlocked = const Value.absent(),
                Value<int?> unlockedAt = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => ProfileAchievementsCompanion.insert(
                profileId: profileId,
                achievementId: achievementId,
                progressValue: progressValue,
                isUnlocked: isUnlocked,
                unlockedAt: unlockedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProfileAchievementsTable, ProfileAchievement>(
                    table,
                  ),
                  $$ProfileAchievementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false, achievementId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable: $$ProfileAchievementsTableReferences
                            ._profileIdTable(db),
                        referencedColumn: $$ProfileAchievementsTableReferences
                            ._profileIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (achievementId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.achievementId,
                        referencedTable: $$ProfileAchievementsTableReferences
                            ._achievementIdTable(db),
                        referencedColumn: $$ProfileAchievementsTableReferences
                            ._achievementIdTable(db)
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

typedef $$ProfileAchievementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProfileAchievementsTable,
      ProfileAchievement,
      $$ProfileAchievementsTableFilterComposer,
      $$ProfileAchievementsTableOrderingComposer,
      $$ProfileAchievementsTableAnnotationComposer,
      $$ProfileAchievementsTableCreateCompanionBuilder,
      $$ProfileAchievementsTableUpdateCompanionBuilder,
      (ProfileAchievement, $$ProfileAchievementsTableReferences),
      ProfileAchievement,
      PrefetchHooks Function({bool profileId, bool achievementId})
    >;
typedef $$DisciplineCalendarEntriesTableCreateCompanionBuilder =
    DisciplineCalendarEntriesCompanion Function({
      required String id,
      required String profileId,
      required String localDateKey,
      required String activityType,
      Value<bool> isRestDay,
      Value<bool> isCompleted,
      Value<String?> notes,
      required int updatedAt,
      Value<int> rowid,
    });
typedef $$DisciplineCalendarEntriesTableUpdateCompanionBuilder =
    DisciplineCalendarEntriesCompanion Function({
      Value<String> id,
      Value<String> profileId,
      Value<String> localDateKey,
      Value<String> activityType,
      Value<bool> isRestDay,
      Value<bool> isCompleted,
      Value<String?> notes,
      Value<int> updatedAt,
      Value<int> rowid,
    });

final class $$DisciplineCalendarEntriesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $DisciplineCalendarEntriesTable,
          DisciplineCalendarEntry
        > {
  $$DisciplineCalendarEntriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $ProfilesTable _profileIdTable(_$AppDatabase db) => db.profiles
      .createAlias('discipline_calendar_entries__profile_id__profiles__id');

  $$ProfilesTableProcessedTableManager get profileId {
    final $_column = $_itemColumn<String>('profile_id')!;

    final manager = $$ProfilesTableTableManager(
      $_db,
      $_db.profiles,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_profileIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DisciplineCalendarEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DisciplineCalendarEntriesTable> {
  $$DisciplineCalendarEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get activityType => $composableBuilder(
    column: $table.activityType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRestDay => $composableBuilder(
    column: $table.isRestDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ProfilesTableFilterComposer get profileId {
    final $$ProfilesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableFilterComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DisciplineCalendarEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DisciplineCalendarEntriesTable> {
  $$DisciplineCalendarEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get activityType => $composableBuilder(
    column: $table.activityType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRestDay => $composableBuilder(
    column: $table.isRestDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ProfilesTableOrderingComposer get profileId {
    final $$ProfilesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableOrderingComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DisciplineCalendarEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DisciplineCalendarEntriesTable> {
  $$DisciplineCalendarEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDateKey => $composableBuilder(
    column: $table.localDateKey,
    builder: (column) => column,
  );

  GeneratedColumn<String> get activityType => $composableBuilder(
    column: $table.activityType,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRestDay =>
      $composableBuilder(column: $table.isRestDay, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
    column: $table.isCompleted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);

  GeneratedColumn<int> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ProfilesTableAnnotationComposer get profileId {
    final $$ProfilesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.profileId,
      referencedTable: $db.profiles,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ProfilesTableAnnotationComposer(
            $db: $db,
            $table: $db.profiles,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DisciplineCalendarEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DisciplineCalendarEntriesTable,
          DisciplineCalendarEntry,
          $$DisciplineCalendarEntriesTableFilterComposer,
          $$DisciplineCalendarEntriesTableOrderingComposer,
          $$DisciplineCalendarEntriesTableAnnotationComposer,
          $$DisciplineCalendarEntriesTableCreateCompanionBuilder,
          $$DisciplineCalendarEntriesTableUpdateCompanionBuilder,
          (DisciplineCalendarEntry, $$DisciplineCalendarEntriesTableReferences),
          DisciplineCalendarEntry,
          PrefetchHooks Function({bool profileId})
        > {
  $$DisciplineCalendarEntriesTableTableManager(
    _$AppDatabase db,
    $DisciplineCalendarEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DisciplineCalendarEntriesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$DisciplineCalendarEntriesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$DisciplineCalendarEntriesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> profileId = const Value.absent(),
                Value<String> localDateKey = const Value.absent(),
                Value<String> activityType = const Value.absent(),
                Value<bool> isRestDay = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                Value<int> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DisciplineCalendarEntriesCompanion(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                activityType: activityType,
                isRestDay: isRestDay,
                isCompleted: isCompleted,
                notes: notes,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String profileId,
                required String localDateKey,
                required String activityType,
                Value<bool> isRestDay = const Value.absent(),
                Value<bool> isCompleted = const Value.absent(),
                Value<String?> notes = const Value.absent(),
                required int updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => DisciplineCalendarEntriesCompanion.insert(
                id: id,
                profileId: profileId,
                localDateKey: localDateKey,
                activityType: activityType,
                isRestDay: isRestDay,
                isCompleted: isCompleted,
                notes: notes,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $DisciplineCalendarEntriesTable,
                    DisciplineCalendarEntry
                  >(table),
                  $$DisciplineCalendarEntriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({profileId = false}) {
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
                    if (profileId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.profileId,
                        referencedTable:
                            $$DisciplineCalendarEntriesTableReferences
                                ._profileIdTable(db),
                        referencedColumn:
                            $$DisciplineCalendarEntriesTableReferences
                                ._profileIdTable(db)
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

typedef $$DisciplineCalendarEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DisciplineCalendarEntriesTable,
      DisciplineCalendarEntry,
      $$DisciplineCalendarEntriesTableFilterComposer,
      $$DisciplineCalendarEntriesTableOrderingComposer,
      $$DisciplineCalendarEntriesTableAnnotationComposer,
      $$DisciplineCalendarEntriesTableCreateCompanionBuilder,
      $$DisciplineCalendarEntriesTableUpdateCompanionBuilder,
      (DisciplineCalendarEntry, $$DisciplineCalendarEntriesTableReferences),
      DisciplineCalendarEntry,
      PrefetchHooks Function({bool profileId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$ProfilesTableTableManager get profiles =>
      $$ProfilesTableTableManager(_db, _db.profiles);
  $$ProfileSettingsTableTableManager get profileSettings =>
      $$ProfileSettingsTableTableManager(_db, _db.profileSettings);
  $$FoodsTableTableManager get foods =>
      $$FoodsTableTableManager(_db, _db.foods);
  $$MealRecordsTableTableManager get mealRecords =>
      $$MealRecordsTableTableManager(_db, _db.mealRecords);
  $$MealEntriesTableTableManager get mealEntries =>
      $$MealEntriesTableTableManager(_db, _db.mealEntries);
  $$HydrationRecordsTableTableManager get hydrationRecords =>
      $$HydrationRecordsTableTableManager(_db, _db.hydrationRecords);
  $$HydrationGoalHistoryTableTableManager get hydrationGoalHistory =>
      $$HydrationGoalHistoryTableTableManager(_db, _db.hydrationGoalHistory);
  $$HydrationReminderSettingsTableTableManager get hydrationReminderSettings =>
      $$HydrationReminderSettingsTableTableManager(
        _db,
        _db.hydrationReminderSettings,
      );
  $$ExercisesTableTableManager get exercises =>
      $$ExercisesTableTableManager(_db, _db.exercises);
  $$WorkoutRecordsTableTableManager get workoutRecords =>
      $$WorkoutRecordsTableTableManager(_db, _db.workoutRecords);
  $$WorkoutSetRecordsTableTableManager get workoutSetRecords =>
      $$WorkoutSetRecordsTableTableManager(_db, _db.workoutSetRecords);
  $$SleepRecordsTableTableManager get sleepRecords =>
      $$SleepRecordsTableTableManager(_db, _db.sleepRecords);
  $$ReflectionRecordsTableTableManager get reflectionRecords =>
      $$ReflectionRecordsTableTableManager(_db, _db.reflectionRecords);
  $$AchievementDefinitionsTableTableManager get achievementDefinitions =>
      $$AchievementDefinitionsTableTableManager(
        _db,
        _db.achievementDefinitions,
      );
  $$ProfileAchievementsTableTableManager get profileAchievements =>
      $$ProfileAchievementsTableTableManager(_db, _db.profileAchievements);
  $$DisciplineCalendarEntriesTableTableManager get disciplineCalendarEntries =>
      $$DisciplineCalendarEntriesTableTableManager(
        _db,
        _db.disciplineCalendarEntries,
      );
}
