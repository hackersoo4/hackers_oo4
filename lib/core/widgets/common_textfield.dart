import 'package:infodesk/core/extensions/size_extension.dart';
import 'package:infodesk/core/theme/colors/static_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CommonTextField extends StatefulWidget {
  const CommonTextField({
    super.key,
    this.hint,
    this.controller,
    this.obscureText = false,
    this.prefixIcon,
    this.errorText,
    this.onChanged,
    this.keyboardType,
    this.inputFormatter,
    this.enabled,
    this.suffix,
    this.mask,
    this.maxLength,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.background,
    this.hintColor,
    this.textColor,
    this.suffixPressed,
    this.moneyInput = false,
    this.upperCaseInput = false,
    this.autofocus = false,
    this.padding,
    this.initialValue,
    this.textInputAction,
    this.textInputFormatter,
    this.onTap,
    this.minLines,
    this.maxLines = 1,
    this.readOnly = false,
    this.focusNode,
    this.radius = 10,
    this.validator,
    this.scrollPadding, //
  });
  final FocusNode? focusNode;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffix;
  final TextEditingController? controller;
  final bool obscureText;
  final bool? enabled;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatter;
  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final Color? background;
  final Color? hintColor;
  final Color? textColor;
  final String? mask;
  final int? maxLength;
  final VoidCallback? suffixPressed;
  final bool moneyInput;
  final bool upperCaseInput;
  final bool autofocus;
  final bool readOnly;
  final EdgeInsets? padding;
  final EdgeInsets? scrollPadding;
  final String? initialValue;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? textInputFormatter;
  final GestureTapCallback? onTap;
  final int? maxLines;
  final int? minLines;
  final double radius;
  final String? Function(String?)? validator;

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  bool passwordVisible = true;
  late MaskTextInputFormatter maskFormatter;

  @override
  void initState() {
    passwordVisible = widget.obscureText;
    super.initState();
    maskFormatter = MaskTextInputFormatter(mask: widget.mask, filter: {"#": RegExp(r'\d')}, type: MaskAutoCompletionType.lazy);
  }

  @override
  void dispose() {
    // maskFormatter.clear();
    // widget.controller?.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isTablet = MediaQuery.sizeOf(context).width >= 700;
    final double inputTextSize = isTablet ? context.text18 : context.text16;
    final double hintTextSize = isTablet ? context.text16 : context.text14;
    final EdgeInsets resolvedPadding = widget.padding ?? EdgeInsets.symmetric(horizontal: isTablet ? context.text20 : context.text16, vertical: isTablet ? context.text16 : context.text12);

    return TextFormField(
      scrollPadding: widget.scrollPadding ?? EdgeInsets.all(context.size16),
      textCapitalization: TextCapitalization.sentences,
      validator: widget.validator,
      focusNode: widget.focusNode,
      readOnly: widget.readOnly,
      textAlignVertical: TextAlignVertical.center,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      initialValue: widget.initialValue,
      autofocus: widget.autofocus,
      enabled: widget.enabled,
      controller: widget.controller,
      onTap: widget.onTap,
      keyboardType: widget.keyboardType,
      obscureText: passwordVisible,
      cursorColor: const Color(0xFF03C04A),
      onChanged: widget.onChanged == null
          ? null
          : (phone) {
              final number = widget.moneyInput ? phone.replaceAll(' ', '') : maskFormatter.unmaskText(phone);
              widget.onChanged!(number);
            },
      inputFormatters: widget.inputFormatter ?? [widget.moneyInput ? PriceInputFormatter() : maskFormatter],
      textInputAction: widget.textInputAction,
      decoration: InputDecoration(
        filled: true,
        fillColor: widget.background ?? StaticColors.white,
        hintText: widget.hint,
        errorText: widget.errorText,
        contentPadding: resolvedPadding,
        prefixIcon: widget.prefixIcon == null ? null : Align(widthFactor: 1, alignment: Alignment.center, child: widget.prefixIcon),
        hintStyle: TextStyle(
          fontSize: hintTextSize,
          fontWeight: FontWeight.w400,
          color: widget.hintColor ?? Colors.grey.shade400, //
        ),
        border: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.white, strokeAlign: 90),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: widget.enabledBorderColor ?? StaticColors.primary.withAlpha(50)),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.transparent),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: widget.focusedBorderColor ?? StaticColors.primary.withAlpha(125)),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(widget.radius),
        ),
        suffixIcon: widget.obscureText
            ? IconButton(
                icon: Icon(color: const Color(0xff03C04A), passwordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                onPressed: () {
                  setState(() => passwordVisible = !passwordVisible);
                },
              )
            : widget.suffix != null
            ? IconButton(icon: widget.suffix!, onPressed: widget.suffixPressed)
            : null,
      ),
      style: TextStyle(fontSize: inputTextSize, fontWeight: FontWeight.w500, color: widget.textColor ?? StaticColors.black),
    );
  }
}

class PriceInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    String newText = newValue.text;

    newText = newText.replaceAll(RegExp(r'\D'), '');

    String formattedText = '';
    int len = newText.length;
    for (int i = len - 1; i >= 0; i--) {
      formattedText = newText[i] + formattedText;
      if ((len - i) % 3 == 0 && i != 0) {
        formattedText = ' $formattedText';
      }
    }

    return newValue.copyWith(
      text: formattedText,
      selection: TextSelection.collapsed(offset: formattedText.length),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  final int? maxLength;

  UpperCaseTextFormatter({this.maxLength});

  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (maxLength != null && newValue.text.length > maxLength!) {
      return oldValue;
    }
    return TextEditingValue(text: newValue.text.toUpperCase(), selection: newValue.selection);
  }
}
