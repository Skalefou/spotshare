// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_comment_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Envoi d'un commentaire sur le spot [spotId].

@ProviderFor(AddCommentController)
final addCommentControllerProvider = AddCommentControllerFamily._();

/// Envoi d'un commentaire sur le spot [spotId].
final class AddCommentControllerProvider
    extends $AsyncNotifierProvider<AddCommentController, void> {
  /// Envoi d'un commentaire sur le spot [spotId].
  AddCommentControllerProvider._({
    required AddCommentControllerFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'addCommentControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$addCommentControllerHash();

  @override
  String toString() {
    return r'addCommentControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  AddCommentController create() => AddCommentController();

  @override
  bool operator ==(Object other) {
    return other is AddCommentControllerProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$addCommentControllerHash() =>
    r'07ef1cd58a725736da59319c26c157c077e5e498';

/// Envoi d'un commentaire sur le spot [spotId].

final class AddCommentControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          AddCommentController,
          AsyncValue<void>,
          void,
          FutureOr<void>,
          String
        > {
  AddCommentControllerFamily._()
    : super(
        retry: null,
        name: r'addCommentControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  /// Envoi d'un commentaire sur le spot [spotId].

  AddCommentControllerProvider call(String spotId) =>
      AddCommentControllerProvider._(argument: spotId, from: this);

  @override
  String toString() => r'addCommentControllerProvider';
}

/// Envoi d'un commentaire sur le spot [spotId].

abstract class _$AddCommentController extends $AsyncNotifier<void> {
  late final _$args = ref.$arg as String;
  String get spotId => _$args;

  FutureOr<void> build(String spotId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
