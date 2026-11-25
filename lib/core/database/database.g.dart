// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $CategoriasTableTable extends CategoriasTable
    with TableInfo<$CategoriasTableTable, CategoriasTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriasTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<String> criadoEm = GeneratedColumn<String>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().toIso8601String(),
  );
  static const VerificationMeta _nomeMeta = const VerificationMeta('nome');
  @override
  late final GeneratedColumn<String> nome = GeneratedColumn<String>(
    'nome',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    check: () => tipo.isIn(['RECEITA', 'DESPESA']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _iconeMeta = const VerificationMeta('icone');
  @override
  late final GeneratedColumn<String> icone = GeneratedColumn<String>(
    'icone',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _corMeta = const VerificationMeta('cor');
  @override
  late final GeneratedColumn<String> cor = GeneratedColumn<String>(
    'cor',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ativaMeta = const VerificationMeta('ativa');
  @override
  late final GeneratedColumn<bool> ativa = GeneratedColumn<bool>(
    'ativa',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativa" IN (0, 1))',
    ),
    clientDefault: () => true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    nome,
    tipo,
    icone,
    cor,
    ativa,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categorias';
  @override
  VerificationContext validateIntegrity(
    Insertable<CategoriasTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('nome')) {
      context.handle(
        _nomeMeta,
        nome.isAcceptableOrUnknown(data['nome']!, _nomeMeta),
      );
    } else if (isInserting) {
      context.missing(_nomeMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('icone')) {
      context.handle(
        _iconeMeta,
        icone.isAcceptableOrUnknown(data['icone']!, _iconeMeta),
      );
    }
    if (data.containsKey('cor')) {
      context.handle(
        _corMeta,
        cor.isAcceptableOrUnknown(data['cor']!, _corMeta),
      );
    }
    if (data.containsKey('ativa')) {
      context.handle(
        _ativaMeta,
        ativa.isAcceptableOrUnknown(data['ativa']!, _ativaMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CategoriasTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CategoriasTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}criado_em'],
      )!,
      nome: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}nome'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      icone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}icone'],
      ),
      cor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cor'],
      ),
      ativa: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ativa'],
      )!,
    );
  }

  @override
  $CategoriasTableTable createAlias(String alias) {
    return $CategoriasTableTable(attachedDatabase, alias);
  }
}

class CategoriasTableData extends DataClass
    implements Insertable<CategoriasTableData> {
  final int id;
  final String criadoEm;
  final String nome;
  final String tipo;
  final String? icone;
  final String? cor;
  final bool ativa;
  const CategoriasTableData({
    required this.id,
    required this.criadoEm,
    required this.nome,
    required this.tipo,
    this.icone,
    this.cor,
    required this.ativa,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['criado_em'] = Variable<String>(criadoEm);
    map['nome'] = Variable<String>(nome);
    map['tipo'] = Variable<String>(tipo);
    if (!nullToAbsent || icone != null) {
      map['icone'] = Variable<String>(icone);
    }
    if (!nullToAbsent || cor != null) {
      map['cor'] = Variable<String>(cor);
    }
    map['ativa'] = Variable<bool>(ativa);
    return map;
  }

  CategoriasTableCompanion toCompanion(bool nullToAbsent) {
    return CategoriasTableCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      nome: Value(nome),
      tipo: Value(tipo),
      icone: icone == null && nullToAbsent
          ? const Value.absent()
          : Value(icone),
      cor: cor == null && nullToAbsent ? const Value.absent() : Value(cor),
      ativa: Value(ativa),
    );
  }

  factory CategoriasTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CategoriasTableData(
      id: serializer.fromJson<int>(json['id']),
      criadoEm: serializer.fromJson<String>(json['criadoEm']),
      nome: serializer.fromJson<String>(json['nome']),
      tipo: serializer.fromJson<String>(json['tipo']),
      icone: serializer.fromJson<String?>(json['icone']),
      cor: serializer.fromJson<String?>(json['cor']),
      ativa: serializer.fromJson<bool>(json['ativa']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'criadoEm': serializer.toJson<String>(criadoEm),
      'nome': serializer.toJson<String>(nome),
      'tipo': serializer.toJson<String>(tipo),
      'icone': serializer.toJson<String?>(icone),
      'cor': serializer.toJson<String?>(cor),
      'ativa': serializer.toJson<bool>(ativa),
    };
  }

  CategoriasTableData copyWith({
    int? id,
    String? criadoEm,
    String? nome,
    String? tipo,
    Value<String?> icone = const Value.absent(),
    Value<String?> cor = const Value.absent(),
    bool? ativa,
  }) => CategoriasTableData(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    nome: nome ?? this.nome,
    tipo: tipo ?? this.tipo,
    icone: icone.present ? icone.value : this.icone,
    cor: cor.present ? cor.value : this.cor,
    ativa: ativa ?? this.ativa,
  );
  CategoriasTableData copyWithCompanion(CategoriasTableCompanion data) {
    return CategoriasTableData(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      nome: data.nome.present ? data.nome.value : this.nome,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      icone: data.icone.present ? data.icone.value : this.icone,
      cor: data.cor.present ? data.cor.value : this.cor,
      ativa: data.ativa.present ? data.ativa.value : this.ativa,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasTableData(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('nome: $nome, ')
          ..write('tipo: $tipo, ')
          ..write('icone: $icone, ')
          ..write('cor: $cor, ')
          ..write('ativa: $ativa')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, criadoEm, nome, tipo, icone, cor, ativa);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CategoriasTableData &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.nome == this.nome &&
          other.tipo == this.tipo &&
          other.icone == this.icone &&
          other.cor == this.cor &&
          other.ativa == this.ativa);
}

class CategoriasTableCompanion extends UpdateCompanion<CategoriasTableData> {
  final Value<int> id;
  final Value<String> criadoEm;
  final Value<String> nome;
  final Value<String> tipo;
  final Value<String?> icone;
  final Value<String?> cor;
  final Value<bool> ativa;
  const CategoriasTableCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.nome = const Value.absent(),
    this.tipo = const Value.absent(),
    this.icone = const Value.absent(),
    this.cor = const Value.absent(),
    this.ativa = const Value.absent(),
  });
  CategoriasTableCompanion.insert({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    required String nome,
    required String tipo,
    this.icone = const Value.absent(),
    this.cor = const Value.absent(),
    this.ativa = const Value.absent(),
  }) : nome = Value(nome),
       tipo = Value(tipo);
  static Insertable<CategoriasTableData> custom({
    Expression<int>? id,
    Expression<String>? criadoEm,
    Expression<String>? nome,
    Expression<String>? tipo,
    Expression<String>? icone,
    Expression<String>? cor,
    Expression<bool>? ativa,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (nome != null) 'nome': nome,
      if (tipo != null) 'tipo': tipo,
      if (icone != null) 'icone': icone,
      if (cor != null) 'cor': cor,
      if (ativa != null) 'ativa': ativa,
    });
  }

  CategoriasTableCompanion copyWith({
    Value<int>? id,
    Value<String>? criadoEm,
    Value<String>? nome,
    Value<String>? tipo,
    Value<String?>? icone,
    Value<String?>? cor,
    Value<bool>? ativa,
  }) {
    return CategoriasTableCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      nome: nome ?? this.nome,
      tipo: tipo ?? this.tipo,
      icone: icone ?? this.icone,
      cor: cor ?? this.cor,
      ativa: ativa ?? this.ativa,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<String>(criadoEm.value);
    }
    if (nome.present) {
      map['nome'] = Variable<String>(nome.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (icone.present) {
      map['icone'] = Variable<String>(icone.value);
    }
    if (cor.present) {
      map['cor'] = Variable<String>(cor.value);
    }
    if (ativa.present) {
      map['ativa'] = Variable<bool>(ativa.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriasTableCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('nome: $nome, ')
          ..write('tipo: $tipo, ')
          ..write('icone: $icone, ')
          ..write('cor: $cor, ')
          ..write('ativa: $ativa')
          ..write(')'))
        .toString();
  }
}

class $LancamentosTableTable extends LancamentosTable
    with TableInfo<$LancamentosTableTable, LancamentosTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LancamentosTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<String> criadoEm = GeneratedColumn<String>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().toIso8601String(),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _tipoMeta = const VerificationMeta('tipo');
  @override
  late final GeneratedColumn<String> tipo = GeneratedColumn<String>(
    'tipo',
    aliasedName,
    false,
    check: () => tipo.isIn(['RECEITA', 'DESPESA']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorCentavosMeta = const VerificationMeta(
    'valorCentavos',
  );
  @override
  late final GeneratedColumn<int> valorCentavos = GeneratedColumn<int>(
    'valor_centavos',
    aliasedName,
    false,
    check: () => ComparableExpr(valorCentavos).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataMeta = const VerificationMeta('data');
  @override
  late final GeneratedColumn<String> data = GeneratedColumn<String>(
    'data',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _observacaoMeta = const VerificationMeta(
    'observacao',
  );
  @override
  late final GeneratedColumn<String> observacao = GeneratedColumn<String>(
    'observacao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<String> atualizadoEm = GeneratedColumn<String>(
    'atualizado_em',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    categoriaId,
    descricao,
    tipo,
    valorCentavos,
    data,
    observacao,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lancamentos';
  @override
  VerificationContext validateIntegrity(
    Insertable<LancamentosTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('tipo')) {
      context.handle(
        _tipoMeta,
        tipo.isAcceptableOrUnknown(data['tipo']!, _tipoMeta),
      );
    } else if (isInserting) {
      context.missing(_tipoMeta);
    }
    if (data.containsKey('valor_centavos')) {
      context.handle(
        _valorCentavosMeta,
        valorCentavos.isAcceptableOrUnknown(
          data['valor_centavos']!,
          _valorCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_valorCentavosMeta);
    }
    if (data.containsKey('data')) {
      context.handle(
        _dataMeta,
        this.data.isAcceptableOrUnknown(data['data']!, _dataMeta),
      );
    } else if (isInserting) {
      context.missing(_dataMeta);
    }
    if (data.containsKey('observacao')) {
      context.handle(
        _observacaoMeta,
        observacao.isAcceptableOrUnknown(data['observacao']!, _observacaoMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LancamentosTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LancamentosTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}criado_em'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      )!,
      tipo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tipo'],
      )!,
      valorCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}valor_centavos'],
      )!,
      data: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data'],
      )!,
      observacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacao'],
      ),
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}atualizado_em'],
      ),
    );
  }

  @override
  $LancamentosTableTable createAlias(String alias) {
    return $LancamentosTableTable(attachedDatabase, alias);
  }
}

