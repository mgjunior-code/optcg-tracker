// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'round.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetRoundEntryCollection on Isar {
  IsarCollection<RoundEntry> get roundEntrys => this.collection();
}

const RoundEntrySchema = CollectionSchema(
  name: r'RoundEntry',
  id: -5924167168805665604,
  properties: {
    r'myLeaderId': PropertySchema(
      id: 0,
      name: r'myLeaderId',
      type: IsarType.string,
    ),
    r'notes': PropertySchema(
      id: 1,
      name: r'notes',
      type: IsarType.string,
    ),
    r'oppLeaderId': PropertySchema(
      id: 2,
      name: r'oppLeaderId',
      type: IsarType.string,
    ),
    r'outcome': PropertySchema(
      id: 3,
      name: r'outcome',
      type: IsarType.byte,
      enumMap: _RoundEntryoutcomeEnumValueMap,
    ),
    r'roundNumber': PropertySchema(
      id: 4,
      name: r'roundNumber',
      type: IsarType.long,
    ),
    r'start': PropertySchema(
      id: 5,
      name: r'start',
      type: IsarType.byte,
      enumMap: _RoundEntrystartEnumValueMap,
    ),
    r'tournamentId': PropertySchema(
      id: 6,
      name: r'tournamentId',
      type: IsarType.long,
    ),
    r'wonCoinFlip': PropertySchema(
      id: 7,
      name: r'wonCoinFlip',
      type: IsarType.bool,
    )
  },
  estimateSize: _roundEntryEstimateSize,
  serialize: _roundEntrySerialize,
  deserialize: _roundEntryDeserialize,
  deserializeProp: _roundEntryDeserializeProp,
  idName: r'id',
  indexes: {
    r'tournamentId': IndexSchema(
      id: -716810079468899455,
      name: r'tournamentId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'tournamentId',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _roundEntryGetId,
  getLinks: _roundEntryGetLinks,
  attach: _roundEntryAttach,
  version: '3.1.0+1',
);

int _roundEntryEstimateSize(
  RoundEntry object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.myLeaderId.length * 3;
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  bytesCount += 3 + object.oppLeaderId.length * 3;
  return bytesCount;
}

void _roundEntrySerialize(
  RoundEntry object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.myLeaderId);
  writer.writeString(offsets[1], object.notes);
  writer.writeString(offsets[2], object.oppLeaderId);
  writer.writeByte(offsets[3], object.outcome.index);
  writer.writeLong(offsets[4], object.roundNumber);
  writer.writeByte(offsets[5], object.start.index);
  writer.writeLong(offsets[6], object.tournamentId);
  writer.writeBool(offsets[7], object.wonCoinFlip);
}

RoundEntry _roundEntryDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = RoundEntry();
  object.id = id;
  object.myLeaderId = reader.readString(offsets[0]);
  object.notes = reader.readStringOrNull(offsets[1]);
  object.oppLeaderId = reader.readString(offsets[2]);
  object.outcome =
      _RoundEntryoutcomeValueEnumMap[reader.readByteOrNull(offsets[3])] ??
          Outcome.draw;
  object.roundNumber = reader.readLong(offsets[4]);
  object.start =
      _RoundEntrystartValueEnumMap[reader.readByteOrNull(offsets[5])] ??
          Start.unknown;
  object.tournamentId = reader.readLong(offsets[6]);
  object.wonCoinFlip = reader.readBool(offsets[7]);
  return object;
}

P _roundEntryDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readStringOrNull(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (_RoundEntryoutcomeValueEnumMap[reader.readByteOrNull(offset)] ??
          Outcome.draw) as P;
    case 4:
      return (reader.readLong(offset)) as P;
    case 5:
      return (_RoundEntrystartValueEnumMap[reader.readByteOrNull(offset)] ??
          Start.unknown) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readBool(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

const _RoundEntryoutcomeEnumValueMap = {
  'draw': 0,
  'win': 1,
  'loss': 2,
};
const _RoundEntryoutcomeValueEnumMap = {
  0: Outcome.draw,
  1: Outcome.win,
  2: Outcome.loss,
};
const _RoundEntrystartEnumValueMap = {
  'unknown': 0,
  'first': 1,
  'second': 2,
};
const _RoundEntrystartValueEnumMap = {
  0: Start.unknown,
  1: Start.first,
  2: Start.second,
};

Id _roundEntryGetId(RoundEntry object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _roundEntryGetLinks(RoundEntry object) {
  return [];
}

void _roundEntryAttach(IsarCollection<dynamic> col, Id id, RoundEntry object) {
  object.id = id;
}

extension RoundEntryQueryWhereSort
    on QueryBuilder<RoundEntry, RoundEntry, QWhere> {
  QueryBuilder<RoundEntry, RoundEntry, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhere> anyTournamentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'tournamentId'),
      );
    });
  }
}

