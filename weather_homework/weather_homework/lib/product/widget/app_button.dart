import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {
  const AppButton(
      {required this.label,
      this.icon,
      this.contentPadding,
      this.onTap,
      this.buttonColor,
      this.width,
      this.height,
      this.border,
      this.radius,
      super.key});
  final Widget label;
  final Widget? icon;
  final EdgeInsets? contentPadding;
  final double? width;
  final double? height;
  final double? radius;
  final Border? border;
  final Color? buttonColor;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      radius: 20,
      borderRadius: BorderRadius.circular(20),
      highlightColor: Colors.grey,
      onTap: () => onTap?.call(),
      child: onTap == null
          ? _buildButtonInactiveContainer(context)
          : _buildButtonActiveContainer(context),
    );
  }

  Widget _buildButtonActiveContainer(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: border,
        color: buttonColor ?? Colors.orange[600],
        borderRadius: BorderRadius.circular(radius ?? 30),
      ),
      child: InkWell(
        child: Padding(
          padding: contentPadding ?? const EdgeInsets.all(16.0),
          child: icon != null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    icon!,
                    const SizedBox(
                      width: 8,
                    ),
                    label,
                  ],
                )
              : label,
        ),
      ),
    );
  }

  Widget _buildButtonInactiveContainer(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: width,
      height: height,
      decoration: BoxDecoration(
        border: border,
        color: buttonColor ?? const Color.fromARGB(255, 205, 205, 205),
        borderRadius: BorderRadius.circular(radius ?? 30),
      ),
      child: Padding(
        padding: contentPadding ?? const EdgeInsets.all(16.0),
        child: icon != null
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  icon!,
                  const SizedBox(
                    width: 16,
                  ),
                  label
                ],
              )
            : label,
      ),
    );
  }
}
