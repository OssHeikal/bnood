import 'package:bnood/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/network/api/auth_api_exception.dart';
import '../../../../core/utils/extensions/bidi_isolate.dart';
import '../../../../core/services/config/extensions/num_extensions.dart';
import '../../../../core/services/config/theme/app_colors.dart';
import '../../../../core/services/config/theme/app_size.dart';
import '../../../../core/ui/widgets/app_chevron.dart';
import '../../../../core/ui/widgets/app_pressable.dart';
import '../../../../core/ui/widgets/grouped_list_divider.dart';
import '../../../../core/ui/layout/app_form_route_canvas.dart';
import '../../../../core/ui/layout/bnood_list_canvas.dart';
import '../../../../core/ui/widgets/app_toaster.dart';
import '../../../../core/ui/widgets/buttons/app_button.dart';
import '../../../../core/ui/widgets/custom_app_bar.dart';
import '../../../../core/ui/widgets/custom_text_field.dart';
import '../../../../core/utils/safe_external_url.dart';
import 'package:bnood/features/auth/auth_controller.dart';
import 'package:bnood/features/auth/auth_form_utils.dart';
import 'package:bnood/features/auth/auth_messages.dart';
import 'package:bnood/features/contact/contact_paths.dart';
import 'package:bnood/features/contact/data/contact_info.dart';
import 'package:bnood/features/contact/data/contact_providers.dart';
import 'package:bnood/features/contact/presentation/widgets/contact_brand_icon.dart';
import 'package:bnood/features/home/presentation/widgets/home_foundation_scope.dart';
import 'package:bnood/features/settings/presentation/widgets/settings_list_widgets.dart';

class ContactUsScreen extends ConsumerStatefulWidget {
  const ContactUsScreen({super.key});

  static const path = ContactPaths.contact;