extension RoundEntryQueryWhere
    on QueryBuilder<RoundEntry, RoundEntry, QWhereClause> {
  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> tournamentIdEqualTo(
      int tournamentId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'tournamentId',
        value: [tournamentId],
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause>
      tournamentIdNotEqualTo(int tournamentId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tournamentId',
              lower: [],
              upper: [tournamentId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tournamentId',
              lower: [tournamentId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tournamentId',
              lower: [tournamentId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'tournamentId',
              lower: [],
              upper: [tournamentId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause>
      tournamentIdGreaterThan(
    int tournamentId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'tournamentId',
        lower: [tournamentId],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> tournamentIdLessThan(
    int tournamentId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'tournamentId',
        lower: [],
        upper: [tournamentId],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterWhereClause> tournamentIdBetween(
    int lowerTournamentId,
    int upperTournamentId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'tournamentId',
        lower: [lowerTournamentId],
        includeLower: includeLower,
        upper: [upperTournamentId],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension RoundEntryQueryFilter
    on QueryBuilder<RoundEntry, RoundEntry, QFilterCondition> {
  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> myLeaderIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'myLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      myLeaderIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'myLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      myLeaderIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'myLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> myLeaderIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'myLeaderId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      myLeaderIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'myLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      myLeaderIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'myLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      myLeaderIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'myLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> myLeaderIdMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'myLeaderId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      myLeaderIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'myLeaderId',
        value: '',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      myLeaderIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'myLeaderId',
        value: '',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'notes',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'notes',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'notes',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'oppLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'oppLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'oppLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'oppLeaderId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'oppLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'oppLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'oppLeaderId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'oppLeaderId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'oppLeaderId',
        value: '',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      oppLeaderIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'oppLeaderId',
        value: '',
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> outcomeEqualTo(
      Outcome value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'outcome',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      outcomeGreaterThan(
    Outcome value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'outcome',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> outcomeLessThan(
    Outcome value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'outcome',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> outcomeBetween(
    Outcome lower,
    Outcome upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'outcome',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      roundNumberEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'roundNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      roundNumberGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'roundNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      roundNumberLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'roundNumber',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      roundNumberBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'roundNumber',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> startEqualTo(
      Start value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'start',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> startGreaterThan(
    Start value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'start',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> startLessThan(
    Start value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'start',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition> startBetween(
    Start lower,
    Start upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'start',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      tournamentIdEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tournamentId',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      tournamentIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tournamentId',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      tournamentIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tournamentId',
        value: value,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      tournamentIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tournamentId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterFilterCondition>
      wonCoinFlipEqualTo(bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'wonCoinFlip',
        value: value,
      ));
    });
  }
}

extension RoundEntryQueryObject
    on QueryBuilder<RoundEntry, RoundEntry, QFilterCondition> {}

extension RoundEntryQueryLinks
    on QueryBuilder<RoundEntry, RoundEntry, QFilterCondition> {}

extension RoundEntryQuerySortBy
    on QueryBuilder<RoundEntry, RoundEntry, QSortBy> {
  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByMyLeaderId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myLeaderId', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByMyLeaderIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myLeaderId', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByOppLeaderId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'oppLeaderId', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByOppLeaderIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'oppLeaderId', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByOutcomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByRoundNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roundNumber', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByRoundNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roundNumber', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByTournamentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tournamentId', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByTournamentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tournamentId', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByWonCoinFlip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wonCoinFlip', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> sortByWonCoinFlipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wonCoinFlip', Sort.desc);
    });
  }
}

extension RoundEntryQuerySortThenBy
    on QueryBuilder<RoundEntry, RoundEntry, QSortThenBy> {
  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByMyLeaderId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myLeaderId', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByMyLeaderIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myLeaderId', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByOppLeaderId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'oppLeaderId', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByOppLeaderIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'oppLeaderId', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByOutcomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByRoundNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roundNumber', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByRoundNumberDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'roundNumber', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByTournamentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tournamentId', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByTournamentIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tournamentId', Sort.desc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByWonCoinFlip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wonCoinFlip', Sort.asc);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QAfterSortBy> thenByWonCoinFlipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'wonCoinFlip', Sort.desc);
    });
  }
}

extension RoundEntryQueryWhereDistinct
    on QueryBuilder<RoundEntry, RoundEntry, QDistinct> {
  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByMyLeaderId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'myLeaderId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByNotes(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByOppLeaderId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'oppLeaderId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'outcome');
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByRoundNumber() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'roundNumber');
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'start');
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByTournamentId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tournamentId');
    });
  }

  QueryBuilder<RoundEntry, RoundEntry, QDistinct> distinctByWonCoinFlip() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'wonCoinFlip');
    });
  }
}

extension RoundEntryQueryProperty
    on QueryBuilder<RoundEntry, RoundEntry, QQueryProperty> {
  QueryBuilder<RoundEntry, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<RoundEntry, String, QQueryOperations> myLeaderIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'myLeaderId');
    });
  }

  QueryBuilder<RoundEntry, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<RoundEntry, String, QQueryOperations> oppLeaderIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'oppLeaderId');
    });
  }

  QueryBuilder<RoundEntry, Outcome, QQueryOperations> outcomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'outcome');
    });
  }

  QueryBuilder<RoundEntry, int, QQueryOperations> roundNumberProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'roundNumber');
    });
  }

  QueryBuilder<RoundEntry, Start, QQueryOperations> startProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'start');
    });
  }

  QueryBuilder<RoundEntry, int, QQueryOperations> tournamentIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tournamentId');
    });
  }

  QueryBuilder<RoundEntry, bool, QQueryOperations> wonCoinFlipProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'wonCoinFlip');
    });
  }
}
