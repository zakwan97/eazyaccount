import 'package:flutter/material.dart';

import '../../utils/app_sizer.dart';
import '../../utils/constant.dart';

class AppDialog {
  AppDialog._();

  /// Rounded white alert with a centred title, body text, a divider and
  /// centred actions on Android (platform-native alignment elsewhere).
  static Widget alert(
    BuildContext context, {
    String? title,
    String? content,
    required List<Widget> actions,
    TextAlign textAlign = TextAlign.center,
  }) {
    final theme = Theme.of(context);
    final isAndroid = theme.platform == TargetPlatform.android;

    return AlertDialog(
      elevation: 0,
      contentPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      backgroundColor: Colors.white,
      title: title != null
          ? Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
              child: Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontSize: AppSizer.sp16,
                  fontWeight: FontWeight.w700,
                  color: CustomColors.textDefault,
                ),
                textAlign: TextAlign.center,
              ),
            )
          : null,
      content: content != null
          ? Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: title != null
                      ? const EdgeInsets.fromLTRB(20, 10, 20, 10)
                      : const EdgeInsets.fromLTRB(20, 25, 20, 10),
                  child: Text(
                    content,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: AppSizer.sp14,
                      fontWeight: FontWeight.w400,
                      color: CustomColors.textDefault,
                    ),
                    textAlign: textAlign,
                  ),
                ),
                const SizedBox(height: 15),
                Container(
                  height: 0.5,
                  color: CustomColors.borderDefaultSub,
                ),
              ],
            )
          : null,
      actions: isAndroid
          ? [
              Center(
                // Wrap, not Row: long labels (or Malay) go to a second line
                // instead of overflowing on narrow phones.
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: actions
                      .map((action) => Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: action,
                          ))
                      .toList(),
                ),
              ),
            ]
          : actions,
      actionsPadding: EdgeInsets.zero,
    );
  }
}
