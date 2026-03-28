// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_genkit_app.dart';

// **************************************************************************
// SchemaGenerator
// **************************************************************************

base class MenuSuggestionInput {
  factory MenuSuggestionInput.fromJson(Map<String, dynamic> json) =>
      $schema.parse(json);

  MenuSuggestionInput._(this._json);

  MenuSuggestionInput({required String theme}) {
    _json = {'theme': theme};
  }

  late final Map<String, dynamic> _json;

  static const SchemanticType<MenuSuggestionInput> $schema =
      _MenuSuggestionInputTypeFactory();

  String get theme {
    return _json['theme'] as String;
  }

  set theme(String value) {
    _json['theme'] = value;
  }

  @override
  String toString() {
    return _json.toString();
  }

  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _MenuSuggestionInputTypeFactory
    extends SchemanticType<MenuSuggestionInput> {
  const _MenuSuggestionInputTypeFactory();

  @override
  MenuSuggestionInput parse(Object? json) {
    return MenuSuggestionInput._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'MenuSuggestionInput',
    definition: $Schema
        .object(properties: {'theme': $Schema.string()}, required: ['theme'])
        .value,
    dependencies: [],
  );
}

base class MenuOutput {
  factory MenuOutput.fromJson(Map<String, dynamic> json) => $schema.parse(json);

  MenuOutput._(this._json);

  MenuOutput({required String theme, required String menuItem}) {
    _json = {'theme': theme, 'menuItem': menuItem};
  }

  late final Map<String, dynamic> _json;

  static const SchemanticType<MenuOutput> $schema = _MenuOutputTypeFactory();

  String get theme {
    return _json['theme'] as String;
  }

  set theme(String value) {
    _json['theme'] = value;
  }

  String get menuItem {
    return _json['menuItem'] as String;
  }

  set menuItem(String value) {
    _json['menuItem'] = value;
  }

  @override
  String toString() {
    return _json.toString();
  }

  Map<String, dynamic> toJson() {
    return _json;
  }
}

base class _MenuOutputTypeFactory extends SchemanticType<MenuOutput> {
  const _MenuOutputTypeFactory();

  @override
  MenuOutput parse(Object? json) {
    return MenuOutput._(json as Map<String, dynamic>);
  }

  @override
  JsonSchemaMetadata get schemaMetadata => JsonSchemaMetadata(
    name: 'MenuOutput',
    definition: $Schema
        .object(
          properties: {'theme': $Schema.string(), 'menuItem': $Schema.string()},
          required: ['theme', 'menuItem'],
        )
        .value,
    dependencies: [],
  );
}
