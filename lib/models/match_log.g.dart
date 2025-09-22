// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'match_log.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetMatchLogCollection on Isar {
  IsarCollection<MatchLog> get matchLogs => this.collection();
}

const MatchLogSchema = CollectionSchema(
  name: r'MatchLog',
  id: -4586890566267833270,
  properties: {
    r'coinFlip': PropertySchema(
      id: 0,
      name: r'coinFlip',
      type: IsarType.long,
    ),
    r'date': PropertySchema(
      id: 1,
      name: r'date',
      type: IsarType.dateTime,
    ),
    r'myDeckId': PropertySchema(
      id: 2,
      name: r'myDeckId',
      type: IsarType.long,
    ),
    r'notes': PropertySchema(
      id: 3,
      name: r'notes',
      type: IsarType.string,
    ),
    r'opponentDeckName': PropertySchema(
      id: 4,
      name: r'opponentDeckName',
      type: IsarType.string,
    ),
    r'opponentLeader': PropertySchema(
      id: 5,
      name: r'opponentLeader',
      type: IsarType.string,
    ),
    r'outcome': PropertySchema(
      id: 6,
      name: r'outcome',
      type: IsarType.long,
    ),
    r'score': PropertySchema(
      id: 7,
      name: r'score',
      type: IsarType.string,
    ),
    r'start': PropertySchema(
      id: 8,
      name: r'start',
      type: IsarType.long,
    )
  },
  estimateSize: _matchLogEstimateSize,
  serialize: _matchLogSerialize,
  deserialize: _matchLogDeserialize,
  deserializeProp: _matchLogDeserializeProp,
  idName: r'id',
  indexes: {
    r'myDeckId': IndexSchema(
      id: 2533075931645520667,
      name: r'myDeckId',
      unique: false,
      replace: false,
      properties: [
        IndexPropertySchema(
          name: r'myDeckId',
          type: IndexType.value,
          caseSensitive: false,
        )
      ],
    )
  },
  links: {},
  embeddedSchemas: {},
  getId: _matchLogGetId,
  getLinks: _matchLogGetLinks,
  attach: _matchLogAttach,
  version: '3.1.0+1',
);

int _matchLogEstimateSize(
  MatchLog object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  {
    final value = object.notes;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.opponentDeckName;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.opponentLeader;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  {
    final value = object.score;
    if (value != null) {
      bytesCount += 3 + value.length * 3;
    }
  }
  return bytesCount;
}

void _matchLogSerialize(
  MatchLog object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.coinFlip);
  writer.writeDateTime(offsets[1], object.date);
  writer.writeLong(offsets[2], object.myDeckId);
  writer.writeString(offsets[3], object.notes);
  writer.writeString(offsets[4], object.opponentDeckName);
  writer.writeString(offsets[5], object.opponentLeader);
  writer.writeLong(offsets[6], object.outcome);
  writer.writeString(offsets[7], object.score);
  writer.writeLong(offsets[8], object.start);
}

MatchLog _matchLogDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = MatchLog();
  object.coinFlip = reader.readLong(offsets[0]);
  object.date = reader.readDateTime(offsets[1]);
  object.id = id;
  object.myDeckId = reader.readLong(offsets[2]);
  object.notes = reader.readStringOrNull(offsets[3]);
  object.opponentDeckName = reader.readStringOrNull(offsets[4]);
  object.opponentLeader = reader.readStringOrNull(offsets[5]);
  object.outcome = reader.readLong(offsets[6]);
  object.score = reader.readStringOrNull(offsets[7]);
  object.start = reader.readLong(offsets[8]);
  return object;
}

P _matchLogDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readStringOrNull(offset)) as P;
    case 4:
      return (reader.readStringOrNull(offset)) as P;
    case 5:
      return (reader.readStringOrNull(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readStringOrNull(offset)) as P;
    case 8:
      return (reader.readLong(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _matchLogGetId(MatchLog object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _matchLogGetLinks(MatchLog object) {
  return [];
}

void _matchLogAttach(IsarCollection<dynamic> col, Id id, MatchLog object) {
  object.id = id;
}

extension MatchLogQueryWhereSort on QueryBuilder<MatchLog, MatchLog, QWhere> {
  QueryBuilder<MatchLog, MatchLog, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhere> anyMyDeckId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        const IndexWhereClause.any(indexName: r'myDeckId'),
      );
    });
  }
}

extension MatchLogQueryWhere on QueryBuilder<MatchLog, MatchLog, QWhereClause> {
  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> idBetween(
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

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> myDeckIdEqualTo(
      int myDeckId) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.equalTo(
        indexName: r'myDeckId',
        value: [myDeckId],
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> myDeckIdNotEqualTo(
      int myDeckId) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'myDeckId',
              lower: [],
              upper: [myDeckId],
              includeUpper: false,
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'myDeckId',
              lower: [myDeckId],
              includeLower: false,
              upper: [],
            ));
      } else {
        return query
            .addWhereClause(IndexWhereClause.between(
              indexName: r'myDeckId',
              lower: [myDeckId],
              includeLower: false,
              upper: [],
            ))
            .addWhereClause(IndexWhereClause.between(
              indexName: r'myDeckId',
              lower: [],
              upper: [myDeckId],
              includeUpper: false,
            ));
      }
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> myDeckIdGreaterThan(
    int myDeckId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'myDeckId',
        lower: [myDeckId],
        includeLower: include,
        upper: [],
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> myDeckIdLessThan(
    int myDeckId, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'myDeckId',
        lower: [],
        upper: [myDeckId],
        includeUpper: include,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterWhereClause> myDeckIdBetween(
    int lowerMyDeckId,
    int upperMyDeckId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IndexWhereClause.between(
        indexName: r'myDeckId',
        lower: [lowerMyDeckId],
        includeLower: includeLower,
        upper: [upperMyDeckId],
        includeUpper: includeUpper,
      ));
    });
  }
}

