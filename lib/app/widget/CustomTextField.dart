import 'package:creaditsea/app/constants/AppTexts.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:flutter/material.dart';
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:creaditsea/app/theme/AppDecorations.dart';
import 'package:flutter/services.dart';

enum TextFieldType {
  text,
  number,
  email,
  password,
  phone,
  multiline,
  username,
  address,
  date,
  time,
  search,
  url,
}

class CustomTextField extends StatefulWidget {
  final TextFieldType type;
  final TextEditingController? controller;
  final String? initialValue;
  final String hintText;
  final String? labelText;
  final String? helperText;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLength;
  final int? minLines;
  final int? maxLines;
  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final bool autoFocus;
  final bool showCounter;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final VoidCallback? onTap;
  final VoidCallback? onEditingComplete;
  final EdgeInsetsGeometry? contentPadding;
  final InputBorder? enabledBorder;
  final InputBorder? focusedBorder;
  final InputBorder? errorBorder;
  final InputBorder? focusedErrorBorder;
  final InputBorder? disabledBorder;
  final Color? fillColor;
  final bool filled;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? errorStyle;
  final TextStyle? textStyle;
  final double borderRadius;
  final bool isRequired;
  final List<String>? autofillHints;
  final bool enableSuggestions;
  final bool autocorrect;
  final TextCapitalization textCapitalization;
  final Iterable<String>? autofillHintsList;
  final bool showClearButton;
  final VoidCallback? onClear;
  final String? prefixText;
  final String? suffixText;
  final BoxDecoration? containerDecoration;
  final EdgeInsetsGeometry? margin;
  final EdgeInsetsGeometry? padding;
  final List<TextInputFormatter>? inputFormatters;

  const CustomTextField({
    super.key,
    this.type = TextFieldType.text,
    this.controller,
    this.initialValue,
    this.hintText = '',
    this.labelText,
    this.helperText,
    this.errorText,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLength,
    this.minLines,
    this.maxLines,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.autoFocus = false,
    this.showCounter = false,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.onEditingComplete,
    this.contentPadding,
    this.enabledBorder,
    this.focusedBorder,
    this.errorBorder,
    this.focusedErrorBorder,
    this.disabledBorder,
    this.fillColor,
    this.filled = false,
    this.hintStyle,
    this.labelStyle,
    this.errorStyle,
    this.textStyle,
    this.borderRadius = AppSizes.cardRadiusSm,
    this.isRequired = false,
    this.autofillHints,
    this.enableSuggestions = true,
    this.autocorrect = true,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHintsList,
    this.showClearButton = false,
    this.onClear,
    this.prefixText,
    this.suffixText,
    this.containerDecoration,
    this.margin,
    this.padding,
    this.inputFormatters,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late TextEditingController _controller;
  late bool _obscureText;
  FocusNode? _focusNode;
  bool _hasFocus = false;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _obscureText = widget.obscureText;
    _focusNode = widget.focusNode ?? FocusNode();

    if (widget.initialValue != null) {
      _controller.text = widget.initialValue!;
      _hasText = widget.initialValue!.isNotEmpty;
    }

    _controller.addListener(_onTextChanged);
    _focusNode?.addListener(_onFocusChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _focusNode?.removeListener(_onFocusChanged);
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    setState(() {
      _hasText = _controller.text.isNotEmpty;
    });
  }

  void _onFocusChanged() {
    setState(() {
      _hasFocus = _focusNode?.hasFocus ?? false;
    });
  }

  void _toggleObscureText() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  void _clearText() {
    _controller.clear();
    widget.onClear?.call();
  }

  TextInputType _getKeyboardType() {
    if (widget.keyboardType != null) return widget.keyboardType!;

    switch (widget.type) {
      case TextFieldType.number:
      case TextFieldType.phone:
        return TextInputType.number;
      case TextFieldType.email:
        return TextInputType.emailAddress;
      case TextFieldType.multiline:
      case TextFieldType.address:
        return TextInputType.multiline;
      case TextFieldType.url:
        return TextInputType.url;
      case TextFieldType.date:
        return TextInputType.datetime;
      case TextFieldType.time:
        return TextInputType.datetime;
      default:
        return TextInputType.text;
    }
  }

  int? _getMaxLines() {
    if (widget.maxLines != null) return widget.maxLines;

    switch (widget.type) {
      case TextFieldType.multiline:
      case TextFieldType.address:
        return 4;
      default:
        return 1;
    }
  }

  int? _getMinLines() {
    if (widget.minLines != null) return widget.minLines;

    switch (widget.type) {
      case TextFieldType.multiline:
      case TextFieldType.address:
        return 3;
      default:
        return 1;
    }
  }

  String? _getHintText() {
    if (widget.hintText.isNotEmpty) return widget.hintText;

    switch (widget.type) {
      case TextFieldType.number:
        return "Enter number";
      case TextFieldType.email:
        return "Enter email address";
      case TextFieldType.password:
        return "Enter password";
      case TextFieldType.phone:
        return "Enter phone number";
      case TextFieldType.username:
        return "Enter username";
      case TextFieldType.address:
        return "Enter address";
      case TextFieldType.multiline:
        return "Enter text";
      case TextFieldType.date:
        return "Select date";
      case TextFieldType.time:
        return "Select time";
      case TextFieldType.search:
        return "Search";
      case TextFieldType.url:
        return "Enter URL";
      default:
        return "Enter text";
    }
  }

  Widget? _getPrefixIcon() {
    if (widget.prefixIcon != null) return widget.prefixIcon;

    switch (widget.type) {
      case TextFieldType.email:
        return Icon(Icons.email_outlined, size: 20, color: AppColors.subTitle);
      case TextFieldType.password:
        return Icon(Icons.lock_outline, size: 20, color: AppColors.subTitle);
      case TextFieldType.phone:
        return Icon(Icons.phone_outlined, size: 20, color: AppColors.subTitle);
      case TextFieldType.username:
        return Icon(Icons.person_outline, size: 20, color: AppColors.subTitle);
      case TextFieldType.search:
        return Icon(Icons.search, size: 20, color: AppColors.subTitle);
      case TextFieldType.date:
        return Icon(
          Icons.calendar_today_outlined,
          size: 20,
          color: AppColors.subTitle,
        );
      case TextFieldType.time:
        return Icon(
          Icons.access_time_outlined,
          size: 20,
          color: AppColors.subTitle,
        );
      default:
        return null;
    }
  }

  Widget? _getSuffixIcon() {
    if (widget.suffixIcon != null) return widget.suffixIcon;

    // Show password toggle for password fields
    if (widget.type == TextFieldType.password && widget.showClearButton) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_hasText && widget.showClearButton)
            IconButton(
              icon: Icon(Icons.clear, size: 20, color: AppColors.subTitle),
              onPressed: _clearText,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints(),
            ),
          IconButton(
            icon: Icon(
              _obscureText
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              size: 20,
              color: AppColors.subTitle,
            ),
            onPressed: _toggleObscureText,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
        ],
      );
    }

