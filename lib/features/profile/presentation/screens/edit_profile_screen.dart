import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/l10n/l10n.dart';
import '../../../../core/widgets/async_value_widget.dart';
import '../../../../core/widgets/loading_button.dart';
import '../../../../core/widgets/snackbars.dart';
import '../../../auth/presentation/widgets/auth_fields.dart';
import '../../../spots/domain/spot_category.dart';
import '../../domain/avatar_change.dart';
import '../../domain/usecases/update_profile.dart';
import '../../domain/user_profile.dart';
import '../controllers/edit_profile_controller.dart';
import '../profile_providers.dart';
import '../widgets/avatar_form_field.dart';
import '../widgets/category_picker_field.dart';
import '../widgets/profile_header.dart';

class EditProfileScreen extends ConsumerWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.profileEdit)),
      body: SafeArea(
        child: AsyncValueWidget(
          value: ref.watch(currentProfileProvider),
          // `profile` ne peut être null ici que si le compte n'a pas de
          // profil : on n'affiche alors rien (cas géré sur l'écran Profil).
          data: (profile) => profile == null
              ? const SizedBox.shrink()
              : EditProfileForm(profile: profile),
        ),
      ),
    );
  }
}

class EditProfileForm extends ConsumerStatefulWidget {
  const EditProfileForm({required this.profile, super.key});

  /// Valeurs initiales du formulaire.
  final UserProfile profile;

  @override
  ConsumerState<EditProfileForm> createState() => _EditProfileFormState();
}

class _EditProfileFormState extends ConsumerState<EditProfileForm> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.profile.displayName);
  late final _bio = TextEditingController(text: widget.profile.bio);
  late Set<SpotCategory> _categories = widget.profile.favoriteCategories
      .toSet();
  AvatarChange _avatar = const KeepAvatar();

  @override
  void dispose() {
    _name.dispose();
    _bio.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) return;
    form.save(); // déclenche les onSaved (avatar, catégories)
    final saved = await ref.read(editProfileControllerProvider.notifier).save(
          widget.profile.copyWith(
            displayName: _name.text,
            bio: _bio.text,
            favoriteCategories: _categories.toList(),
          ),
          avatar: _avatar,
        );
    if (saved && mounted) {
      showInfoSnackBar(context, context.l10n.profileSaved);
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    ref.listen(editProfileControllerProvider, (_, state) {
      if (state case AsyncError(:final error)) {
        showErrorSnackBar(context, error);
      }
    });
    final isLoading = ref.watch(
      editProfileControllerProvider.select((state) => state.isLoading),
    );
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AvatarFormField(
                name: widget.profile.displayName,
                currentUrl: widget.profile.avatarUrl,
                heroTag: ProfileHeader.avatarHeroTag(widget.profile.uid),
                onSaved: (value) => _avatar = value ?? const KeepAvatar(),
              ),
              const SizedBox(height: 24),
              DisplayNameField(controller: _name),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bio,
                maxLength: UpdateProfile.maxBioLength,
                maxLines: 3,
                decoration: InputDecoration(labelText: l10n.bioLabel),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.favoriteCategoriesLabel,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              CategoryPickerField(
                initialValue: _categories,
                onSaved: (value) => _categories = value ?? const {},
              ),
              const SizedBox(height: 24),
              LoadingButton(
                label: l10n.save,
                isLoading: isLoading,
                onPressed: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
