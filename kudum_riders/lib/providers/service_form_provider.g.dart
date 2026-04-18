// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchFormServicesHash() => r'9da0d0e183304a61326ae3acfbd53a5dd2754e00';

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

/// See also [fetchFormServices].
@ProviderFor(fetchFormServices)
const fetchFormServicesProvider = FetchFormServicesFamily();

/// See also [fetchFormServices].
class FetchFormServicesFamily
    extends Family<AsyncValue<List<FormStructureModel>>> {
  /// See also [fetchFormServices].
  const FetchFormServicesFamily();

  /// See also [fetchFormServices].
  FetchFormServicesProvider call(
    int categoryId,
  ) {
    return FetchFormServicesProvider(
      categoryId,
    );
  }

  @override
  FetchFormServicesProvider getProviderOverride(
    covariant FetchFormServicesProvider provider,
  ) {
    return call(
      provider.categoryId,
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
  String? get name => r'fetchFormServicesProvider';
}

/// See also [fetchFormServices].
class FetchFormServicesProvider
    extends AutoDisposeFutureProvider<List<FormStructureModel>> {
  /// See also [fetchFormServices].
  FetchFormServicesProvider(
    int categoryId,
  ) : this._internal(
          (ref) => fetchFormServices(
            ref as FetchFormServicesRef,
            categoryId,
          ),
          from: fetchFormServicesProvider,
          name: r'fetchFormServicesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchFormServicesHash,
          dependencies: FetchFormServicesFamily._dependencies,
          allTransitiveDependencies:
              FetchFormServicesFamily._allTransitiveDependencies,
          categoryId: categoryId,
        );

  FetchFormServicesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
  }) : super.internal();

  final int categoryId;

  @override
  Override overrideWith(
    FutureOr<List<FormStructureModel>> Function(FetchFormServicesRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchFormServicesProvider._internal(
        (ref) => create(ref as FetchFormServicesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<FormStructureModel>> createElement() {
    return _FetchFormServicesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchFormServicesProvider && other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin FetchFormServicesRef
    on AutoDisposeFutureProviderRef<List<FormStructureModel>> {
  /// The parameter `categoryId` of this provider.
  int get categoryId;
}

class _FetchFormServicesProviderElement
    extends AutoDisposeFutureProviderElement<List<FormStructureModel>>
    with FetchFormServicesRef {
  _FetchFormServicesProviderElement(super.provider);

  @override
  int get categoryId => (origin as FetchFormServicesProvider).categoryId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
