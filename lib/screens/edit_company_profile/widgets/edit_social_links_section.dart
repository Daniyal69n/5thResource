import 'package:flutter/material.dart';

import '../../registration/widgets/app_form_field.dart';
import '../data/edit_profile_data.dart';
import '../data/edit_profile_validators.dart';

/// Editable social link fields.
class EditSocialLinksSection extends StatelessWidget {
  const EditSocialLinksSection({
    super.key,
    required this.controllers,
  });

  final Map<String, TextEditingController> controllers;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: EditProfileData.socialFields.map((field) {
        final controller = controllers[field.label]!;
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: AppFormField(
            label: field.label,
            controller: controller,
            hint: field.hint,
            prefixIcon: field.icon,
            keyboardType: TextInputType.url,
            textInputAction: TextInputAction.next,
            validator: field.label == 'Website'
                ? EditProfileValidators.requiredWebsite
                : EditProfileValidators.website,
          ),
        );
      }).toList(),
    );
  }
}
