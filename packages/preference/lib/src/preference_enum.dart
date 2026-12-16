import 'preference_base.dart';

class EnumPreference<T extends Enum> extends Preference<T> {
  final List<T> values;

  /// Stored names that no longer name a value but still mean one: a value
  /// renamed, or a choice whose meaning moved to another value. Read by the
  /// store and by anything else that turns a stored or synced name back into
  /// a value, so an old name maps the same way wherever it comes from.
  final Map<String, T> legacyNames;

  const EnumPreference({
    required super.key,
    required super.defaultValue,
    required this.values,
    this.legacyNames = const {},
  });

  /// The value [stored] names: a current value's name, then a legacy name,
  /// or null for neither. [ignoreCase] for names from another client.
  T? valueForName(String stored, {bool ignoreCase = false}) {
    final wanted = ignoreCase ? stored.toLowerCase() : stored;
    for (final v in values) {
      final name = ignoreCase ? v.name.toLowerCase() : v.name;
      if (name == wanted) return v;
    }
    for (final entry in legacyNames.entries) {
      final name = ignoreCase ? entry.key.toLowerCase() : entry.key;
      if (name == wanted) return entry.value;
    }
    return null;
  }

  @override
  EnumPreference<T> withKey(String newKey) => EnumPreference<T>(
    key: newKey,
    defaultValue: defaultValue,
    values: values,
    legacyNames: legacyNames,
  );
}
