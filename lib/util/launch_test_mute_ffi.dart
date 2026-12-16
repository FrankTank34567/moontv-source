// See launch_test_mute.dart: libc's getenv and Darwin's _NSGetArgv through
// dart:ffi, because Dart's Platform.environment is empty on iOS and tvOS.
// Every failure (a symbol this platform does not have) answers "nothing".
import 'dart:convert';
import 'dart:ffi';
import 'dart:io' show Platform;

typedef _GetenvNative = Pointer<Uint8> Function(Pointer<Uint8>);
typedef _MallocNative = Pointer<Uint8> Function(IntPtr);
typedef _MallocDart = Pointer<Uint8> Function(int);
typedef _FreeNative = Void Function(Pointer<Uint8>);
typedef _FreeDart = void Function(Pointer<Uint8>);
typedef _ArgcNative = Pointer<Int32> Function();
typedef _ArgvNative = Pointer<Pointer<Pointer<Uint8>>> Function();

String _cString(Pointer<Uint8> p) {
  var n = 0;
  while (n < 4096 && p[n] != 0) {
    n++;
  }
  return utf8.decode(p.asTypedList(n), allowMalformed: true);
}

String? launchEnvironmentValue(String name) {
  try {
    final process = DynamicLibrary.process();
    final getenv = process.lookupFunction<_GetenvNative, _GetenvNative>(
      'getenv',
    );
    final malloc = process.lookupFunction<_MallocNative, _MallocDart>('malloc');
    final free = process.lookupFunction<_FreeNative, _FreeDart>('free');
    final bytes = utf8.encode(name);
    final key = malloc(bytes.length + 1);
    if (key == nullptr) return null;
    try {
      key.asTypedList(bytes.length + 1)
        ..setAll(0, bytes)
        ..[bytes.length] = 0;
      final value = getenv(key);
      return value == nullptr ? null : _cString(value);
    } finally {
      free(key);
    }
  } catch (_) {
    try {
      return Platform.environment[name];
    } catch (_) {
      return null;
    }
  }
}

List<String> launchArguments() {
  try {
    final process = DynamicLibrary.process();
    final argc = process.lookupFunction<_ArgcNative, _ArgcNative>(
      '_NSGetArgc',
    )();
    final argv = process.lookupFunction<_ArgvNative, _ArgvNative>(
      '_NSGetArgv',
    )();
    if (argc == nullptr || argv == nullptr) return const <String>[];
    final count = argc.value.clamp(0, 64);
    final list = argv.value;
    return <String>[
      for (var i = 0; i < count; i++)
        if (list[i] != nullptr) _cString(list[i]),
    ];
  } catch (_) {
    return const <String>[];
  }
}
