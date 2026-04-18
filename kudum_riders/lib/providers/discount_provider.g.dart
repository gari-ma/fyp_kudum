// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discount_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$fetchDiscountHash() => r'2acfd26b87c1a7b9caef440a0b846bd199bf9571';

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

/// See also [fetchDiscount].
@ProviderFor(fetchDiscount)
const fetchDiscountProvider = FetchDiscountFamily();

/// See also [fetchDiscount].
class FetchDiscountFamily extends Family<AsyncValue<DiscountModel>> {
  /// See also [fetchDiscount].
  const FetchDiscountFamily();

  /// See also [fetchDiscount].
  FetchDiscountProvider call(
    String couponCode,
  ) {
    return FetchDiscountProvider(
      couponCode,
    );
  }

  @override
  FetchDiscountProvider getProviderOverride(
    covariant FetchDiscountProvider provider,
  ) {
    return call(
      provider.couponCode,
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
  String? get name => r'fetchDiscountProvider';
}

/// See also [fetchDiscount].
class FetchDiscountProvider extends AutoDisposeFutureProvider<DiscountModel> {
  /// See also [fetchDiscount].
  FetchDiscountProvider(
    String couponCode,
  ) : this._internal(
          (ref) => fetchDiscount(
            ref as FetchDiscountRef,
            couponCode,
          ),
          from: fetchDiscountProvider,
          name: r'fetchDiscountProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$fetchDiscountHash,
          dependencies: FetchDiscountFamily._dependencies,
          allTransitiveDependencies:
              FetchDiscountFamily._allTransitiveDependencies,
          couponCode: couponCode,
        );

  FetchDiscountProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.couponCode,
  }) : super.internal();

  final String couponCode;

  @override
  Override overrideWith(
    FutureOr<DiscountModel> Function(FetchDiscountRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: FetchDiscountProvider._internal(
        (ref) => create(ref as FetchDiscountRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        couponCode: couponCode,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<DiscountModel> createElement() {
    return _FetchDiscountProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is FetchDiscountProvider && other.couponCode == couponCode;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, couponCode.hashCode);

    return _SystemHash.finish(hash);
  }
}

mixin FetchDiscountRef on AutoDisposeFutureProviderRef<DiscountModel> {
  /// The parameter `couponCode` of this provider.
  String get couponCode;
}

class _FetchDiscountProviderElement
    extends AutoDisposeFutureProviderElement<DiscountModel>
    with FetchDiscountRef {
  _FetchDiscountProviderElement(super.provider);

  @override
  String get couponCode => (origin as FetchDiscountProvider).couponCode;
}

String _$getAllPublicDiscountsHash() =>
    r'd84ed33cc67e2647a30e519f979a1fbfbd3ddff1';

/// See also [getAllPublicDiscounts].
@ProviderFor(getAllPublicDiscounts)
final getAllPublicDiscountsProvider =
    AutoDisposeFutureProvider<List<DiscountModel>>.internal(
  getAllPublicDiscounts,
  name: r'getAllPublicDiscountsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getAllPublicDiscountsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef GetAllPublicDiscountsRef
    = AutoDisposeFutureProviderRef<List<DiscountModel>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
