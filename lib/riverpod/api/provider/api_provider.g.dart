// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

@ProviderFor(ApiProvider)
const apiProviderProvider = ApiProviderProvider._();

final class ApiProviderProvider
    extends $AsyncNotifierProvider<ApiProvider, List<Apimodel>> {
  const ApiProviderProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiProviderProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiProviderHash();

  @$internal
  @override
  ApiProvider create() => ApiProvider();
}

String _$apiProviderHash() => r'8962ee85a95b4b288343380ffc318054065c14a3';

abstract class _$ApiProvider extends $AsyncNotifier<List<Apimodel>> {
  FutureOr<List<Apimodel>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Apimodel>>, List<Apimodel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Apimodel>>, List<Apimodel>>,
              AsyncValue<List<Apimodel>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