class LancamentosTableData extends DataClass
    implements Insertable<LancamentosTableData> {
  final int id;
  final String criadoEm;
  final int categoriaId;
  final String descricao;
  final String tipo;
  final int valorCentavos;
  final String data;
  final String? observacao;
  final String? atualizadoEm;
  const LancamentosTableData({
    required this.id,
    required this.criadoEm,
    required this.categoriaId,
    required this.descricao,
    required this.tipo,
    required this.valorCentavos,
    required this.data,
    this.observacao,
    this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['criado_em'] = Variable<String>(criadoEm);
    map['categoria_id'] = Variable<int>(categoriaId);
    map['descricao'] = Variable<String>(descricao);
    map['tipo'] = Variable<String>(tipo);
    map['valor_centavos'] = Variable<int>(valorCentavos);
    map['data'] = Variable<String>(data);
    if (!nullToAbsent || observacao != null) {
      map['observacao'] = Variable<String>(observacao);
    }
    if (!nullToAbsent || atualizadoEm != null) {
      map['atualizado_em'] = Variable<String>(atualizadoEm);
    }
    return map;
  }

  LancamentosTableCompanion toCompanion(bool nullToAbsent) {
    return LancamentosTableCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      categoriaId: Value(categoriaId),
      descricao: Value(descricao),
      tipo: Value(tipo),
      valorCentavos: Value(valorCentavos),
      data: Value(data),
      observacao: observacao == null && nullToAbsent
          ? const Value.absent()
          : Value(observacao),
      atualizadoEm: atualizadoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(atualizadoEm),
    );
  }

  factory LancamentosTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LancamentosTableData(
      id: serializer.fromJson<int>(json['id']),
      criadoEm: serializer.fromJson<String>(json['criadoEm']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      descricao: serializer.fromJson<String>(json['descricao']),
      tipo: serializer.fromJson<String>(json['tipo']),
      valorCentavos: serializer.fromJson<int>(json['valorCentavos']),
      data: serializer.fromJson<String>(json['data']),
      observacao: serializer.fromJson<String?>(json['observacao']),
      atualizadoEm: serializer.fromJson<String?>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'criadoEm': serializer.toJson<String>(criadoEm),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'descricao': serializer.toJson<String>(descricao),
      'tipo': serializer.toJson<String>(tipo),
      'valorCentavos': serializer.toJson<int>(valorCentavos),
      'data': serializer.toJson<String>(data),
      'observacao': serializer.toJson<String?>(observacao),
      'atualizadoEm': serializer.toJson<String?>(atualizadoEm),
    };
  }

  LancamentosTableData copyWith({
    int? id,
    String? criadoEm,
    int? categoriaId,
    String? descricao,
    String? tipo,
    int? valorCentavos,
    String? data,
    Value<String?> observacao = const Value.absent(),
    Value<String?> atualizadoEm = const Value.absent(),
  }) => LancamentosTableData(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    categoriaId: categoriaId ?? this.categoriaId,
    descricao: descricao ?? this.descricao,
    tipo: tipo ?? this.tipo,
    valorCentavos: valorCentavos ?? this.valorCentavos,
    data: data ?? this.data,
    observacao: observacao.present ? observacao.value : this.observacao,
    atualizadoEm: atualizadoEm.present ? atualizadoEm.value : this.atualizadoEm,
  );
  LancamentosTableData copyWithCompanion(LancamentosTableCompanion data) {
    return LancamentosTableData(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      tipo: data.tipo.present ? data.tipo.value : this.tipo,
      valorCentavos: data.valorCentavos.present
          ? data.valorCentavos.value
          : this.valorCentavos,
      data: data.data.present ? data.data.value : this.data,
      observacao: data.observacao.present
          ? data.observacao.value
          : this.observacao,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LancamentosTableData(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('descricao: $descricao, ')
          ..write('tipo: $tipo, ')
          ..write('valorCentavos: $valorCentavos, ')
          ..write('data: $data, ')
          ..write('observacao: $observacao, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    categoriaId,
    descricao,
    tipo,
    valorCentavos,
    data,
    observacao,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LancamentosTableData &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.categoriaId == this.categoriaId &&
          other.descricao == this.descricao &&
          other.tipo == this.tipo &&
          other.valorCentavos == this.valorCentavos &&
          other.data == this.data &&
          other.observacao == this.observacao &&
          other.atualizadoEm == this.atualizadoEm);
}

class LancamentosTableCompanion extends UpdateCompanion<LancamentosTableData> {
  final Value<int> id;
  final Value<String> criadoEm;
  final Value<int> categoriaId;
  final Value<String> descricao;
  final Value<String> tipo;
  final Value<int> valorCentavos;
  final Value<String> data;
  final Value<String?> observacao;
  final Value<String?> atualizadoEm;
  const LancamentosTableCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.tipo = const Value.absent(),
    this.valorCentavos = const Value.absent(),
    this.data = const Value.absent(),
    this.observacao = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  LancamentosTableCompanion.insert({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    required int categoriaId,
    required String descricao,
    required String tipo,
    required int valorCentavos,
    required String data,
    this.observacao = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : categoriaId = Value(categoriaId),
       descricao = Value(descricao),
       tipo = Value(tipo),
       valorCentavos = Value(valorCentavos),
       data = Value(data);
  static Insertable<LancamentosTableData> custom({
    Expression<int>? id,
    Expression<String>? criadoEm,
    Expression<int>? categoriaId,
    Expression<String>? descricao,
    Expression<String>? tipo,
    Expression<int>? valorCentavos,
    Expression<String>? data,
    Expression<String>? observacao,
    Expression<String>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (descricao != null) 'descricao': descricao,
      if (tipo != null) 'tipo': tipo,
      if (valorCentavos != null) 'valor_centavos': valorCentavos,
      if (data != null) 'data': data,
      if (observacao != null) 'observacao': observacao,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  LancamentosTableCompanion copyWith({
    Value<int>? id,
    Value<String>? criadoEm,
    Value<int>? categoriaId,
    Value<String>? descricao,
    Value<String>? tipo,
    Value<int>? valorCentavos,
    Value<String>? data,
    Value<String?>? observacao,
    Value<String?>? atualizadoEm,
  }) {
    return LancamentosTableCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      categoriaId: categoriaId ?? this.categoriaId,
      descricao: descricao ?? this.descricao,
      tipo: tipo ?? this.tipo,
      valorCentavos: valorCentavos ?? this.valorCentavos,
      data: data ?? this.data,
      observacao: observacao ?? this.observacao,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<String>(criadoEm.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (tipo.present) {
      map['tipo'] = Variable<String>(tipo.value);
    }
    if (valorCentavos.present) {
      map['valor_centavos'] = Variable<int>(valorCentavos.value);
    }
    if (data.present) {
      map['data'] = Variable<String>(data.value);
    }
    if (observacao.present) {
      map['observacao'] = Variable<String>(observacao.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<String>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LancamentosTableCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('descricao: $descricao, ')
          ..write('tipo: $tipo, ')
          ..write('valorCentavos: $valorCentavos, ')
          ..write('data: $data, ')
          ..write('observacao: $observacao, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $ContasRecorrentesTableTable extends ContasRecorrentesTable
    with TableInfo<$ContasRecorrentesTableTable, ContasRecorrentesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContasRecorrentesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<String> criadoEm = GeneratedColumn<String>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().toIso8601String(),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorCentavosMeta = const VerificationMeta(
    'valorCentavos',
  );
  @override
  late final GeneratedColumn<int> valorCentavos = GeneratedColumn<int>(
    'valor_centavos',
    aliasedName,
    false,
    check: () => ComparableExpr(valorCentavos).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _frequenciaMeta = const VerificationMeta(
    'frequencia',
  );
  @override
  late final GeneratedColumn<String> frequencia = GeneratedColumn<String>(
    'frequencia',
    aliasedName,
    false,
    check: () => frequencia.isIn(['MENSAL', 'ANUAL']),
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _diaVencimentoMeta = const VerificationMeta(
    'diaVencimento',
  );
  @override
  late final GeneratedColumn<int> diaVencimento = GeneratedColumn<int>(
    'dia_vencimento',
    aliasedName,
    false,
    check: () =>
        ComparableExpr(diaVencimento).isBiggerOrEqualValue(1) &
        ComparableExpr(diaVencimento).isSmallerOrEqualValue(31),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataInicioMeta = const VerificationMeta(
    'dataInicio',
  );
  @override
  late final GeneratedColumn<String> dataInicio = GeneratedColumn<String>(
    'data_inicio',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataFimMeta = const VerificationMeta(
    'dataFim',
  );
  @override
  late final GeneratedColumn<String> dataFim = GeneratedColumn<String>(
    'data_fim',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ativoMeta = const VerificationMeta('ativo');
  @override
  late final GeneratedColumn<bool> ativo = GeneratedColumn<bool>(
    'ativo',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ativo" IN (0, 1))',
    ),
    clientDefault: () => true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    categoriaId,
    descricao,
    valorCentavos,
    frequencia,
    diaVencimento,
    dataInicio,
    dataFim,
    ativo,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contas_recorrentes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContasRecorrentesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('valor_centavos')) {
      context.handle(
        _valorCentavosMeta,
        valorCentavos.isAcceptableOrUnknown(
          data['valor_centavos']!,
          _valorCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_valorCentavosMeta);
    }
    if (data.containsKey('frequencia')) {
      context.handle(
        _frequenciaMeta,
        frequencia.isAcceptableOrUnknown(data['frequencia']!, _frequenciaMeta),
      );
    } else if (isInserting) {
      context.missing(_frequenciaMeta);
    }
    if (data.containsKey('dia_vencimento')) {
      context.handle(
        _diaVencimentoMeta,
        diaVencimento.isAcceptableOrUnknown(
          data['dia_vencimento']!,
          _diaVencimentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_diaVencimentoMeta);
    }
    if (data.containsKey('data_inicio')) {
      context.handle(
        _dataInicioMeta,
        dataInicio.isAcceptableOrUnknown(data['data_inicio']!, _dataInicioMeta),
      );
    } else if (isInserting) {
      context.missing(_dataInicioMeta);
    }
    if (data.containsKey('data_fim')) {
      context.handle(
        _dataFimMeta,
        dataFim.isAcceptableOrUnknown(data['data_fim']!, _dataFimMeta),
      );
    }
    if (data.containsKey('ativo')) {
      context.handle(
        _ativoMeta,
        ativo.isAcceptableOrUnknown(data['ativo']!, _ativoMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContasRecorrentesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContasRecorrentesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}criado_em'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      )!,
      valorCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}valor_centavos'],
      )!,
      frequencia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}frequencia'],
      )!,
      diaVencimento: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dia_vencimento'],
      )!,
      dataInicio: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_inicio'],
      )!,
      dataFim: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_fim'],
      ),
      ativo: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ativo'],
      )!,
    );
  }

  @override
  $ContasRecorrentesTableTable createAlias(String alias) {
    return $ContasRecorrentesTableTable(attachedDatabase, alias);
  }
}

class ContasRecorrentesTableData extends DataClass
    implements Insertable<ContasRecorrentesTableData> {
  final int id;
  final String criadoEm;
  final int categoriaId;
  final String descricao;
  final int valorCentavos;
  final String frequencia;
  final int diaVencimento;
  final String dataInicio;
  final String? dataFim;
  final bool ativo;
  const ContasRecorrentesTableData({
    required this.id,
    required this.criadoEm,
    required this.categoriaId,
    required this.descricao,
    required this.valorCentavos,
    required this.frequencia,
    required this.diaVencimento,
    required this.dataInicio,
    this.dataFim,
    required this.ativo,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['criado_em'] = Variable<String>(criadoEm);
    map['categoria_id'] = Variable<int>(categoriaId);
    map['descricao'] = Variable<String>(descricao);
    map['valor_centavos'] = Variable<int>(valorCentavos);
    map['frequencia'] = Variable<String>(frequencia);
    map['dia_vencimento'] = Variable<int>(diaVencimento);
    map['data_inicio'] = Variable<String>(dataInicio);
    if (!nullToAbsent || dataFim != null) {
      map['data_fim'] = Variable<String>(dataFim);
    }
    map['ativo'] = Variable<bool>(ativo);
    return map;
  }

  ContasRecorrentesTableCompanion toCompanion(bool nullToAbsent) {
    return ContasRecorrentesTableCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      categoriaId: Value(categoriaId),
      descricao: Value(descricao),
      valorCentavos: Value(valorCentavos),
      frequencia: Value(frequencia),
      diaVencimento: Value(diaVencimento),
      dataInicio: Value(dataInicio),
      dataFim: dataFim == null && nullToAbsent
          ? const Value.absent()
          : Value(dataFim),
      ativo: Value(ativo),
    );
  }

  factory ContasRecorrentesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContasRecorrentesTableData(
      id: serializer.fromJson<int>(json['id']),
      criadoEm: serializer.fromJson<String>(json['criadoEm']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      descricao: serializer.fromJson<String>(json['descricao']),
      valorCentavos: serializer.fromJson<int>(json['valorCentavos']),
      frequencia: serializer.fromJson<String>(json['frequencia']),
      diaVencimento: serializer.fromJson<int>(json['diaVencimento']),
      dataInicio: serializer.fromJson<String>(json['dataInicio']),
      dataFim: serializer.fromJson<String?>(json['dataFim']),
      ativo: serializer.fromJson<bool>(json['ativo']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'criadoEm': serializer.toJson<String>(criadoEm),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'descricao': serializer.toJson<String>(descricao),
      'valorCentavos': serializer.toJson<int>(valorCentavos),
      'frequencia': serializer.toJson<String>(frequencia),
      'diaVencimento': serializer.toJson<int>(diaVencimento),
      'dataInicio': serializer.toJson<String>(dataInicio),
      'dataFim': serializer.toJson<String?>(dataFim),
      'ativo': serializer.toJson<bool>(ativo),
    };
  }

  ContasRecorrentesTableData copyWith({
    int? id,
    String? criadoEm,
    int? categoriaId,
    String? descricao,
    int? valorCentavos,
    String? frequencia,
    int? diaVencimento,
    String? dataInicio,
    Value<String?> dataFim = const Value.absent(),
    bool? ativo,
  }) => ContasRecorrentesTableData(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    categoriaId: categoriaId ?? this.categoriaId,
    descricao: descricao ?? this.descricao,
    valorCentavos: valorCentavos ?? this.valorCentavos,
    frequencia: frequencia ?? this.frequencia,
    diaVencimento: diaVencimento ?? this.diaVencimento,
    dataInicio: dataInicio ?? this.dataInicio,
    dataFim: dataFim.present ? dataFim.value : this.dataFim,
    ativo: ativo ?? this.ativo,
  );
  ContasRecorrentesTableData copyWithCompanion(
    ContasRecorrentesTableCompanion data,
  ) {
    return ContasRecorrentesTableData(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      valorCentavos: data.valorCentavos.present
          ? data.valorCentavos.value
          : this.valorCentavos,
      frequencia: data.frequencia.present
          ? data.frequencia.value
          : this.frequencia,
      diaVencimento: data.diaVencimento.present
          ? data.diaVencimento.value
          : this.diaVencimento,
      dataInicio: data.dataInicio.present
          ? data.dataInicio.value
          : this.dataInicio,
      dataFim: data.dataFim.present ? data.dataFim.value : this.dataFim,
      ativo: data.ativo.present ? data.ativo.value : this.ativo,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContasRecorrentesTableData(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('descricao: $descricao, ')
          ..write('valorCentavos: $valorCentavos, ')
          ..write('frequencia: $frequencia, ')
          ..write('diaVencimento: $diaVencimento, ')
          ..write('dataInicio: $dataInicio, ')
          ..write('dataFim: $dataFim, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    categoriaId,
    descricao,
    valorCentavos,
    frequencia,
    diaVencimento,
    dataInicio,
    dataFim,
    ativo,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContasRecorrentesTableData &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.categoriaId == this.categoriaId &&
          other.descricao == this.descricao &&
          other.valorCentavos == this.valorCentavos &&
          other.frequencia == this.frequencia &&
          other.diaVencimento == this.diaVencimento &&
          other.dataInicio == this.dataInicio &&
          other.dataFim == this.dataFim &&
          other.ativo == this.ativo);
}

class ContasRecorrentesTableCompanion
    extends UpdateCompanion<ContasRecorrentesTableData> {
  final Value<int> id;
  final Value<String> criadoEm;
  final Value<int> categoriaId;
  final Value<String> descricao;
  final Value<int> valorCentavos;
  final Value<String> frequencia;
  final Value<int> diaVencimento;
  final Value<String> dataInicio;
  final Value<String?> dataFim;
  final Value<bool> ativo;
  const ContasRecorrentesTableCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.valorCentavos = const Value.absent(),
    this.frequencia = const Value.absent(),
    this.diaVencimento = const Value.absent(),
    this.dataInicio = const Value.absent(),
    this.dataFim = const Value.absent(),
    this.ativo = const Value.absent(),
  });
  ContasRecorrentesTableCompanion.insert({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    required int categoriaId,
    required String descricao,
    required int valorCentavos,
    required String frequencia,
    required int diaVencimento,
    required String dataInicio,
    this.dataFim = const Value.absent(),
    this.ativo = const Value.absent(),
  }) : categoriaId = Value(categoriaId),
       descricao = Value(descricao),
       valorCentavos = Value(valorCentavos),
       frequencia = Value(frequencia),
       diaVencimento = Value(diaVencimento),
       dataInicio = Value(dataInicio);
  static Insertable<ContasRecorrentesTableData> custom({
    Expression<int>? id,
    Expression<String>? criadoEm,
    Expression<int>? categoriaId,
    Expression<String>? descricao,
    Expression<int>? valorCentavos,
    Expression<String>? frequencia,
    Expression<int>? diaVencimento,
    Expression<String>? dataInicio,
    Expression<String>? dataFim,
    Expression<bool>? ativo,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (descricao != null) 'descricao': descricao,
      if (valorCentavos != null) 'valor_centavos': valorCentavos,
      if (frequencia != null) 'frequencia': frequencia,
      if (diaVencimento != null) 'dia_vencimento': diaVencimento,
      if (dataInicio != null) 'data_inicio': dataInicio,
      if (dataFim != null) 'data_fim': dataFim,
      if (ativo != null) 'ativo': ativo,
    });
  }

  ContasRecorrentesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? criadoEm,
    Value<int>? categoriaId,
    Value<String>? descricao,
    Value<int>? valorCentavos,
    Value<String>? frequencia,
    Value<int>? diaVencimento,
    Value<String>? dataInicio,
    Value<String?>? dataFim,
    Value<bool>? ativo,
  }) {
    return ContasRecorrentesTableCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      categoriaId: categoriaId ?? this.categoriaId,
      descricao: descricao ?? this.descricao,
      valorCentavos: valorCentavos ?? this.valorCentavos,
      frequencia: frequencia ?? this.frequencia,
      diaVencimento: diaVencimento ?? this.diaVencimento,
      dataInicio: dataInicio ?? this.dataInicio,
      dataFim: dataFim ?? this.dataFim,
      ativo: ativo ?? this.ativo,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<String>(criadoEm.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (valorCentavos.present) {
      map['valor_centavos'] = Variable<int>(valorCentavos.value);
    }
    if (frequencia.present) {
      map['frequencia'] = Variable<String>(frequencia.value);
    }
    if (diaVencimento.present) {
      map['dia_vencimento'] = Variable<int>(diaVencimento.value);
    }
    if (dataInicio.present) {
      map['data_inicio'] = Variable<String>(dataInicio.value);
    }
    if (dataFim.present) {
      map['data_fim'] = Variable<String>(dataFim.value);
    }
    if (ativo.present) {
      map['ativo'] = Variable<bool>(ativo.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContasRecorrentesTableCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('descricao: $descricao, ')
          ..write('valorCentavos: $valorCentavos, ')
          ..write('frequencia: $frequencia, ')
          ..write('diaVencimento: $diaVencimento, ')
          ..write('dataInicio: $dataInicio, ')
          ..write('dataFim: $dataFim, ')
          ..write('ativo: $ativo')
          ..write(')'))
        .toString();
  }
}

class $ContasPagarTableTable extends ContasPagarTable
    with TableInfo<$ContasPagarTableTable, ContasPagarTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ContasPagarTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _criadoEmMeta = const VerificationMeta(
    'criadoEm',
  );
  @override
  late final GeneratedColumn<String> criadoEm = GeneratedColumn<String>(
    'criado_em',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => DateTime.now().toUtc().toIso8601String(),
  );
  static const VerificationMeta _categoriaIdMeta = const VerificationMeta(
    'categoriaId',
  );
  @override
  late final GeneratedColumn<int> categoriaId = GeneratedColumn<int>(
    'categoria_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES categorias (id)',
    ),
  );
  static const VerificationMeta _lancamentoIdMeta = const VerificationMeta(
    'lancamentoId',
  );
  @override
  late final GeneratedColumn<int> lancamentoId = GeneratedColumn<int>(
    'lancamento_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'UNIQUE REFERENCES lancamentos (id)',
    ),
  );
  static const VerificationMeta _contaRecorrenteIdMeta = const VerificationMeta(
    'contaRecorrenteId',
  );
  @override
  late final GeneratedColumn<int> contaRecorrenteId = GeneratedColumn<int>(
    'conta_recorrente_id',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES contas_recorrentes (id)',
    ),
  );
  static const VerificationMeta _descricaoMeta = const VerificationMeta(
    'descricao',
  );
  @override
  late final GeneratedColumn<String> descricao = GeneratedColumn<String>(
    'descricao',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valorCentavosMeta = const VerificationMeta(
    'valorCentavos',
  );
  @override
  late final GeneratedColumn<int> valorCentavos = GeneratedColumn<int>(
    'valor_centavos',
    aliasedName,
    false,
    check: () => ComparableExpr(valorCentavos).isBiggerThanValue(0),
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _dataVencimentoMeta = const VerificationMeta(
    'dataVencimento',
  );
  @override
  late final GeneratedColumn<String> dataVencimento = GeneratedColumn<String>(
    'data_vencimento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _situacaoMeta = const VerificationMeta(
    'situacao',
  );
  @override
  late final GeneratedColumn<String> situacao = GeneratedColumn<String>(
    'situacao',
    aliasedName,
    false,
    check: () => situacao.isIn(['PENDENTE', 'PAGA', 'CANCELADA']),
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    clientDefault: () => 'PENDENTE',
  );
  static const VerificationMeta _dataPagamentoMeta = const VerificationMeta(
    'dataPagamento',
  );
  @override
  late final GeneratedColumn<String> dataPagamento = GeneratedColumn<String>(
    'data_pagamento',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _observacaoMeta = const VerificationMeta(
    'observacao',
  );
  @override
  late final GeneratedColumn<String> observacao = GeneratedColumn<String>(
    'observacao',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _atualizadoEmMeta = const VerificationMeta(
    'atualizadoEm',
  );
  @override
  late final GeneratedColumn<String> atualizadoEm = GeneratedColumn<String>(
    'atualizado_em',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    criadoEm,
    categoriaId,
    lancamentoId,
    contaRecorrenteId,
    descricao,
    valorCentavos,
    dataVencimento,
    situacao,
    dataPagamento,
    observacao,
    atualizadoEm,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'contas_pagar';
  @override
  VerificationContext validateIntegrity(
    Insertable<ContasPagarTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('criado_em')) {
      context.handle(
        _criadoEmMeta,
        criadoEm.isAcceptableOrUnknown(data['criado_em']!, _criadoEmMeta),
      );
    }
    if (data.containsKey('categoria_id')) {
      context.handle(
        _categoriaIdMeta,
        categoriaId.isAcceptableOrUnknown(
          data['categoria_id']!,
          _categoriaIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_categoriaIdMeta);
    }
    if (data.containsKey('lancamento_id')) {
      context.handle(
        _lancamentoIdMeta,
        lancamentoId.isAcceptableOrUnknown(
          data['lancamento_id']!,
          _lancamentoIdMeta,
        ),
      );
    }
    if (data.containsKey('conta_recorrente_id')) {
      context.handle(
        _contaRecorrenteIdMeta,
        contaRecorrenteId.isAcceptableOrUnknown(
          data['conta_recorrente_id']!,
          _contaRecorrenteIdMeta,
        ),
      );
    }
    if (data.containsKey('descricao')) {
      context.handle(
        _descricaoMeta,
        descricao.isAcceptableOrUnknown(data['descricao']!, _descricaoMeta),
      );
    } else if (isInserting) {
      context.missing(_descricaoMeta);
    }
    if (data.containsKey('valor_centavos')) {
      context.handle(
        _valorCentavosMeta,
        valorCentavos.isAcceptableOrUnknown(
          data['valor_centavos']!,
          _valorCentavosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_valorCentavosMeta);
    }
    if (data.containsKey('data_vencimento')) {
      context.handle(
        _dataVencimentoMeta,
        dataVencimento.isAcceptableOrUnknown(
          data['data_vencimento']!,
          _dataVencimentoMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dataVencimentoMeta);
    }
    if (data.containsKey('situacao')) {
      context.handle(
        _situacaoMeta,
        situacao.isAcceptableOrUnknown(data['situacao']!, _situacaoMeta),
      );
    }
    if (data.containsKey('data_pagamento')) {
      context.handle(
        _dataPagamentoMeta,
        dataPagamento.isAcceptableOrUnknown(
          data['data_pagamento']!,
          _dataPagamentoMeta,
        ),
      );
    }
    if (data.containsKey('observacao')) {
      context.handle(
        _observacaoMeta,
        observacao.isAcceptableOrUnknown(data['observacao']!, _observacaoMeta),
      );
    }
    if (data.containsKey('atualizado_em')) {
      context.handle(
        _atualizadoEmMeta,
        atualizadoEm.isAcceptableOrUnknown(
          data['atualizado_em']!,
          _atualizadoEmMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ContasPagarTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ContasPagarTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      criadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}criado_em'],
      )!,
      categoriaId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}categoria_id'],
      )!,
      lancamentoId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}lancamento_id'],
      ),
      contaRecorrenteId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}conta_recorrente_id'],
      ),
      descricao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descricao'],
      )!,
      valorCentavos: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}valor_centavos'],
      )!,
      dataVencimento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_vencimento'],
      )!,
      situacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}situacao'],
      )!,
      dataPagamento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}data_pagamento'],
      ),
      observacao: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}observacao'],
      ),
      atualizadoEm: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}atualizado_em'],
      ),
    );
  }

  @override
  $ContasPagarTableTable createAlias(String alias) {
    return $ContasPagarTableTable(attachedDatabase, alias);
  }
}

