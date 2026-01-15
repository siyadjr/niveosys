import 'package:flutter/material.dart';
import 'package:flutter_animator/flutter_animator.dart';
import 'package:flutter_animator/widgets/fading_entrances/fade_in_down.dart';

class CustomTextFormField extends StatelessWidget {
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final String? label;
  const CustomTextFormField({
    super.key,
    this.controller,
    this.label,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      preferences: AnimationPreferences(duration: Duration(milliseconds: 800)),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: TextFormField(
          validator: validator,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          controller: controller,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            label: Text(label ?? 'Item'),
          ),
        ),
      ),
    );
  }
}
