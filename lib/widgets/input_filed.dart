import 'package:flutter/material.dart';

import '../services/theme_services.dart';
import '../ui/theme.dart';

class InputFiled extends StatelessWidget {
  final String title;
  final String hint;
  final TextEditingController? controller;
  final Widget? widget;

  const InputFiled(
      {super.key,
      required this.title,
      required this.hint,
      this.controller,
      this.widget});

  @override
  Widget build(BuildContext context) {
    final ThemeService _themeService = ThemeService();
    return Container(
      margin: EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: titlegStyle(_themeService.isDarkMode),
          ),
          Container(
            height: 52,
            margin: const EdgeInsets.only(top: 8),
            padding: const EdgeInsets.only(left: 14),
            decoration: BoxDecoration(
              border: Border.all(
                  color: _themeService.isDarkMode
                      ? Colors.grey.shade700
                      : Colors.grey.shade300,
                  width: 1.0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextFormField(
                    readOnly: widget == null ? false : true,
                    autocorrect: false,
                    cursorColor: _themeService.isDarkMode
                        ? Colors.grey[100]
                        : Colors.grey[700],
                    controller: controller,
                    style: subtitlegStyle(_themeService.isDarkMode),
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: subtitlegStyle(_themeService.isDarkMode),
                      focusedBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            width: 0),
                      ),
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(
                            color: Theme.of(context).scaffoldBackgroundColor,
                            width: 0),
                      ),
                    ),
                  ),
                ),
                widget == null
                    ? Container()
                    : Container(
                        child: widget,
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