extension MatchLogQueryFilter
    on QueryBuilder<MatchLog, MatchLog, QFilterCondition> {
  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> coinFlipEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'coinFlip',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> coinFlipGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'coinFlip',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> coinFlipLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'coinFlip',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> coinFlipBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'coinFlip',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> dateEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> dateGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> dateLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'date',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> dateBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'date',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> idBetween(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> myDeckIdEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'myDeckId',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> myDeckIdGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'myDeckId',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> myDeckIdLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'myDeckId',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> myDeckIdBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'myDeckId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'notes',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesEqualTo(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesGreaterThan(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesLessThan(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesBetween(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesStartsWith(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesEndsWith(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesContains(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesMatches(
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> notesIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'notes',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'opponentDeckName',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'opponentDeckName',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'opponentDeckName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'opponentDeckName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'opponentDeckName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'opponentDeckName',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'opponentDeckName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'opponentDeckName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'opponentDeckName',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'opponentDeckName',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'opponentDeckName',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentDeckNameIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'opponentDeckName',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'opponentLeader',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'opponentLeader',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> opponentLeaderEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'opponentLeader',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'opponentLeader',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'opponentLeader',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> opponentLeaderBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'opponentLeader',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'opponentLeader',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'opponentLeader',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'opponentLeader',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> opponentLeaderMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'opponentLeader',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'opponentLeader',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition>
      opponentLeaderIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'opponentLeader',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> outcomeEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'outcome',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> outcomeGreaterThan(
    int value, {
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> outcomeLessThan(
    int value, {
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> outcomeBetween(
    int lower,
    int upper, {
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'score',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'score',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreEqualTo(
    String? value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'score',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreGreaterThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'score',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreLessThan(
    String? value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'score',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreBetween(
    String? lower,
    String? upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'score',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'score',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'score',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreContains(
      String value,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'score',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreMatches(
      String pattern,
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'score',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'score',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> scoreIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'score',
        value: '',
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> startEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'start',
        value: value,
      ));
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> startGreaterThan(
    int value, {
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> startLessThan(
    int value, {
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

  QueryBuilder<MatchLog, MatchLog, QAfterFilterCondition> startBetween(
    int lower,
    int upper, {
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
}

extension MatchLogQueryObject
    on QueryBuilder<MatchLog, MatchLog, QFilterCondition> {}

extension MatchLogQueryLinks
    on QueryBuilder<MatchLog, MatchLog, QFilterCondition> {}

extension MatchLogQuerySortBy on QueryBuilder<MatchLog, MatchLog, QSortBy> {
  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByCoinFlip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinFlip', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByCoinFlipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinFlip', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByMyDeckId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myDeckId', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByMyDeckIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myDeckId', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByOpponentDeckName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentDeckName', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByOpponentDeckNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentDeckName', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByOpponentLeader() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentLeader', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByOpponentLeaderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentLeader', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByOutcomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'score', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'score', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> sortByStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.desc);
    });
  }
}

extension MatchLogQuerySortThenBy
    on QueryBuilder<MatchLog, MatchLog, QSortThenBy> {
  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByCoinFlip() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinFlip', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByCoinFlipDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'coinFlip', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByDateDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'date', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByMyDeckId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myDeckId', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByMyDeckIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'myDeckId', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByNotes() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByNotesDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'notes', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByOpponentDeckName() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentDeckName', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByOpponentDeckNameDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentDeckName', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByOpponentLeader() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentLeader', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByOpponentLeaderDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'opponentLeader', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByOutcomeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'outcome', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'score', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'score', Sort.desc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.asc);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QAfterSortBy> thenByStartDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'start', Sort.desc);
    });
  }
}

extension MatchLogQueryWhereDistinct
    on QueryBuilder<MatchLog, MatchLog, QDistinct> {
  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByCoinFlip() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'coinFlip');
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByDate() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'date');
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByMyDeckId() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'myDeckId');
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByNotes(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'notes', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByOpponentDeckName(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'opponentDeckName',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByOpponentLeader(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'opponentLeader',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByOutcome() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'outcome');
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByScore(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'score', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<MatchLog, MatchLog, QDistinct> distinctByStart() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'start');
    });
  }
}

extension MatchLogQueryProperty
    on QueryBuilder<MatchLog, MatchLog, QQueryProperty> {
  QueryBuilder<MatchLog, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<MatchLog, int, QQueryOperations> coinFlipProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'coinFlip');
    });
  }

  QueryBuilder<MatchLog, DateTime, QQueryOperations> dateProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'date');
    });
  }

  QueryBuilder<MatchLog, int, QQueryOperations> myDeckIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'myDeckId');
    });
  }

  QueryBuilder<MatchLog, String?, QQueryOperations> notesProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'notes');
    });
  }

  QueryBuilder<MatchLog, String?, QQueryOperations> opponentDeckNameProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'opponentDeckName');
    });
  }

  QueryBuilder<MatchLog, String?, QQueryOperations> opponentLeaderProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'opponentLeader');
    });
  }

  QueryBuilder<MatchLog, int, QQueryOperations> outcomeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'outcome');
    });
  }

  QueryBuilder<MatchLog, String?, QQueryOperations> scoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'score');
    });
  }

  QueryBuilder<MatchLog, int, QQueryOperations> startProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'start');
    });
  }
}