class ContasPagarTableData extends DataClass
    implements Insertable<ContasPagarTableData> {
  final int id;
  final String criadoEm;
  final int categoriaId;
  final int? lancamentoId;
  final int? contaRecorrenteId;
  final String descricao;
  final int valorCentavos;
  final String dataVencimento;
  final String situacao;
  final String? dataPagamento;
  final String? observacao;
  final String? atualizadoEm;
  const ContasPagarTableData({
    required this.id,
    required this.criadoEm,
    required this.categoriaId,
    this.lancamentoId,
    this.contaRecorrenteId,
    required this.descricao,
    required this.valorCentavos,
    required this.dataVencimento,
    required this.situacao,
    this.dataPagamento,
    this.observacao,
    this.atualizadoEm,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['criado_em'] = Variable<String>(criadoEm);
    map['categoria_id'] = Variable<int>(categoriaId);
    if (!nullToAbsent || lancamentoId != null) {
      map['lancamento_id'] = Variable<int>(lancamentoId);
    }
    if (!nullToAbsent || contaRecorrenteId != null) {
      map['conta_recorrente_id'] = Variable<int>(contaRecorrenteId);
    }
    map['descricao'] = Variable<String>(descricao);
    map['valor_centavos'] = Variable<int>(valorCentavos);
    map['data_vencimento'] = Variable<String>(dataVencimento);
    map['situacao'] = Variable<String>(situacao);
    if (!nullToAbsent || dataPagamento != null) {
      map['data_pagamento'] = Variable<String>(dataPagamento);
    }
    if (!nullToAbsent || observacao != null) {
      map['observacao'] = Variable<String>(observacao);
    }
    if (!nullToAbsent || atualizadoEm != null) {
      map['atualizado_em'] = Variable<String>(atualizadoEm);
    }
    return map;
  }

  ContasPagarTableCompanion toCompanion(bool nullToAbsent) {
    return ContasPagarTableCompanion(
      id: Value(id),
      criadoEm: Value(criadoEm),
      categoriaId: Value(categoriaId),
      lancamentoId: lancamentoId == null && nullToAbsent
          ? const Value.absent()
          : Value(lancamentoId),
      contaRecorrenteId: contaRecorrenteId == null && nullToAbsent
          ? const Value.absent()
          : Value(contaRecorrenteId),
      descricao: Value(descricao),
      valorCentavos: Value(valorCentavos),
      dataVencimento: Value(dataVencimento),
      situacao: Value(situacao),
      dataPagamento: dataPagamento == null && nullToAbsent
          ? const Value.absent()
          : Value(dataPagamento),
      observacao: observacao == null && nullToAbsent
          ? const Value.absent()
          : Value(observacao),
      atualizadoEm: atualizadoEm == null && nullToAbsent
          ? const Value.absent()
          : Value(atualizadoEm),
    );
  }

  factory ContasPagarTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ContasPagarTableData(
      id: serializer.fromJson<int>(json['id']),
      criadoEm: serializer.fromJson<String>(json['criadoEm']),
      categoriaId: serializer.fromJson<int>(json['categoriaId']),
      lancamentoId: serializer.fromJson<int?>(json['lancamentoId']),
      contaRecorrenteId: serializer.fromJson<int?>(json['contaRecorrenteId']),
      descricao: serializer.fromJson<String>(json['descricao']),
      valorCentavos: serializer.fromJson<int>(json['valorCentavos']),
      dataVencimento: serializer.fromJson<String>(json['dataVencimento']),
      situacao: serializer.fromJson<String>(json['situacao']),
      dataPagamento: serializer.fromJson<String?>(json['dataPagamento']),
      observacao: serializer.fromJson<String?>(json['observacao']),
      atualizadoEm: serializer.fromJson<String?>(json['atualizadoEm']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'criadoEm': serializer.toJson<String>(criadoEm),
      'categoriaId': serializer.toJson<int>(categoriaId),
      'lancamentoId': serializer.toJson<int?>(lancamentoId),
      'contaRecorrenteId': serializer.toJson<int?>(contaRecorrenteId),
      'descricao': serializer.toJson<String>(descricao),
      'valorCentavos': serializer.toJson<int>(valorCentavos),
      'dataVencimento': serializer.toJson<String>(dataVencimento),
      'situacao': serializer.toJson<String>(situacao),
      'dataPagamento': serializer.toJson<String?>(dataPagamento),
      'observacao': serializer.toJson<String?>(observacao),
      'atualizadoEm': serializer.toJson<String?>(atualizadoEm),
    };
  }

  ContasPagarTableData copyWith({
    int? id,
    String? criadoEm,
    int? categoriaId,
    Value<int?> lancamentoId = const Value.absent(),
    Value<int?> contaRecorrenteId = const Value.absent(),
    String? descricao,
    int? valorCentavos,
    String? dataVencimento,
    String? situacao,
    Value<String?> dataPagamento = const Value.absent(),
    Value<String?> observacao = const Value.absent(),
    Value<String?> atualizadoEm = const Value.absent(),
  }) => ContasPagarTableData(
    id: id ?? this.id,
    criadoEm: criadoEm ?? this.criadoEm,
    categoriaId: categoriaId ?? this.categoriaId,
    lancamentoId: lancamentoId.present ? lancamentoId.value : this.lancamentoId,
    contaRecorrenteId: contaRecorrenteId.present
        ? contaRecorrenteId.value
        : this.contaRecorrenteId,
    descricao: descricao ?? this.descricao,
    valorCentavos: valorCentavos ?? this.valorCentavos,
    dataVencimento: dataVencimento ?? this.dataVencimento,
    situacao: situacao ?? this.situacao,
    dataPagamento: dataPagamento.present
        ? dataPagamento.value
        : this.dataPagamento,
    observacao: observacao.present ? observacao.value : this.observacao,
    atualizadoEm: atualizadoEm.present ? atualizadoEm.value : this.atualizadoEm,
  );
  ContasPagarTableData copyWithCompanion(ContasPagarTableCompanion data) {
    return ContasPagarTableData(
      id: data.id.present ? data.id.value : this.id,
      criadoEm: data.criadoEm.present ? data.criadoEm.value : this.criadoEm,
      categoriaId: data.categoriaId.present
          ? data.categoriaId.value
          : this.categoriaId,
      lancamentoId: data.lancamentoId.present
          ? data.lancamentoId.value
          : this.lancamentoId,
      contaRecorrenteId: data.contaRecorrenteId.present
          ? data.contaRecorrenteId.value
          : this.contaRecorrenteId,
      descricao: data.descricao.present ? data.descricao.value : this.descricao,
      valorCentavos: data.valorCentavos.present
          ? data.valorCentavos.value
          : this.valorCentavos,
      dataVencimento: data.dataVencimento.present
          ? data.dataVencimento.value
          : this.dataVencimento,
      situacao: data.situacao.present ? data.situacao.value : this.situacao,
      dataPagamento: data.dataPagamento.present
          ? data.dataPagamento.value
          : this.dataPagamento,
      observacao: data.observacao.present
          ? data.observacao.value
          : this.observacao,
      atualizadoEm: data.atualizadoEm.present
          ? data.atualizadoEm.value
          : this.atualizadoEm,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ContasPagarTableData(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('lancamentoId: $lancamentoId, ')
          ..write('contaRecorrenteId: $contaRecorrenteId, ')
          ..write('descricao: $descricao, ')
          ..write('valorCentavos: $valorCentavos, ')
          ..write('dataVencimento: $dataVencimento, ')
          ..write('situacao: $situacao, ')
          ..write('dataPagamento: $dataPagamento, ')
          ..write('observacao: $observacao, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    criadoEm,
    categoriaId,
    lancamentoId,
    contaRecorrenteId,
    descricao,
    valorCentavos,
    dataVencimento,
    situacao,
    dataPagamento,
    observacao,
    atualizadoEm,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ContasPagarTableData &&
          other.id == this.id &&
          other.criadoEm == this.criadoEm &&
          other.categoriaId == this.categoriaId &&
          other.lancamentoId == this.lancamentoId &&
          other.contaRecorrenteId == this.contaRecorrenteId &&
          other.descricao == this.descricao &&
          other.valorCentavos == this.valorCentavos &&
          other.dataVencimento == this.dataVencimento &&
          other.situacao == this.situacao &&
          other.dataPagamento == this.dataPagamento &&
          other.observacao == this.observacao &&
          other.atualizadoEm == this.atualizadoEm);
}

class ContasPagarTableCompanion extends UpdateCompanion<ContasPagarTableData> {
  final Value<int> id;
  final Value<String> criadoEm;
  final Value<int> categoriaId;
  final Value<int?> lancamentoId;
  final Value<int?> contaRecorrenteId;
  final Value<String> descricao;
  final Value<int> valorCentavos;
  final Value<String> dataVencimento;
  final Value<String> situacao;
  final Value<String?> dataPagamento;
  final Value<String?> observacao;
  final Value<String?> atualizadoEm;
  const ContasPagarTableCompanion({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    this.categoriaId = const Value.absent(),
    this.lancamentoId = const Value.absent(),
    this.contaRecorrenteId = const Value.absent(),
    this.descricao = const Value.absent(),
    this.valorCentavos = const Value.absent(),
    this.dataVencimento = const Value.absent(),
    this.situacao = const Value.absent(),
    this.dataPagamento = const Value.absent(),
    this.observacao = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  });
  ContasPagarTableCompanion.insert({
    this.id = const Value.absent(),
    this.criadoEm = const Value.absent(),
    required int categoriaId,
    this.lancamentoId = const Value.absent(),
    this.contaRecorrenteId = const Value.absent(),
    required String descricao,
    required int valorCentavos,
    required String dataVencimento,
    this.situacao = const Value.absent(),
    this.dataPagamento = const Value.absent(),
    this.observacao = const Value.absent(),
    this.atualizadoEm = const Value.absent(),
  }) : categoriaId = Value(categoriaId),
       descricao = Value(descricao),
       valorCentavos = Value(valorCentavos),
       dataVencimento = Value(dataVencimento);
  static Insertable<ContasPagarTableData> custom({
    Expression<int>? id,
    Expression<String>? criadoEm,
    Expression<int>? categoriaId,
    Expression<int>? lancamentoId,
    Expression<int>? contaRecorrenteId,
    Expression<String>? descricao,
    Expression<int>? valorCentavos,
    Expression<String>? dataVencimento,
    Expression<String>? situacao,
    Expression<String>? dataPagamento,
    Expression<String>? observacao,
    Expression<String>? atualizadoEm,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (criadoEm != null) 'criado_em': criadoEm,
      if (categoriaId != null) 'categoria_id': categoriaId,
      if (lancamentoId != null) 'lancamento_id': lancamentoId,
      if (contaRecorrenteId != null) 'conta_recorrente_id': contaRecorrenteId,
      if (descricao != null) 'descricao': descricao,
      if (valorCentavos != null) 'valor_centavos': valorCentavos,
      if (dataVencimento != null) 'data_vencimento': dataVencimento,
      if (situacao != null) 'situacao': situacao,
      if (dataPagamento != null) 'data_pagamento': dataPagamento,
      if (observacao != null) 'observacao': observacao,
      if (atualizadoEm != null) 'atualizado_em': atualizadoEm,
    });
  }

  ContasPagarTableCompanion copyWith({
    Value<int>? id,
    Value<String>? criadoEm,
    Value<int>? categoriaId,
    Value<int?>? lancamentoId,
    Value<int?>? contaRecorrenteId,
    Value<String>? descricao,
    Value<int>? valorCentavos,
    Value<String>? dataVencimento,
    Value<String>? situacao,
    Value<String?>? dataPagamento,
    Value<String?>? observacao,
    Value<String?>? atualizadoEm,
  }) {
    return ContasPagarTableCompanion(
      id: id ?? this.id,
      criadoEm: criadoEm ?? this.criadoEm,
      categoriaId: categoriaId ?? this.categoriaId,
      lancamentoId: lancamentoId ?? this.lancamentoId,
      contaRecorrenteId: contaRecorrenteId ?? this.contaRecorrenteId,
      descricao: descricao ?? this.descricao,
      valorCentavos: valorCentavos ?? this.valorCentavos,
      dataVencimento: dataVencimento ?? this.dataVencimento,
      situacao: situacao ?? this.situacao,
      dataPagamento: dataPagamento ?? this.dataPagamento,
      observacao: observacao ?? this.observacao,
      atualizadoEm: atualizadoEm ?? this.atualizadoEm,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (criadoEm.present) {
      map['criado_em'] = Variable<String>(criadoEm.value);
    }
    if (categoriaId.present) {
      map['categoria_id'] = Variable<int>(categoriaId.value);
    }
    if (lancamentoId.present) {
      map['lancamento_id'] = Variable<int>(lancamentoId.value);
    }
    if (contaRecorrenteId.present) {
      map['conta_recorrente_id'] = Variable<int>(contaRecorrenteId.value);
    }
    if (descricao.present) {
      map['descricao'] = Variable<String>(descricao.value);
    }
    if (valorCentavos.present) {
      map['valor_centavos'] = Variable<int>(valorCentavos.value);
    }
    if (dataVencimento.present) {
      map['data_vencimento'] = Variable<String>(dataVencimento.value);
    }
    if (situacao.present) {
      map['situacao'] = Variable<String>(situacao.value);
    }
    if (dataPagamento.present) {
      map['data_pagamento'] = Variable<String>(dataPagamento.value);
    }
    if (observacao.present) {
      map['observacao'] = Variable<String>(observacao.value);
    }
    if (atualizadoEm.present) {
      map['atualizado_em'] = Variable<String>(atualizadoEm.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ContasPagarTableCompanion(')
          ..write('id: $id, ')
          ..write('criadoEm: $criadoEm, ')
          ..write('categoriaId: $categoriaId, ')
          ..write('lancamentoId: $lancamentoId, ')
          ..write('contaRecorrenteId: $contaRecorrenteId, ')
          ..write('descricao: $descricao, ')
          ..write('valorCentavos: $valorCentavos, ')
          ..write('dataVencimento: $dataVencimento, ')
          ..write('situacao: $situacao, ')
          ..write('dataPagamento: $dataPagamento, ')
          ..write('observacao: $observacao, ')
          ..write('atualizadoEm: $atualizadoEm')
          ..write(')'))
        .toString();
  }
}

class $ConfiguracoesTableTable extends ConfiguracoesTable
    with TableInfo<$ConfiguracoesTableTable, ConfiguracoesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConfiguracoesTableTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _chaveMeta = const VerificationMeta('chave');
  @override
  late final GeneratedColumn<String> chave = GeneratedColumn<String>(
    'chave',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _valorMeta = const VerificationMeta('valor');
  @override
  late final GeneratedColumn<String> valor = GeneratedColumn<String>(
    'valor',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, chave, valor];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'configuracoes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConfiguracoesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('chave')) {
      context.handle(
        _chaveMeta,
        chave.isAcceptableOrUnknown(data['chave']!, _chaveMeta),
      );
    } else if (isInserting) {
      context.missing(_chaveMeta);
    }
    if (data.containsKey('valor')) {
      context.handle(
        _valorMeta,
        valor.isAcceptableOrUnknown(data['valor']!, _valorMeta),
      );
    } else if (isInserting) {
      context.missing(_valorMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConfiguracoesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConfiguracoesTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      chave: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}chave'],
      )!,
      valor: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}valor'],
      )!,
    );
  }

  @override
  $ConfiguracoesTableTable createAlias(String alias) {
    return $ConfiguracoesTableTable(attachedDatabase, alias);
  }
}

class ConfiguracoesTableData extends DataClass
    implements Insertable<ConfiguracoesTableData> {
  final int id;
  final String chave;
  final String valor;
  const ConfiguracoesTableData({
    required this.id,
    required this.chave,
    required this.valor,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['chave'] = Variable<String>(chave);
    map['valor'] = Variable<String>(valor);
    return map;
  }

  ConfiguracoesTableCompanion toCompanion(bool nullToAbsent) {
    return ConfiguracoesTableCompanion(
      id: Value(id),
      chave: Value(chave),
      valor: Value(valor),
    );
  }

  factory ConfiguracoesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConfiguracoesTableData(
      id: serializer.fromJson<int>(json['id']),
      chave: serializer.fromJson<String>(json['chave']),
      valor: serializer.fromJson<String>(json['valor']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'chave': serializer.toJson<String>(chave),
      'valor': serializer.toJson<String>(valor),
    };
  }

  ConfiguracoesTableData copyWith({int? id, String? chave, String? valor}) =>
      ConfiguracoesTableData(
        id: id ?? this.id,
        chave: chave ?? this.chave,
        valor: valor ?? this.valor,
      );
  ConfiguracoesTableData copyWithCompanion(ConfiguracoesTableCompanion data) {
    return ConfiguracoesTableData(
      id: data.id.present ? data.id.value : this.id,
      chave: data.chave.present ? data.chave.value : this.chave,
      valor: data.valor.present ? data.valor.value : this.valor,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracoesTableData(')
          ..write('id: $id, ')
          ..write('chave: $chave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, chave, valor);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConfiguracoesTableData &&
          other.id == this.id &&
          other.chave == this.chave &&
          other.valor == this.valor);
}

class ConfiguracoesTableCompanion
    extends UpdateCompanion<ConfiguracoesTableData> {
  final Value<int> id;
  final Value<String> chave;
  final Value<String> valor;
  const ConfiguracoesTableCompanion({
    this.id = const Value.absent(),
    this.chave = const Value.absent(),
    this.valor = const Value.absent(),
  });
  ConfiguracoesTableCompanion.insert({
    this.id = const Value.absent(),
    required String chave,
    required String valor,
  }) : chave = Value(chave),
       valor = Value(valor);
  static Insertable<ConfiguracoesTableData> custom({
    Expression<int>? id,
    Expression<String>? chave,
    Expression<String>? valor,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (chave != null) 'chave': chave,
      if (valor != null) 'valor': valor,
    });
  }

  ConfiguracoesTableCompanion copyWith({
    Value<int>? id,
    Value<String>? chave,
    Value<String>? valor,
  }) {
    return ConfiguracoesTableCompanion(
      id: id ?? this.id,
      chave: chave ?? this.chave,
      valor: valor ?? this.valor,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (chave.present) {
      map['chave'] = Variable<String>(chave.value);
    }
    if (valor.present) {
      map['valor'] = Variable<String>(valor.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConfiguracoesTableCompanion(')
          ..write('id: $id, ')
          ..write('chave: $chave, ')
          ..write('valor: $valor')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriasTableTable categoriasTable = $CategoriasTableTable(
    this,
  );
  late final $LancamentosTableTable lancamentosTable = $LancamentosTableTable(
    this,
  );
  late final $ContasRecorrentesTableTable contasRecorrentesTable =
      $ContasRecorrentesTableTable(this);
  late final $ContasPagarTableTable contasPagarTable = $ContasPagarTableTable(
    this,
  );
  late final $ConfiguracoesTableTable configuracoesTable =
      $ConfiguracoesTableTable(this);
  late final Index idxLancamentosData = Index(
    'idx_lancamentos_data',
    'CREATE INDEX idx_lancamentos_data ON lancamentos (data)',
  );
  late final Index idxLancamentosCategoria = Index(
    'idx_lancamentos_categoria',
    'CREATE INDEX idx_lancamentos_categoria ON lancamentos (categoria_id)',
  );
  late final Index idxContasVencimento = Index(
    'idx_contas_vencimento',
    'CREATE INDEX idx_contas_vencimento ON contas_pagar (data_vencimento)',
  );
  late final Index idxContasSituacao = Index(
    'idx_contas_situacao',
    'CREATE INDEX idx_contas_situacao ON contas_pagar (situacao)',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    categoriasTable,
    lancamentosTable,
    contasRecorrentesTable,
    contasPagarTable,
    configuracoesTable,
    idxLancamentosData,
    idxLancamentosCategoria,
    idxContasVencimento,
    idxContasSituacao,
  ];
}

typedef $$CategoriasTableTableCreateCompanionBuilder =
    CategoriasTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      required String nome,
      required String tipo,
      Value<String?> icone,
      Value<String?> cor,
      Value<bool> ativa,
    });
typedef $$CategoriasTableTableUpdateCompanionBuilder =
    CategoriasTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      Value<String> nome,
      Value<String> tipo,
      Value<String?> icone,
      Value<String?> cor,
      Value<bool> ativa,
    });

final class $$CategoriasTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $CategoriasTableTable,
          CategoriasTableData
        > {
  $$CategoriasTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$LancamentosTableTable, List<LancamentosTableData>>
  _lancamentosTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.lancamentosTable,
    aliasName: $_aliasNameGenerator(
      db.categoriasTable.id,
      db.lancamentosTable.categoriaId,
    ),
  );

  $$LancamentosTableTableProcessedTableManager get lancamentosTableRefs {
    final manager = $$LancamentosTableTableTableManager(
      $_db,
      $_db.lancamentosTable,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _lancamentosTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<
    $ContasRecorrentesTableTable,
    List<ContasRecorrentesTableData>
  >
  _contasRecorrentesTableRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.contasRecorrentesTable,
        aliasName: $_aliasNameGenerator(
          db.categoriasTable.id,
          db.contasRecorrentesTable.categoriaId,
        ),
      );

  $$ContasRecorrentesTableTableProcessedTableManager
  get contasRecorrentesTableRefs {
    final manager = $$ContasRecorrentesTableTableTableManager(
      $_db,
      $_db.contasRecorrentesTable,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contasRecorrentesTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ContasPagarTableTable, List<ContasPagarTableData>>
  _contasPagarTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.contasPagarTable,
    aliasName: $_aliasNameGenerator(
      db.categoriasTable.id,
      db.contasPagarTable.categoriaId,
    ),
  );

  $$ContasPagarTableTableProcessedTableManager get contasPagarTableRefs {
    final manager = $$ContasPagarTableTableTableManager(
      $_db,
      $_db.contasPagarTable,
    ).filter((f) => f.categoriaId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contasPagarTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$CategoriasTableTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriasTableTable> {
  $$CategoriasTableTableFilterComposer({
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

  ColumnFilters<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get icone => $composableBuilder(
    column: $table.icone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cor => $composableBuilder(
    column: $table.cor,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativa => $composableBuilder(
    column: $table.ativa,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> lancamentosTableRefs(
    Expression<bool> Function($$LancamentosTableTableFilterComposer f) f,
  ) {
    final $$LancamentosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lancamentosTable,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LancamentosTableTableFilterComposer(
            $db: $db,
            $table: $db.lancamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> contasRecorrentesTableRefs(
    Expression<bool> Function($$ContasRecorrentesTableTableFilterComposer f) f,
  ) {
    final $$ContasRecorrentesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.contasRecorrentesTable,
          getReferencedColumn: (t) => t.categoriaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContasRecorrentesTableTableFilterComposer(
                $db: $db,
                $table: $db.contasRecorrentesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<bool> contasPagarTableRefs(
    Expression<bool> Function($$ContasPagarTableTableFilterComposer f) f,
  ) {
    final $$ContasPagarTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contasPagarTable,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContasPagarTableTableFilterComposer(
            $db: $db,
            $table: $db.contasPagarTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriasTableTable> {
  $$CategoriasTableTableOrderingComposer({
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

  ColumnOrderings<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nome => $composableBuilder(
    column: $table.nome,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get icone => $composableBuilder(
    column: $table.icone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cor => $composableBuilder(
    column: $table.cor,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativa => $composableBuilder(
    column: $table.ativa,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CategoriasTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriasTableTable> {
  $$CategoriasTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<String> get nome =>
      $composableBuilder(column: $table.nome, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<String> get icone =>
      $composableBuilder(column: $table.icone, builder: (column) => column);

  GeneratedColumn<String> get cor =>
      $composableBuilder(column: $table.cor, builder: (column) => column);

  GeneratedColumn<bool> get ativa =>
      $composableBuilder(column: $table.ativa, builder: (column) => column);

  Expression<T> lancamentosTableRefs<T extends Object>(
    Expression<T> Function($$LancamentosTableTableAnnotationComposer a) f,
  ) {
    final $$LancamentosTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lancamentosTable,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LancamentosTableTableAnnotationComposer(
            $db: $db,
            $table: $db.lancamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> contasRecorrentesTableRefs<T extends Object>(
    Expression<T> Function($$ContasRecorrentesTableTableAnnotationComposer a) f,
  ) {
    final $$ContasRecorrentesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.contasRecorrentesTable,
          getReferencedColumn: (t) => t.categoriaId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContasRecorrentesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.contasRecorrentesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }

  Expression<T> contasPagarTableRefs<T extends Object>(
    Expression<T> Function($$ContasPagarTableTableAnnotationComposer a) f,
  ) {
    final $$ContasPagarTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contasPagarTable,
      getReferencedColumn: (t) => t.categoriaId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContasPagarTableTableAnnotationComposer(
            $db: $db,
            $table: $db.contasPagarTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$CategoriasTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CategoriasTableTable,
          CategoriasTableData,
          $$CategoriasTableTableFilterComposer,
          $$CategoriasTableTableOrderingComposer,
          $$CategoriasTableTableAnnotationComposer,
          $$CategoriasTableTableCreateCompanionBuilder,
          $$CategoriasTableTableUpdateCompanionBuilder,
          (CategoriasTableData, $$CategoriasTableTableReferences),
          CategoriasTableData,
          PrefetchHooks Function({
            bool lancamentosTableRefs,
            bool contasRecorrentesTableRefs,
            bool contasPagarTableRefs,
          })
        > {
  $$CategoriasTableTableTableManager(
    _$AppDatabase db,
    $CategoriasTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriasTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriasTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriasTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                Value<String> nome = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<String?> icone = const Value.absent(),
                Value<String?> cor = const Value.absent(),
                Value<bool> ativa = const Value.absent(),
              }) => CategoriasTableCompanion(
                id: id,
                criadoEm: criadoEm,
                nome: nome,
                tipo: tipo,
                icone: icone,
                cor: cor,
                ativa: ativa,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                required String nome,
                required String tipo,
                Value<String?> icone = const Value.absent(),
                Value<String?> cor = const Value.absent(),
                Value<bool> ativa = const Value.absent(),
              }) => CategoriasTableCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                nome: nome,
                tipo: tipo,
                icone: icone,
                cor: cor,
                ativa: ativa,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$CategoriasTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                lancamentosTableRefs = false,
                contasRecorrentesTableRefs = false,
                contasPagarTableRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (lancamentosTableRefs) db.lancamentosTable,
                    if (contasRecorrentesTableRefs) db.contasRecorrentesTable,
                    if (contasPagarTableRefs) db.contasPagarTable,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (lancamentosTableRefs)
                        await $_getPrefetchedData<
                          CategoriasTableData,
                          $CategoriasTableTable,
                          LancamentosTableData
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriasTableTableReferences
                              ._lancamentosTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriasTableTableReferences(
                                db,
                                table,
                                p0,
                              ).lancamentosTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoriaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (contasRecorrentesTableRefs)
                        await $_getPrefetchedData<
                          CategoriasTableData,
                          $CategoriasTableTable,
                          ContasRecorrentesTableData
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriasTableTableReferences
                              ._contasRecorrentesTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriasTableTableReferences(
                                db,
                                table,
                                p0,
                              ).contasRecorrentesTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoriaId == item.id,
                              ),
                          typedResults: items,
                        ),
                      if (contasPagarTableRefs)
                        await $_getPrefetchedData<
                          CategoriasTableData,
                          $CategoriasTableTable,
                          ContasPagarTableData
                        >(
                          currentTable: table,
                          referencedTable: $$CategoriasTableTableReferences
                              ._contasPagarTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$CategoriasTableTableReferences(
                                db,
                                table,
                                p0,
                              ).contasPagarTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.categoriaId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$CategoriasTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CategoriasTableTable,
      CategoriasTableData,
      $$CategoriasTableTableFilterComposer,
      $$CategoriasTableTableOrderingComposer,
      $$CategoriasTableTableAnnotationComposer,
      $$CategoriasTableTableCreateCompanionBuilder,
      $$CategoriasTableTableUpdateCompanionBuilder,
      (CategoriasTableData, $$CategoriasTableTableReferences),
      CategoriasTableData,
      PrefetchHooks Function({
        bool lancamentosTableRefs,
        bool contasRecorrentesTableRefs,
        bool contasPagarTableRefs,
      })
    >;
typedef $$LancamentosTableTableCreateCompanionBuilder =
    LancamentosTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      required int categoriaId,
      required String descricao,
      required String tipo,
      required int valorCentavos,
      required String data,
      Value<String?> observacao,
      Value<String?> atualizadoEm,
    });
typedef $$LancamentosTableTableUpdateCompanionBuilder =
    LancamentosTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      Value<int> categoriaId,
      Value<String> descricao,
      Value<String> tipo,
      Value<int> valorCentavos,
      Value<String> data,
      Value<String?> observacao,
      Value<String?> atualizadoEm,
    });

final class $$LancamentosTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $LancamentosTableTable,
          LancamentosTableData
        > {
  $$LancamentosTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriasTableTable _categoriaIdTable(_$AppDatabase db) =>
      db.categoriasTable.createAlias(
        $_aliasNameGenerator(
          db.lancamentosTable.categoriaId,
          db.categoriasTable.id,
        ),
      );

  $$CategoriasTableTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableTableManager(
      $_db,
      $_db.categoriasTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ContasPagarTableTable, List<ContasPagarTableData>>
  _contasPagarTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.contasPagarTable,
    aliasName: $_aliasNameGenerator(
      db.lancamentosTable.id,
      db.contasPagarTable.lancamentoId,
    ),
  );

  $$ContasPagarTableTableProcessedTableManager get contasPagarTableRefs {
    final manager = $$ContasPagarTableTableTableManager(
      $_db,
      $_db.contasPagarTable,
    ).filter((f) => f.lancamentoId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contasPagarTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$LancamentosTableTableFilterComposer
    extends Composer<_$AppDatabase, $LancamentosTableTable> {
  $$LancamentosTableTableFilterComposer({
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

  ColumnFilters<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriasTableTableFilterComposer get categoriaId {
    final $$CategoriasTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableFilterComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> contasPagarTableRefs(
    Expression<bool> Function($$ContasPagarTableTableFilterComposer f) f,
  ) {
    final $$ContasPagarTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contasPagarTable,
      getReferencedColumn: (t) => t.lancamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContasPagarTableTableFilterComposer(
            $db: $db,
            $table: $db.contasPagarTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LancamentosTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LancamentosTableTable> {
  $$LancamentosTableTableOrderingComposer({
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

  ColumnOrderings<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tipo => $composableBuilder(
    column: $table.tipo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get data => $composableBuilder(
    column: $table.data,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriasTableTableOrderingComposer get categoriaId {
    final $$CategoriasTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableOrderingComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LancamentosTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LancamentosTableTable> {
  $$LancamentosTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<String> get tipo =>
      $composableBuilder(column: $table.tipo, builder: (column) => column);

  GeneratedColumn<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get data =>
      $composableBuilder(column: $table.data, builder: (column) => column);

  GeneratedColumn<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  $$CategoriasTableTableAnnotationComposer get categoriaId {
    final $$CategoriasTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableAnnotationComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> contasPagarTableRefs<T extends Object>(
    Expression<T> Function($$ContasPagarTableTableAnnotationComposer a) f,
  ) {
    final $$ContasPagarTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contasPagarTable,
      getReferencedColumn: (t) => t.lancamentoId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContasPagarTableTableAnnotationComposer(
            $db: $db,
            $table: $db.contasPagarTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$LancamentosTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LancamentosTableTable,
          LancamentosTableData,
          $$LancamentosTableTableFilterComposer,
          $$LancamentosTableTableOrderingComposer,
          $$LancamentosTableTableAnnotationComposer,
          $$LancamentosTableTableCreateCompanionBuilder,
          $$LancamentosTableTableUpdateCompanionBuilder,
          (LancamentosTableData, $$LancamentosTableTableReferences),
          LancamentosTableData,
          PrefetchHooks Function({bool categoriaId, bool contasPagarTableRefs})
        > {
  $$LancamentosTableTableTableManager(
    _$AppDatabase db,
    $LancamentosTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LancamentosTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LancamentosTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LancamentosTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<String> tipo = const Value.absent(),
                Value<int> valorCentavos = const Value.absent(),
                Value<String> data = const Value.absent(),
                Value<String?> observacao = const Value.absent(),
                Value<String?> atualizadoEm = const Value.absent(),
              }) => LancamentosTableCompanion(
                id: id,
                criadoEm: criadoEm,
                categoriaId: categoriaId,
                descricao: descricao,
                tipo: tipo,
                valorCentavos: valorCentavos,
                data: data,
                observacao: observacao,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                required int categoriaId,
                required String descricao,
                required String tipo,
                required int valorCentavos,
                required String data,
                Value<String?> observacao = const Value.absent(),
                Value<String?> atualizadoEm = const Value.absent(),
              }) => LancamentosTableCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                categoriaId: categoriaId,
                descricao: descricao,
                tipo: tipo,
                valorCentavos: valorCentavos,
                data: data,
                observacao: observacao,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$LancamentosTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({categoriaId = false, contasPagarTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (contasPagarTableRefs) db.contasPagarTable,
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
                        if (categoriaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoriaId,
                                    referencedTable:
                                        $$LancamentosTableTableReferences
                                            ._categoriaIdTable(db),
                                    referencedColumn:
                                        $$LancamentosTableTableReferences
                                            ._categoriaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (contasPagarTableRefs)
                        await $_getPrefetchedData<
                          LancamentosTableData,
                          $LancamentosTableTable,
                          ContasPagarTableData
                        >(
                          currentTable: table,
                          referencedTable: $$LancamentosTableTableReferences
                              ._contasPagarTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$LancamentosTableTableReferences(
                                db,
                                table,
                                p0,
                              ).contasPagarTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.lancamentoId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$LancamentosTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LancamentosTableTable,
      LancamentosTableData,
      $$LancamentosTableTableFilterComposer,
      $$LancamentosTableTableOrderingComposer,
      $$LancamentosTableTableAnnotationComposer,
      $$LancamentosTableTableCreateCompanionBuilder,
      $$LancamentosTableTableUpdateCompanionBuilder,
      (LancamentosTableData, $$LancamentosTableTableReferences),
      LancamentosTableData,
      PrefetchHooks Function({bool categoriaId, bool contasPagarTableRefs})
    >;
typedef $$ContasRecorrentesTableTableCreateCompanionBuilder =
    ContasRecorrentesTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      required int categoriaId,
      required String descricao,
      required int valorCentavos,
      required String frequencia,
      required int diaVencimento,
      required String dataInicio,
      Value<String?> dataFim,
      Value<bool> ativo,
    });
typedef $$ContasRecorrentesTableTableUpdateCompanionBuilder =
    ContasRecorrentesTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      Value<int> categoriaId,
      Value<String> descricao,
      Value<int> valorCentavos,
      Value<String> frequencia,
      Value<int> diaVencimento,
      Value<String> dataInicio,
      Value<String?> dataFim,
      Value<bool> ativo,
    });

final class $$ContasRecorrentesTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ContasRecorrentesTableTable,
          ContasRecorrentesTableData
        > {
  $$ContasRecorrentesTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriasTableTable _categoriaIdTable(_$AppDatabase db) =>
      db.categoriasTable.createAlias(
        $_aliasNameGenerator(
          db.contasRecorrentesTable.categoriaId,
          db.categoriasTable.id,
        ),
      );

  $$CategoriasTableTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableTableManager(
      $_db,
      $_db.categoriasTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$ContasPagarTableTable, List<ContasPagarTableData>>
  _contasPagarTableRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.contasPagarTable,
    aliasName: $_aliasNameGenerator(
      db.contasRecorrentesTable.id,
      db.contasPagarTable.contaRecorrenteId,
    ),
  );

  $$ContasPagarTableTableProcessedTableManager get contasPagarTableRefs {
    final manager = $$ContasPagarTableTableTableManager(
      $_db,
      $_db.contasPagarTable,
    ).filter((f) => f.contaRecorrenteId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _contasPagarTableRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ContasRecorrentesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ContasRecorrentesTableTable> {
  $$ContasRecorrentesTableTableFilterComposer({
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

  ColumnFilters<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get diaVencimento => $composableBuilder(
    column: $table.diaVencimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataInicio => $composableBuilder(
    column: $table.dataInicio,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataFim => $composableBuilder(
    column: $table.dataFim,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriasTableTableFilterComposer get categoriaId {
    final $$CategoriasTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableFilterComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> contasPagarTableRefs(
    Expression<bool> Function($$ContasPagarTableTableFilterComposer f) f,
  ) {
    final $$ContasPagarTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contasPagarTable,
      getReferencedColumn: (t) => t.contaRecorrenteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContasPagarTableTableFilterComposer(
            $db: $db,
            $table: $db.contasPagarTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContasRecorrentesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ContasRecorrentesTableTable> {
  $$ContasRecorrentesTableTableOrderingComposer({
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

  ColumnOrderings<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get diaVencimento => $composableBuilder(
    column: $table.diaVencimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataInicio => $composableBuilder(
    column: $table.dataInicio,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataFim => $composableBuilder(
    column: $table.dataFim,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get ativo => $composableBuilder(
    column: $table.ativo,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriasTableTableOrderingComposer get categoriaId {
    final $$CategoriasTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableOrderingComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ContasRecorrentesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContasRecorrentesTableTable> {
  $$ContasRecorrentesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get frequencia => $composableBuilder(
    column: $table.frequencia,
    builder: (column) => column,
  );

  GeneratedColumn<int> get diaVencimento => $composableBuilder(
    column: $table.diaVencimento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dataInicio => $composableBuilder(
    column: $table.dataInicio,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dataFim =>
      $composableBuilder(column: $table.dataFim, builder: (column) => column);

  GeneratedColumn<bool> get ativo =>
      $composableBuilder(column: $table.ativo, builder: (column) => column);

  $$CategoriasTableTableAnnotationComposer get categoriaId {
    final $$CategoriasTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableAnnotationComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> contasPagarTableRefs<T extends Object>(
    Expression<T> Function($$ContasPagarTableTableAnnotationComposer a) f,
  ) {
    final $$ContasPagarTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.contasPagarTable,
      getReferencedColumn: (t) => t.contaRecorrenteId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ContasPagarTableTableAnnotationComposer(
            $db: $db,
            $table: $db.contasPagarTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ContasRecorrentesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContasRecorrentesTableTable,
          ContasRecorrentesTableData,
          $$ContasRecorrentesTableTableFilterComposer,
          $$ContasRecorrentesTableTableOrderingComposer,
          $$ContasRecorrentesTableTableAnnotationComposer,
          $$ContasRecorrentesTableTableCreateCompanionBuilder,
          $$ContasRecorrentesTableTableUpdateCompanionBuilder,
          (ContasRecorrentesTableData, $$ContasRecorrentesTableTableReferences),
          ContasRecorrentesTableData,
          PrefetchHooks Function({bool categoriaId, bool contasPagarTableRefs})
        > {
  $$ContasRecorrentesTableTableTableManager(
    _$AppDatabase db,
    $ContasRecorrentesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContasRecorrentesTableTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ContasRecorrentesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ContasRecorrentesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<int> valorCentavos = const Value.absent(),
                Value<String> frequencia = const Value.absent(),
                Value<int> diaVencimento = const Value.absent(),
                Value<String> dataInicio = const Value.absent(),
                Value<String?> dataFim = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
              }) => ContasRecorrentesTableCompanion(
                id: id,
                criadoEm: criadoEm,
                categoriaId: categoriaId,
                descricao: descricao,
                valorCentavos: valorCentavos,
                frequencia: frequencia,
                diaVencimento: diaVencimento,
                dataInicio: dataInicio,
                dataFim: dataFim,
                ativo: ativo,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                required int categoriaId,
                required String descricao,
                required int valorCentavos,
                required String frequencia,
                required int diaVencimento,
                required String dataInicio,
                Value<String?> dataFim = const Value.absent(),
                Value<bool> ativo = const Value.absent(),
              }) => ContasRecorrentesTableCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                categoriaId: categoriaId,
                descricao: descricao,
                valorCentavos: valorCentavos,
                frequencia: frequencia,
                diaVencimento: diaVencimento,
                dataInicio: dataInicio,
                dataFim: dataFim,
                ativo: ativo,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ContasRecorrentesTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({categoriaId = false, contasPagarTableRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (contasPagarTableRefs) db.contasPagarTable,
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
                        if (categoriaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoriaId,
                                    referencedTable:
                                        $$ContasRecorrentesTableTableReferences
                                            ._categoriaIdTable(db),
                                    referencedColumn:
                                        $$ContasRecorrentesTableTableReferences
                                            ._categoriaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (contasPagarTableRefs)
                        await $_getPrefetchedData<
                          ContasRecorrentesTableData,
                          $ContasRecorrentesTableTable,
                          ContasPagarTableData
                        >(
                          currentTable: table,
                          referencedTable:
                              $$ContasRecorrentesTableTableReferences
                                  ._contasPagarTableRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$ContasRecorrentesTableTableReferences(
                                db,
                                table,
                                p0,
                              ).contasPagarTableRefs,
                          referencedItemsForCurrentItem:
                              (item, referencedItems) => referencedItems.where(
                                (e) => e.contaRecorrenteId == item.id,
                              ),
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ContasRecorrentesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContasRecorrentesTableTable,
      ContasRecorrentesTableData,
      $$ContasRecorrentesTableTableFilterComposer,
      $$ContasRecorrentesTableTableOrderingComposer,
      $$ContasRecorrentesTableTableAnnotationComposer,
      $$ContasRecorrentesTableTableCreateCompanionBuilder,
      $$ContasRecorrentesTableTableUpdateCompanionBuilder,
      (ContasRecorrentesTableData, $$ContasRecorrentesTableTableReferences),
      ContasRecorrentesTableData,
      PrefetchHooks Function({bool categoriaId, bool contasPagarTableRefs})
    >;
typedef $$ContasPagarTableTableCreateCompanionBuilder =
    ContasPagarTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      required int categoriaId,
      Value<int?> lancamentoId,
      Value<int?> contaRecorrenteId,
      required String descricao,
      required int valorCentavos,
      required String dataVencimento,
      Value<String> situacao,
      Value<String?> dataPagamento,
      Value<String?> observacao,
      Value<String?> atualizadoEm,
    });
typedef $$ContasPagarTableTableUpdateCompanionBuilder =
    ContasPagarTableCompanion Function({
      Value<int> id,
      Value<String> criadoEm,
      Value<int> categoriaId,
      Value<int?> lancamentoId,
      Value<int?> contaRecorrenteId,
      Value<String> descricao,
      Value<int> valorCentavos,
      Value<String> dataVencimento,
      Value<String> situacao,
      Value<String?> dataPagamento,
      Value<String?> observacao,
      Value<String?> atualizadoEm,
    });

final class $$ContasPagarTableTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ContasPagarTableTable,
          ContasPagarTableData
        > {
  $$ContasPagarTableTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $CategoriasTableTable _categoriaIdTable(_$AppDatabase db) =>
      db.categoriasTable.createAlias(
        $_aliasNameGenerator(
          db.contasPagarTable.categoriaId,
          db.categoriasTable.id,
        ),
      );

  $$CategoriasTableTableProcessedTableManager get categoriaId {
    final $_column = $_itemColumn<int>('categoria_id')!;

    final manager = $$CategoriasTableTableTableManager(
      $_db,
      $_db.categoriasTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoriaIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $LancamentosTableTable _lancamentoIdTable(_$AppDatabase db) =>
      db.lancamentosTable.createAlias(
        $_aliasNameGenerator(
          db.contasPagarTable.lancamentoId,
          db.lancamentosTable.id,
        ),
      );

  $$LancamentosTableTableProcessedTableManager? get lancamentoId {
    final $_column = $_itemColumn<int>('lancamento_id');
    if ($_column == null) return null;
    final manager = $$LancamentosTableTableTableManager(
      $_db,
      $_db.lancamentosTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lancamentoIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ContasRecorrentesTableTable _contaRecorrenteIdTable(
    _$AppDatabase db,
  ) => db.contasRecorrentesTable.createAlias(
    $_aliasNameGenerator(
      db.contasPagarTable.contaRecorrenteId,
      db.contasRecorrentesTable.id,
    ),
  );

  $$ContasRecorrentesTableTableProcessedTableManager? get contaRecorrenteId {
    final $_column = $_itemColumn<int>('conta_recorrente_id');
    if ($_column == null) return null;
    final manager = $$ContasRecorrentesTableTableTableManager(
      $_db,
      $_db.contasRecorrentesTable,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_contaRecorrenteIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ContasPagarTableTableFilterComposer
    extends Composer<_$AppDatabase, $ContasPagarTableTable> {
  $$ContasPagarTableTableFilterComposer({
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

  ColumnFilters<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataVencimento => $composableBuilder(
    column: $table.dataVencimento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get situacao => $composableBuilder(
    column: $table.situacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dataPagamento => $composableBuilder(
    column: $table.dataPagamento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnFilters(column),
  );

  $$CategoriasTableTableFilterComposer get categoriaId {
    final $$CategoriasTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableFilterComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LancamentosTableTableFilterComposer get lancamentoId {
    final $$LancamentosTableTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lancamentoId,
      referencedTable: $db.lancamentosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LancamentosTableTableFilterComposer(
            $db: $db,
            $table: $db.lancamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContasRecorrentesTableTableFilterComposer get contaRecorrenteId {
    final $$ContasRecorrentesTableTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.contaRecorrenteId,
          referencedTable: $db.contasRecorrentesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContasRecorrentesTableTableFilterComposer(
                $db: $db,
                $table: $db.contasRecorrentesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ContasPagarTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ContasPagarTableTable> {
  $$ContasPagarTableTableOrderingComposer({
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

  ColumnOrderings<String> get criadoEm => $composableBuilder(
    column: $table.criadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descricao => $composableBuilder(
    column: $table.descricao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataVencimento => $composableBuilder(
    column: $table.dataVencimento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get situacao => $composableBuilder(
    column: $table.situacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dataPagamento => $composableBuilder(
    column: $table.dataPagamento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => ColumnOrderings(column),
  );

  $$CategoriasTableTableOrderingComposer get categoriaId {
    final $$CategoriasTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableOrderingComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LancamentosTableTableOrderingComposer get lancamentoId {
    final $$LancamentosTableTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lancamentoId,
      referencedTable: $db.lancamentosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LancamentosTableTableOrderingComposer(
            $db: $db,
            $table: $db.lancamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContasRecorrentesTableTableOrderingComposer get contaRecorrenteId {
    final $$ContasRecorrentesTableTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.contaRecorrenteId,
          referencedTable: $db.contasRecorrentesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContasRecorrentesTableTableOrderingComposer(
                $db: $db,
                $table: $db.contasRecorrentesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ContasPagarTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ContasPagarTableTable> {
  $$ContasPagarTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get criadoEm =>
      $composableBuilder(column: $table.criadoEm, builder: (column) => column);

  GeneratedColumn<String> get descricao =>
      $composableBuilder(column: $table.descricao, builder: (column) => column);

  GeneratedColumn<int> get valorCentavos => $composableBuilder(
    column: $table.valorCentavos,
    builder: (column) => column,
  );

  GeneratedColumn<String> get dataVencimento => $composableBuilder(
    column: $table.dataVencimento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get situacao =>
      $composableBuilder(column: $table.situacao, builder: (column) => column);

  GeneratedColumn<String> get dataPagamento => $composableBuilder(
    column: $table.dataPagamento,
    builder: (column) => column,
  );

  GeneratedColumn<String> get observacao => $composableBuilder(
    column: $table.observacao,
    builder: (column) => column,
  );

  GeneratedColumn<String> get atualizadoEm => $composableBuilder(
    column: $table.atualizadoEm,
    builder: (column) => column,
  );

  $$CategoriasTableTableAnnotationComposer get categoriaId {
    final $$CategoriasTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoriaId,
      referencedTable: $db.categoriasTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$CategoriasTableTableAnnotationComposer(
            $db: $db,
            $table: $db.categoriasTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$LancamentosTableTableAnnotationComposer get lancamentoId {
    final $$LancamentosTableTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lancamentoId,
      referencedTable: $db.lancamentosTable,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LancamentosTableTableAnnotationComposer(
            $db: $db,
            $table: $db.lancamentosTable,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ContasRecorrentesTableTableAnnotationComposer get contaRecorrenteId {
    final $$ContasRecorrentesTableTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.contaRecorrenteId,
          referencedTable: $db.contasRecorrentesTable,
          getReferencedColumn: (t) => t.id,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ContasRecorrentesTableTableAnnotationComposer(
                $db: $db,
                $table: $db.contasRecorrentesTable,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ContasPagarTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ContasPagarTableTable,
          ContasPagarTableData,
          $$ContasPagarTableTableFilterComposer,
          $$ContasPagarTableTableOrderingComposer,
          $$ContasPagarTableTableAnnotationComposer,
          $$ContasPagarTableTableCreateCompanionBuilder,
          $$ContasPagarTableTableUpdateCompanionBuilder,
          (ContasPagarTableData, $$ContasPagarTableTableReferences),
          ContasPagarTableData,
          PrefetchHooks Function({
            bool categoriaId,
            bool lancamentoId,
            bool contaRecorrenteId,
          })
        > {
  $$ContasPagarTableTableTableManager(
    _$AppDatabase db,
    $ContasPagarTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ContasPagarTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ContasPagarTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ContasPagarTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                Value<int> categoriaId = const Value.absent(),
                Value<int?> lancamentoId = const Value.absent(),
                Value<int?> contaRecorrenteId = const Value.absent(),
                Value<String> descricao = const Value.absent(),
                Value<int> valorCentavos = const Value.absent(),
                Value<String> dataVencimento = const Value.absent(),
                Value<String> situacao = const Value.absent(),
                Value<String?> dataPagamento = const Value.absent(),
                Value<String?> observacao = const Value.absent(),
                Value<String?> atualizadoEm = const Value.absent(),
              }) => ContasPagarTableCompanion(
                id: id,
                criadoEm: criadoEm,
                categoriaId: categoriaId,
                lancamentoId: lancamentoId,
                contaRecorrenteId: contaRecorrenteId,
                descricao: descricao,
                valorCentavos: valorCentavos,
                dataVencimento: dataVencimento,
                situacao: situacao,
                dataPagamento: dataPagamento,
                observacao: observacao,
                atualizadoEm: atualizadoEm,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> criadoEm = const Value.absent(),
                required int categoriaId,
                Value<int?> lancamentoId = const Value.absent(),
                Value<int?> contaRecorrenteId = const Value.absent(),
                required String descricao,
                required int valorCentavos,
                required String dataVencimento,
                Value<String> situacao = const Value.absent(),
                Value<String?> dataPagamento = const Value.absent(),
                Value<String?> observacao = const Value.absent(),
                Value<String?> atualizadoEm = const Value.absent(),
              }) => ContasPagarTableCompanion.insert(
                id: id,
                criadoEm: criadoEm,
                categoriaId: categoriaId,
                lancamentoId: lancamentoId,
                contaRecorrenteId: contaRecorrenteId,
                descricao: descricao,
                valorCentavos: valorCentavos,
                dataVencimento: dataVencimento,
                situacao: situacao,
                dataPagamento: dataPagamento,
                observacao: observacao,
                atualizadoEm: atualizadoEm,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$ContasPagarTableTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                categoriaId = false,
                lancamentoId = false,
                contaRecorrenteId = false,
              }) {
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
                        if (categoriaId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.categoriaId,
                                    referencedTable:
                                        $$ContasPagarTableTableReferences
                                            ._categoriaIdTable(db),
                                    referencedColumn:
                                        $$ContasPagarTableTableReferences
                                            ._categoriaIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (lancamentoId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.lancamentoId,
                                    referencedTable:
                                        $$ContasPagarTableTableReferences
                                            ._lancamentoIdTable(db),
                                    referencedColumn:
                                        $$ContasPagarTableTableReferences
                                            ._lancamentoIdTable(db)
                                            .id,
                                  )
                                  as T;
                        }
                        if (contaRecorrenteId) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.contaRecorrenteId,
                                    referencedTable:
                                        $$ContasPagarTableTableReferences
                                            ._contaRecorrenteIdTable(db),
                                    referencedColumn:
                                        $$ContasPagarTableTableReferences
                                            ._contaRecorrenteIdTable(db)
                                            .id,
                                  )
                                  as T;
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

typedef $$ContasPagarTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ContasPagarTableTable,
      ContasPagarTableData,
      $$ContasPagarTableTableFilterComposer,
      $$ContasPagarTableTableOrderingComposer,
      $$ContasPagarTableTableAnnotationComposer,
      $$ContasPagarTableTableCreateCompanionBuilder,
      $$ContasPagarTableTableUpdateCompanionBuilder,
      (ContasPagarTableData, $$ContasPagarTableTableReferences),
      ContasPagarTableData,
      PrefetchHooks Function({
        bool categoriaId,
        bool lancamentoId,
        bool contaRecorrenteId,
      })
    >;
typedef $$ConfiguracoesTableTableCreateCompanionBuilder =
    ConfiguracoesTableCompanion Function({
      Value<int> id,
      required String chave,
      required String valor,
    });
typedef $$ConfiguracoesTableTableUpdateCompanionBuilder =
    ConfiguracoesTableCompanion Function({
      Value<int> id,
      Value<String> chave,
      Value<String> valor,
    });

class $$ConfiguracoesTableTableFilterComposer
    extends Composer<_$AppDatabase, $ConfiguracoesTableTable> {
  $$ConfiguracoesTableTableFilterComposer({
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

  ColumnFilters<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConfiguracoesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ConfiguracoesTableTable> {
  $$ConfiguracoesTableTableOrderingComposer({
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

  ColumnOrderings<String> get chave => $composableBuilder(
    column: $table.chave,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get valor => $composableBuilder(
    column: $table.valor,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConfiguracoesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ConfiguracoesTableTable> {
  $$ConfiguracoesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get chave =>
      $composableBuilder(column: $table.chave, builder: (column) => column);

  GeneratedColumn<String> get valor =>
      $composableBuilder(column: $table.valor, builder: (column) => column);
}

class $$ConfiguracoesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ConfiguracoesTableTable,
          ConfiguracoesTableData,
          $$ConfiguracoesTableTableFilterComposer,
          $$ConfiguracoesTableTableOrderingComposer,
          $$ConfiguracoesTableTableAnnotationComposer,
          $$ConfiguracoesTableTableCreateCompanionBuilder,
          $$ConfiguracoesTableTableUpdateCompanionBuilder,
          (
            ConfiguracoesTableData,
            BaseReferences<
              _$AppDatabase,
              $ConfiguracoesTableTable,
              ConfiguracoesTableData
            >,
          ),
          ConfiguracoesTableData,
          PrefetchHooks Function()
        > {
  $$ConfiguracoesTableTableTableManager(
    _$AppDatabase db,
    $ConfiguracoesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ConfiguracoesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ConfiguracoesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ConfiguracoesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> chave = const Value.absent(),
                Value<String> valor = const Value.absent(),
              }) => ConfiguracoesTableCompanion(
                id: id,
                chave: chave,
                valor: valor,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String chave,
                required String valor,
              }) => ConfiguracoesTableCompanion.insert(
                id: id,
                chave: chave,
                valor: valor,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConfiguracoesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ConfiguracoesTableTable,
      ConfiguracoesTableData,
      $$ConfiguracoesTableTableFilterComposer,
      $$ConfiguracoesTableTableOrderingComposer,
      $$ConfiguracoesTableTableAnnotationComposer,
      $$ConfiguracoesTableTableCreateCompanionBuilder,
      $$ConfiguracoesTableTableUpdateCompanionBuilder,
      (
        ConfiguracoesTableData,
        BaseReferences<
          _$AppDatabase,
          $ConfiguracoesTableTable,
          ConfiguracoesTableData
        >,
      ),
      ConfiguracoesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriasTableTableTableManager get categoriasTable =>
      $$CategoriasTableTableTableManager(_db, _db.categoriasTable);
  $$LancamentosTableTableTableManager get lancamentosTable =>
      $$LancamentosTableTableTableManager(_db, _db.lancamentosTable);
  $$ContasRecorrentesTableTableTableManager get contasRecorrentesTable =>
      $$ContasRecorrentesTableTableTableManager(
        _db,
        _db.contasRecorrentesTable,
      );
  $$ContasPagarTableTableTableManager get contasPagarTable =>
      $$ContasPagarTableTableTableManager(_db, _db.contasPagarTable);
  $$ConfiguracoesTableTableTableManager get configuracoesTable =>
      $$ConfiguracoesTableTableTableManager(_db, _db.configuracoesTable);
}
