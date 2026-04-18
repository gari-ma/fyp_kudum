// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_ride_req_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getCurrentRideHash() => r'06a0c618db06094d694a34c021be679da3b45565';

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

/// See also [getCurrentRide].
@ProviderFor(getCurrentRide)
const getCurrentRideProvider = GetCurrentRideFamily();

/// See also [getCurrentRide].
class GetCurrentRideFamily extends Family<AsyncValue<DataFromCurrentRide>> {
  /// See also [getCurrentRide].
  const GetCurrentRideFamily();

  /// See also [getCurrentRide].
  GetCurrentRideProvider call(
    int rideId,
  ) {
    return GetCurrentRideProvider(
      rideId,
    );
  }

  @override
  GetCurrentRideProvider getProviderOverride(
    covariant GetCurrentRideProvider provider,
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
  String? get name => r'getCurrentRideProvider';
}

/// See also [getCurrentRide].
class GetCurrentRideProvider
    extends AutoDisposeFutureProvider<DataFromCurrentRide> {
  /// See also [getCurrentRide].
  GetCurrentRideProvider(
    int rideId,
  ) : this._internal(
          (ref) => getCurrentRide(
            ref as GetCurrentRideRef,
            rideId,
          ),
          from: getCurrentRideProvider,
          name: r'getCurrentRideProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getCurrentRideHash,
          dependencies: GetCurrentRideFamily._dependencies,
          allTransitiveDependencies:
              GetCurrentRideFamily._allTransitiveDependencies,
          rideId: rideId,
        );

  GetCurrentRideProvider._internal(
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
    FutureOr<DataFromCurrentRide> Function(GetCurrentRideRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetCurrentRideProvider._internal(
        (ref) => create(ref as GetCurrentRideRef),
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
  AutoDisposeFutureProviderElement<DataFromCurrentRide> createElement() {
    return _GetCurrentRideProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetCurrentRideProvider && other.rideId == rideId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, rideId.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetCurrentRideRef on AutoDisposeFutureProviderRef<DataFromCurrentRide> {
  /// The parameter `rideId` of this provider.
  int get rideId;
}

class _GetCurrentRideProviderElement
    extends AutoDisposeFutureProviderElement<DataFromCurrentRide>
    with GetCurrentRideRef {
  _GetCurrentRideProviderElement(super.provider);

  @override
  int get rideId => (origin as GetCurrentRideProvider).rideId;
}

String _$getUserCurrentRideInfoHash() =>
    r'725587a973c0f41417d6825fe0dc4981b8a61093';

/// See also [getUserCurrentRideInfo].
@ProviderFor(getUserCurrentRideInfo)
final getUserCurrentRideInfoProvider =
    AutoDisposeFutureProvider<DataFromCurrentRide>.internal(
  getUserCurrentRideInfo,
  name: r'getUserCurrentRideInfoProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getUserCurrentRideInfoHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GetUserCurrentRideInfoRef
    = AutoDisposeFutureProviderRef<DataFromCurrentRide>;
String _$getPaymentRemainingRideHash() =>
    r'ed14b56e9226d993f3b2dcc1d9a3f7a36bc7dbb9';

/// See also [getPaymentRemainingRide].
@ProviderFor(getPaymentRemainingRide)
final getPaymentRemainingRideProvider =
    AutoDisposeFutureProvider<List<DataFromCurrentRide>>.internal(
  getPaymentRemainingRide,
  name: r'getPaymentRemainingRideProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getPaymentRemainingRideHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GetPaymentRemainingRideRef
    = AutoDisposeFutureProviderRef<List<DataFromCurrentRide>>;
String _$getDriverRidesHash() => r'89457255649a44968cff9ca6893c4066a093046b';

/// See also [getDriverRides].
@ProviderFor(getDriverRides)
const getDriverRidesProvider = GetDriverRidesFamily();

/// See also [getDriverRides].
class GetDriverRidesFamily
    extends Family<AsyncValue<List<DataFromCurrentRide>>> {
  /// See also [getDriverRides].
  const GetDriverRidesFamily();

  /// See also [getDriverRides].
  GetDriverRidesProvider call({
    String? paymentStatus,
  }) {
    return GetDriverRidesProvider(
      paymentStatus: paymentStatus,
    );
  }

  @override
  GetDriverRidesProvider getProviderOverride(
    covariant GetDriverRidesProvider provider,
  ) {
    return call(
      paymentStatus: provider.paymentStatus,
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
  String? get name => r'getDriverRidesProvider';
}

/// See also [getDriverRides].
class GetDriverRidesProvider
    extends AutoDisposeFutureProvider<List<DataFromCurrentRide>> {
  /// See also [getDriverRides].
  GetDriverRidesProvider({
    String? paymentStatus,
  }) : this._internal(
          (ref) => getDriverRides(
            ref as GetDriverRidesRef,
            paymentStatus: paymentStatus,
          ),
          from: getDriverRidesProvider,
          name: r'getDriverRidesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getDriverRidesHash,
          dependencies: GetDriverRidesFamily._dependencies,
          allTransitiveDependencies:
              GetDriverRidesFamily._allTransitiveDependencies,
          paymentStatus: paymentStatus,
        );

  GetDriverRidesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.paymentStatus,
  }) : super.internal();

  final String? paymentStatus;

  @override
  Override overrideWith(
    FutureOr<List<DataFromCurrentRide>> Function(GetDriverRidesRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetDriverRidesProvider._internal(
        (ref) => create(ref as GetDriverRidesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        paymentStatus: paymentStatus,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<DataFromCurrentRide>> createElement() {
    return _GetDriverRidesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetDriverRidesProvider &&
        other.paymentStatus == paymentStatus;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, paymentStatus.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin GetDriverRidesRef
    on AutoDisposeFutureProviderRef<List<DataFromCurrentRide>> {
  /// The parameter `paymentStatus` of this provider.
  String? get paymentStatus;
}

class _GetDriverRidesProviderElement
    extends AutoDisposeFutureProviderElement<List<DataFromCurrentRide>>
    with GetDriverRidesRef {
  _GetDriverRidesProviderElement(super.provider);

  @override
  String? get paymentStatus => (origin as GetDriverRidesProvider).paymentStatus;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
