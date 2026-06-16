import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_sizes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/password_generator.dart';
import '../../domain/models/chats.dart';
import '../cubit/home_cubit.dart';
import 'create_room_form.dart';
import 'room_ready_panel.dart';

/// The full "Create Chat Room" bottom sheet experience.
///
/// Manages two pages via a [PageController]:
///   - Page 0: [CreateRoomForm] — title, access type, password options
///   - Page 1: [RoomReadyPanel] — invite link, status, start chat
///
/// This widget is the parent container and is responsible for all state
/// management and system API calls (clipboard, navigation). Child widgets
/// receive data and propagate actions via callbacks only.
class CreateRoomBottomSheet extends StatefulWidget {
  const CreateRoomBottomSheet({super.key});

  @override
  State<CreateRoomBottomSheet> createState() => _CreateRoomBottomSheetState();
}

class _CreateRoomBottomSheetState extends State<CreateRoomBottomSheet> {
  // ── Controllers ─────────────────────────────────────────────────────────────────────────────
  final _formKey = GlobalKey<FormState>();
  final _pageController = PageController();
  final _titleController = TextEditingController();
  final _customPasswordController = TextEditingController();

  // ── Form state ─────────────────────────────────────────────────────────────────────────────
  ChatAccessType _accessType = ChatAccessType.public;
  bool _requirePassword = false;
  bool _showCustomPassword = false;
  bool _isCreating = false;

  // Phone number received from PhoneNumberField via callback
  String _phoneNumber = '';
  bool _isPhoneValid = false;

  // ── Generated values ──────────────────────────────────────────────────────
  late final String _generatedPassword;

  // ── Room ready state ──────────────────────────────────────────────────────
  String? _inviteLink;
  int _currentPage = 0;

  // ─────────────────────────────────────────────────────────────────────────