  @override
  ConsumerState<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends ConsumerState<ContactUsScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _message;
  var _loading = false;
  var _prefilled = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController();
    _phone = TextEditingController();
    _message = TextEditingController();
  }

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _message.dispose();
    super.dispose();
  }

  void _maybePrefillFromProfile() {
    if (_prefilled) return;
    final user = ref.read(authControllerProvider).user;
    if (user == null) return;
    _prefilled = true;
    final name = user.name?.trim();
    if (name != null && name.isNotEmpty && _name.text.trim().isEmpty) {
      _name.text = name;
    }
    final phone = user.contactPhone?.trim().isNotEmpty == true
        ? user.contactPhone!.trim()
        : user.phone.trim();
    if (phone.isNotEmpty && _phone.text.trim().isEmpty) {
      _phone.text = phone;
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (_formKey.currentState?.validate() != true) return;
    if (_loading) return;
    setState(() => _loading = true);
    try {
      await ref.read(contactApiProvider).submitContact(
            name: _name.text.trim(),
            mobile: _phone.text.trim(),
            message: _message.text.trim(),
          );
      if (!mounted) return;
      _message.clear();
      AppToaster.show(l10n.contactSubmitSuccess, kind: ToastKind.success);
    } on AuthApiException catch (e) {
      if (!mounted) return;
      AppToaster.show(authApiMessage(l10n, e), kind: ToastKind.failure);
    } catch (_) {
      if (!mounted) return;
      AppToaster.show(l10n.contactSubmitError, kind: ToastKind.failure);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    _maybePrefillFromProfile();
    final l10n = AppLocalizations.of(context);
    final infoAsync = ref.watch(contactInfoProvider);
    final info = infoAsync.maybeWhen(
      data: (value) => value,
      orElse: () => ContactInfo.defaults,
    );

    return AppFormRouteCanvas(
      child: HomeFoundationScope(
        child: Scaffold(
          appBar: CustomAppBar(title: l10n.contactUsTitle),
          body: BnoodListCanvas(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: AppSize.spaceMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      AppSize.spaceLG,
                      0,
                      AppSize.spaceLG,
                      AppSize.spaceSM,
                    ),
                    child: Text(
                      l10n.contactFormSectionTitle,
                      style: Theme.of(context).textTheme.titleSmall,
                      textAlign: TextAlign.start,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSize.spaceLG,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          CustomTextField(
                            controller: _name,
                            label: l10n.contactNameLabel,
                            placeholder: l10n.contactNamePlaceholder,
                            fieldHeight: AppSize.fieldHeightComfortable,
                            textInputAction: TextInputAction.next,
                            validator: (v) => validateRequired(l10n, v),
                          ),
                          AppSize.spaceMD.gap,
                          CustomTextField(
                            controller: _phone,
                            label: l10n.contactPhoneLabel,
                            placeholder: l10n.clientPhoneHint,
                            type: AppInputType.phone,
                            ltrValue: true,
                            fieldHeight: AppSize.fieldHeightComfortable,
                            textInputAction: TextInputAction.next,
                            validator: (v) => validateEgyptPhone(l10n, v),
                          ),
                          AppSize.spaceMD.gap,
                          CustomTextField(
                            controller: _message,
                            label: l10n.contactMessageLabel,
                            placeholder: l10n.contactMessagePlaceholder,
                            type: AppInputType.multiline,
                            multilineHeight: 120,
                            textInputAction: TextInputAction.done,
                            validator: (v) => validateRequired(l10n, v),
                          ),
                          AppSize.spaceLG.gap,
                          AppButton.primary(
                            text: l10n.contactSubmitAction,
                            isLoading: _loading,
                            onPressed: _loading ? null : _submit,
                          ),
                        ],
                      ),
                    ),
                  ),
                  AppSize.spaceXL.gap,
                  SettingsListSection(
                    title: l10n.contactChannelsSectionTitle,
                    dividerKind: GroupedListDividerKind.insetStart,
                    children: [
                      _ContactChannelRow(
                        label: l10n.contactChannelEmail,
                        subtitle: info.email,
                        brand: ContactBrand.email,
                        onTap: () => launchAllowedUrl('mailto:${info.email}'),
                      ),
                      if (info.whatsappUrl != null)
                        _ContactChannelRow(
                          label: l10n.contactChannelWhatsapp,
                          subtitle: info.whatsappPhone,
                          brand: ContactBrand.whatsapp,
                          onTap: () => launchAllowedUrl(info.whatsappUrl!),
                        ),
                      if (info.socialUrl('facebook') != null)
                        _ContactChannelRow(
                          label: l10n.contactChannelFacebook,
                          brand: ContactBrand.facebook,
                          onTap: () =>
                              launchAllowedUrl(info.socialUrl('facebook')!),
                        ),
                      if (info.socialUrl('instagram') != null)
                        _ContactChannelRow(
                          label: l10n.contactChannelInstagram,
                          brand: ContactBrand.instagram,
                          onTap: () =>
                              launchAllowedUrl(info.socialUrl('instagram')!),
                        ),
                      if (info.socialUrl('linkedin') != null)
                        _ContactChannelRow(
                          label: l10n.contactChannelLinkedin,
                          brand: ContactBrand.linkedin,
                          onTap: () =>
                              launchAllowedUrl(info.socialUrl('linkedin')!),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactChannelRow extends StatelessWidget {
  const _ContactChannelRow({
    required this.label,
    required this.brand,
    required this.onTap,
    this.subtitle,
  });

  final String label;
  final String? subtitle;
  final ContactBrand brand;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final text = context.text;
    final subtitleText = subtitle?.trim();

    return Semantics(
      button: true,
      label: label,
      child: AppPressable(
        onPressed: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: AppSize.hitMin),
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              AppSize.spaceMD,
              AppSize.spaceSM + 2,
              AppSize.spaceSM,
              AppSize.spaceSM + 2,
            ),
            child: Row(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: colors.surface,
                    borderRadius: BorderRadius.circular(AppSize.radiusSM),
                  ),
                  child: SizedBox(
                    width: 40,
                    height: 40,
                    child: Center(child: ContactBrandIcon(brand: brand)),
                  ),
                ),
                const SizedBox(width: AppSize.spaceMD),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: text.body,
                        textAlign: TextAlign.start,
                      ),
                      if (subtitleText != null && subtitleText.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          LtrIsolate.isolate(subtitleText),
                          style: text.caption.copyWith(
                            color: colors.onSurfaceMuted,
                          ),
                          textAlign: TextAlign.start,
                        ),
                      ],
                    ],
                  ),
                ),
                const AppChevron.forward(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}