    // Show clear button for other fields if enabled
    if (_hasText && widget.showClearButton) {
      return IconButton(
        icon: Icon(Icons.clear, size: 20, color: AppColors.subTitle),
        onPressed: _clearText,
        padding: EdgeInsets.zero,
        constraints: BoxConstraints(),
      );
    }

    // Show specific suffix based on type
    switch (widget.type) {
      case TextFieldType.date:
        return Icon(
          Icons.calendar_today_outlined,
          size: 20,
          color: AppColors.subTitle,
        );
      case TextFieldType.time:
        return Icon(
          Icons.access_time_outlined,
          size: 20,
          color: AppColors.subTitle,
        );
      case TextFieldType.search:
        return Icon(Icons.search, size: 20, color: AppColors.subTitle);
      default:
        return null;
    }
  }

  List<String>? _getAutofillHints() {
    if (widget.autofillHints != null) return widget.autofillHints;

    switch (widget.type) {
      case TextFieldType.email:
        return [AutofillHints.email];
      case TextFieldType.password:
        return [AutofillHints.password];
      case TextFieldType.phone:
        return [AutofillHints.telephoneNumber];
      case TextFieldType.username:
        return [AutofillHints.username];
      case TextFieldType.text:
        return [AutofillHints.name];
      case TextFieldType.address:
        return [AutofillHints.streetAddressLevel1];
      default:
        return null;
    }
  }

  TextInputAction? _getTextInputAction() {
    if (widget.textInputAction != null) return widget.textInputAction;

    switch (widget.type) {
      case TextFieldType.multiline:
      case TextFieldType.address:
        return TextInputAction.newline;
      default:
        return TextInputAction.next;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isPasswordType = widget.type == TextFieldType.password;
    final bool showObscureToggle = isPasswordType && !widget.showClearButton;

    return TextFormField(
      controller: _controller,
      initialValue: widget.controller == null ? widget.initialValue : null,
      focusNode: _focusNode,
      keyboardType: _getKeyboardType(),
      textInputAction: _getTextInputAction(),
      obscureText: isPasswordType ? _obscureText : false,
      readOnly: widget.readOnly,
      enabled: widget.enabled,
      autofocus: widget.autoFocus,
      maxLength: widget.maxLength,
      maxLines: _getMaxLines(),
      minLines: _getMinLines(),
      onChanged: widget.onChanged,
      onFieldSubmitted: widget.onFieldSubmitted,
      inputFormatters: widget.inputFormatters,
      validator: widget.validator,
      onTap: widget.onTap,
      onEditingComplete: widget.onEditingComplete,
      style: widget.textStyle ?? AppTextStyle.labelSmall(context),
      textCapitalization: widget.textCapitalization,
      enableSuggestions: widget.enableSuggestions,
      autocorrect: widget.autocorrect,
      autofillHints: _getAutofillHints(),
      decoration: InputDecoration(
        hintText: _getHintText(),
        helperText: widget.helperText,
        errorText: widget.errorText,
        prefixIcon: _getPrefixIcon(),
        suffixIcon: showObscureToggle && isPasswordType
            ? IconButton(
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  size: 20,
                  color: AppColors.subTitle,
                ),
                onPressed: _toggleObscureText,
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
              )
            : _getSuffixIcon(),
        prefixText: widget.prefixText,
        suffixText: widget.suffixText,
        contentPadding:
            widget.contentPadding ??
            const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        filled: widget.filled,
        fillColor:
            widget.fillColor ?? (_hasFocus ? AppColors.cardBackground : null),
        counterText: widget.showCounter ? null : '',
        enabledBorder:
            widget.enabledBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(color: AppColors.border),
            ),
        focusedBorder:
            widget.focusedBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(color: AppColors.successColor, width: 1.5),
            ),
        errorBorder:
            widget.errorBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(color: AppColors.errorColor),
            ),
        focusedErrorBorder:
            widget.focusedErrorBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(color: AppColors.errorColor, width: 1.5),
            ),
        disabledBorder:
            widget.disabledBorder ??
            OutlineInputBorder(
              borderRadius: BorderRadius.circular(widget.borderRadius),
              borderSide: BorderSide(
                color: AppColors.border.withValues(alpha: 0.5),
              ),
            ),
        hintStyle:
            widget.hintStyle ??
            Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.subTitle.withValues(alpha: 0.6),
            ),
        errorStyle:
            widget.errorStyle ??
            Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppColors.errorColor),
        errorMaxLines: 2,
      ),
    );
  }
}
