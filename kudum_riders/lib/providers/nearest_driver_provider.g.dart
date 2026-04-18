// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nearest_driver_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchNearestDriverHash() =>
    r'efe8af406e33b99de3379e267e2f909a666a8f11';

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

/// See also [fetchNearestDriver].
@ProviderFor(fetchNearestDriver)
const fetchNearestDriverProvider = FetchNearestDriverFamily();

/// See also [fetchNearestDriver].
class FetchNearestDriverFamily extends Family<AsyncValue<List<DriverModel>>> {
  /// See also [fetchNearestDriver].
  const FetchNearestDriverFamily();

  /// See also [fetchNearestDriver].
  FetchNearestDriverProvider call(
    LatLng location,
    VehicleType vehicleType,
  ) {
    return FetchNearestDriverProvider(
      location,
      vehicleType,
    );
  }

  @override
  FetchNearestDriverProvider getProviderOverride(
    covariant FetchNearestDriverProvider provider,
  ) {
    return call(
      provider.location,
      provider.vehicleType,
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
  String? get name => r'fetchNearestDriverProvider';
}

/// See also [fetchNearestDriver].
class FetchNearestDriverProvider
    extends AutoDisposeFutureProvider<List<DriverModel>> {
  /// See also [fetchNearestDriver].
  FetchNearestDriverProvider(
    LatLng location,
    VehicleType vehicleType,
  ) : this._internal(
          (ref) => fetchNearestDriver(
            ref as FetchNearestDriverRef,
            location,
            vehicleType,
          ),
          from: fetchNearestDriverProvider,
          name: r'fetchNearestDriverProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchNearestDriverHash,
          dependencies: FetchNearestDriverFamily._dependencies,
          allTransitiveDependencies:
              FetchNearestDriverFamily._allTransitiveDependencies,
          location: location,
          vehicleType: vehicleType,
        );

  FetchNearestDriverProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.location,
    required this.vehicleType,
  }) : super.internal();

  final LatLng location;
  final VehicleType vehicleType;

  @override
  Override overrideWith(
    FutureOr<List<DriverModel>> Function(FetchNearestDriverRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchNearestDriverProvider._internal(
        (ref) => create(ref as FetchNearestDriverRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        location: location,
        vehicleType: vehicleType,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<DriverModel>> createElement() {
    return _FetchNearestDriverProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchNearestDriverProvider &&
        other.location == location &&
        other.vehicleType == vehicleType;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, location.hashCode);
    hash = _SystemHash.combine(hash, vehicleType.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin FetchNearestDriverRef on AutoDisposeFutureProviderRef<List<DriverModel>> {
  /// The parameter `location` of this provider.
  LatLng get location;

  /// The parameter `vehicleType` of this provider.
  VehicleType get vehicleType;
}

class _FetchNearestDriverProviderElement
    extends AutoDisposeFutureProviderElement<List<DriverModel>>
    with FetchNearestDriverRef {
  _FetchNearestDriverProviderElement(super.provider);

  @override
  LatLng get location => (origin as FetchNearestDriverProvider).location;
  @override
  VehicleType get vehicleType =>
      (origin as FetchNearestDriverProvider).vehicleType;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