  @override
  void initState() {
    super.initState();
    _generatedPassword = PasswordGenerator.generate(
      length: AppConstants.chatPasswordLength,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    _titleController.dispose();
    _customPasswordController.dispose();
    super.dispose();
  }

  // ── Callbacks ─────────────────────────────────────────────────────────────

  void _onAccessTypeChanged(ChatAccessType type) {
    setState(() => _accessType = type);
  }

  void _onRequirePasswordChanged(bool value) {
    setState(() {
      _requirePassword = value;
      if (!value) _showCustomPassword = false;
    });
  }

  void _onToggleCustomPassword() {
    setState(() => _showCustomPassword = !_showCustomPassword);
  }

  void _onPhoneChanged(String fullNumber) {
    _phoneNumber = fullNumber;
  }

  void _onPhoneValidityChanged(bool isValid) {
    setState(() => _isPhoneValid = isValid);
  }

  void _onCopyPassword() {
    final password = _customPasswordController.text.trim().isNotEmpty
        ? _customPasswordController.text.trim()
        : _generatedPassword;
    Clipboard.setData(ClipboardData(text: password));
    _showSnackBar(AppStrings.homePasswordCopied);
  }

  void _onCopyLink() {
    if (_inviteLink == null) return;
    Clipboard.setData(ClipboardData(text: _inviteLink!));
    _showSnackBar(AppStrings.chatLinkCopied);
  }

  void _onCreatePressed() {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;
    // Extra guard: if phone access is selected but phone isn't valid, stop here.
    // (PhoneNumberField's own FormField validator will show the error message.)
    if (_accessType == ChatAccessType.phone && !_isPhoneValid) return;

    setState(() => _isCreating = true);

    // Simulate async creation (replace with real Firestore call when ready)
    Future.delayed(const Duration(milliseconds: 350), () {
      if (!mounted) return;

      final roomId = PasswordGenerator.generate(
        length: AppConstants.chatRoomIdLength,
      );

      final password = _requirePassword
          ? (_customPasswordController.text.trim().isNotEmpty
              ? _customPasswordController.text.trim()
              : _generatedPassword)
          : null;

      context.read<HomeCubit>().createRoom(
            title: _titleController.text.trim(),
            allowedPhoneNumber:
                _accessType == ChatAccessType.phone ? _phoneNumber : null,
            requirePassword: _requirePassword,
            password: password,
            roomId: roomId,
          );

      setState(() {
        _isCreating = false;
        _currentPage = 1;
        _inviteLink = '${AppConstants.chatDeepLinkBase}$roomId';
      });

      _pageController.animateToPage(
        1,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _onStartChat() {
    Navigator.of(context).pop();
    // TODO: navigate to the actual chat room once the chat feature is wired up
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusIconContainer),
        ),
      ),
    );
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final viewInsets = MediaQuery.of(context).viewInsets;

    return Container(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * AppConstants.createRoomHeightFactor,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusBottomSheet),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: viewInsets.bottom),
        child: Column(
          children: [
            // ── Handle + step indicator ────────────────────────────────────
            _SheetHandle(),
            _SheetHeader(
              currentStep: _currentPage,
              title: _currentPage == 0
                  ? AppStrings.homeCreateRoomTitle
                  : AppStrings.homeRoomReadyTitle,
            ),

            // ── Pages ──────────────────────────────────────────────────────
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  // Page 0 — form
                  CreateRoomForm(
                    formKey: _formKey,
                    titleController: _titleController,
                    accessType: _accessType,
                    onAccessTypeChanged: _onAccessTypeChanged,
                    onPhoneChanged: _onPhoneChanged,
                    onPhoneValidityChanged: _onPhoneValidityChanged,
                    requirePassword: _requirePassword,
                    onRequirePasswordChanged: _onRequirePasswordChanged,
                    generatedPassword: _generatedPassword,
                    customPasswordController: _customPasswordController,
                    showCustomPassword: _showCustomPassword,
                    onCopyPassword: _onCopyPassword,
                    onToggleCustomPassword: _onToggleCustomPassword,
                    onCreatePressed: _onCreatePressed,
                    isCreating: _isCreating,
                  ),

                  // Page 1 — room ready
                  if (_inviteLink != null)
                    RoomReadyPanel(
                      roomTitle: _titleController.text.trim(),
                      inviteLink: _inviteLink!,
                      password: _requirePassword
                          ? (_customPasswordController.text.trim().isNotEmpty
                                ? _customPasswordController.text.trim()
                                : _generatedPassword)
                          : null,
                      allowedPhone: _accessType == ChatAccessType.phone
                          ? _phoneNumber
                          : null,
                      onCopyLink: _onCopyLink,
                      onStartChat: _onStartChat,
                    )
                  else
                    const SizedBox.shrink(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Private helpers ──────────────────────────────────────────────────────────

/// The drag handle at the top of the sheet.
class _SheetHandle extends StatelessWidget {
  const _SheetHandle();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.sm),
      child: Center(
        child: Container(
          width: AppSizes.createRoomHandleWidth,
          height: AppSizes.createRoomHandleHeight,
          decoration: BoxDecoration(
            color: colors.border,
            borderRadius: BorderRadius.circular(
              AppSizes.createRoomHandleRadius,
            ),
          ),
        ),
      ),
    );
  }
}

/// Header row: sheet title on the left, step indicator dots on the right.
class _SheetHeader extends StatelessWidget {
  const _SheetHeader({required this.currentStep, required this.title});

  final int currentStep;
  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.screenHorizontalPadding,
        AppSizes.xxs,
        AppSizes.screenHorizontalPadding,
        AppSizes.md,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: colors.textPrimary,
              fontWeight: AppTypography.bold,
            ),
          ),
          const Spacer(),
          // Step dots
          Row(
            children: List.generate(2, (index) {
              final isActive = index == currentStep;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                margin: const EdgeInsets.symmetric(horizontal: AppSizes.xxs),
                width: isActive
                    ? AppSizes.createRoomStepDotActiveWidth
                    : AppSizes.createRoomStepDotSize,
                height: AppSizes.createRoomStepDotSize,
                decoration: BoxDecoration(
                  color: isActive ? colors.primary : colors.border,
                  borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
