import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../domain/models/character.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../widgets/auth_page_header.dart';
import '../widgets/character_selector.dart';

// ─── Page 4 Header ─────────────────────────────────────────────────────────

/// Header for the profile setup page.
class AuthProfileHeader extends StatelessWidget {
  const AuthProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const AuthPageHeader(
      icon: Icons.person_rounded,
      title: AppStrings.yourProfile,
      subtitle: AppStrings.profileSubtitle,
    );
  }
}

// ─── Page 4 Body ───────────────────────────────────────────────────────────

/// Body for the profile setup page — photo picker + display name + CTA.
class AuthProfileBody extends StatefulWidget {
  const AuthProfileBody({
    super.key,
    required this.uid,
    required this.phoneNumber,
    required this.dialCode,
  });

  final String uid;
  final String phoneNumber;
  final String dialCode;

  @override
  State<AuthProfileBody> createState() => _AuthProfileBodyState();
}

class _AuthProfileBodyState extends State<AuthProfileBody> {
  final _nameController = TextEditingController();
  String? _imagePath;
  bool _isLoading = false;
  CharacterModel? _selectedCharacter;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: AppConstants.profileImageMaxDimension.toDouble(),
      maxHeight: AppConstants.profileImageMaxDimension.toDouble(),
      imageQuality: AppConstants.profileImageQuality,
    );
    if (picked != null) {
      setState(() {
        _imagePath = picked.path;
        _selectedCharacter = null; // Clear character selection when custom image is picked
      });
    }
  }

  Future<void> _submit() async {
    final photoPath = _imagePath ?? _selectedCharacter?.assetPath ?? '';
    await context.read<AuthCubit>().submitProfile(
          uid: widget.uid,
          displayName: _nameController.text,
          photoPath: photoPath,
          phoneNumber: widget.phoneNumber,
          dialCode: widget.dialCode,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        state.when(
          initial: () => setState(() => _isLoading = false),
          loading: () => setState(() => _isLoading = true),
          otpSent: (_, __) => setState(() => _isLoading = false),
          profileSetup: (_, __, ___) => setState(() => _isLoading = false),
          authenticated: (_) => setState(() => _isLoading = false),
          error: (_, __) => setState(() => _isLoading = false),
        );
      },
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          AppSizes.authBodyPaddingH,
          AppSizes.authBodyPaddingH,
          AppSizes.authBodyPaddingH,
          AppSizes.xl2,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                // Photo picker
                GestureDetector(
                  onTap: _pickImage,
                  child: Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      Container(
                        width: AppSizes.authAvatarSize,
                        height: AppSizes.authAvatarSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _imagePath != null
                              ? Colors.white.withValues(alpha: 0.2)
                              : (_selectedCharacter != null
                                  ? _selectedCharacter!.color
                                  : Colors.white.withValues(alpha: 0.2)),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.5),
                            width: AppSizes.authAvatarBorderWidth,
                          ),
                          image: _imagePath != null
                              ? DecorationImage(
                                  image: FileImage(File(_imagePath!)),
                                  fit: BoxFit.cover,
                                )
                              : (_selectedCharacter != null
                                  ? DecorationImage(
                                      image: AssetImage(_selectedCharacter!.assetPath),
                                      fit: BoxFit.contain,
                                    )
                                  : null),
                        ),
                        child: (_imagePath == null && _selectedCharacter == null)
                            ? Icon(
                                Icons.person_rounded,
                                size: AppSizes.authAvatarIconSize,
                                color: Colors.white.withValues(alpha: 0.8),
                              )
                            : null,
                      ),
                      Container(
                        width: AppSizes.authAvatarBadgeSize,
                        height: AppSizes.authAvatarBadgeSize,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                        ),
                        child: Icon(
                          Icons.add_a_photo_rounded,
                          size: AppSizes.authAvatarBadgeIconSize,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),

                // Reusable Character Selector (handles its own loading and display)
                Expanded(
                  child: CharacterSelector(
                    selectedCharacter: _selectedCharacter,
                    onLoaded: (list) {
                      if (_selectedCharacter == null && _imagePath == null && list.isNotEmpty) {
                        setState(() {
                          _selectedCharacter = list.first;
                        });
                      }
                    },
                    onSelect: (character) {
                      setState(() {
                        _selectedCharacter = character;
                        if (character != null) {
                          _imagePath = null; // Clear custom image when character is selected
                        }
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSizes.xl),

            // Name field
            TextField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              style: context.textStyles.bodyLarge?.copyWith(
                color: Colors.white,
                fontSize: AppTypography.buttonLabel,
                fontWeight: AppTypography.medium,
              ),
              cursorColor: Colors.white,
              decoration: InputDecoration(
                hintText: AppStrings.displayNameHint,
                hintStyle: context.textStyles.bodyLarge?.copyWith(
                  color: Colors.white.withValues(alpha: 0.55),
                  fontSize: AppTypography.buttonLabel,
                ),
                filled: true,
                fillColor: Colors.white.withValues(alpha: 0.15),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.lg,
                  vertical: AppSizes.internalPaddingLg,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
                  borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: 0.35),
                    width: AppSizes.authInputBorderWidth,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
                  borderSide: BorderSide(
                    color: Colors.white,
                    width: AppSizes.authInputFocusedBorderWidth,
                  ),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppSizes.authInputRadius),
                ),
                prefixIcon: Icon(
                  Icons.badge_rounded,
                  color: Colors.white.withValues(alpha: 0.7),
                ),
              ),
            ),
            const SizedBox(height: AppSizes.xl),
            AppButton(
              text: AppStrings.createAccount,
              isLoading: _isLoading,
              variant: AppButtonVariant.white,
              onPressed: _submit,
            ),
          ],
        ),
      ),
    );
  }
}
