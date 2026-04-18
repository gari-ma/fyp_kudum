// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getChatThreadHash() => r'0818d2be067be37345cef4a5e3679226c1d61d3e';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [getChatThread].
@ProviderFor(getChatThread)
const getChatThreadProvider = GetChatThreadFamily();

/// See also [getChatThread].
class GetChatThreadFamily extends Family<AsyncValue<ChatThread>> {
  /// See also [getChatThread].
  const GetChatThreadFamily();

  /// See also [getChatThread].
  GetChatThreadProvider call(
    int rideId,
  ) {
    return GetChatThreadProvider(
      rideId,
    );
  }

  @override
  GetChatThreadProvider getProviderOverride(
    covariant GetChatThreadProvider provider,
  ) {
    return call(
      provider.rideId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'getChatThreadProvider';
}

/// See also [getChatThread].
class GetChatThreadProvider extends AutoDisposeFutureProvider<ChatThread> {
  /// See also [getChatThread].
  GetChatThreadProvider(
    int rideId,
  ) : this._internal(
          (ref) => getChatThread(
            ref as GetChatThreadRef,
            rideId,
          ),
          from: getChatThreadProvider,
          name: r'getChatThreadProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getChatThreadHash,
          dependencies: GetChatThreadFamily._dependencies,
          allTransitiveDependencies:
              GetChatThreadFamily._allTransitiveDependencies,
          rideId: rideId,
        );

  GetChatThreadProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.rideId,
  }) : super.internal();

  final int rideId;

  @override
  Override overrideWith(
    FutureOr<ChatThread> Function(GetChatThreadRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetChatThreadProvider._internal(
        (ref) => create(ref as GetChatThreadRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        rideId: rideId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<ChatThread> createElement() {
    return _GetChatThreadProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetChatThreadProvider && other.rideId == rideId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, rideId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetChatThreadRef on AutoDisposeFutureProviderRef<ChatThread> {
  /// The parameter `rideId` of this provider.
  int get rideId;
}

class _GetChatThreadProviderElement
    extends AutoDisposeFutureProviderElement<ChatThread> with GetChatThreadRef {
  _GetChatThreadProviderElement(super.provider);

  @override
  int get rideId => (origin as GetChatThreadProvider).rideId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
