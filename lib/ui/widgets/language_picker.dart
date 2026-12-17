import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/locale/locale_cubit.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/tokens/primitives.dart';

const _languages = [
  ('ar', 'العربيّة', 'Ar'),
  ('en', 'English',  'En'),
  ('fr', 'Français', 'Fr'),
  ('id', 'Bahasa Indonesia', 'Id'),
];

class LanguagePickerButton extends StatefulWidget {
  const LanguagePickerButton({super.key});

  @override
  State<LanguagePickerButton> createState() => _LanguagePickerButtonState();
}

class _LanguagePickerButtonState extends State<LanguagePickerButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final currentCode = context.watch<LocaleCubit>().state.languageCode;
    final label = _languages
        .firstWhere((l) => l.$1 == currentCode,
            orElse: () => _languages[1])
        .$3;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit : (_) => setState(() => _hovered = false),
      cursor : SystemMouseCursors.click,
      child  : PopupMenuButton<String>(
        tooltip  : AppLocalizations.of(context).language,
        offset   : const Offset(0, 44),
        shape    : const RoundedRectangleBorder(
          borderRadius: BorderRadius.zero,
        ),
        color    : Primitives.shahidSurfaceVar,
        elevation: 4,
        onSelected: (code) =>
            context.read<LocaleCubit>().setLocale(Locale(code)),
        itemBuilder: (_) => _languages.map((lang) {
          final selected = lang.$1 == currentCode;
          return PopupMenuItem<String>(
            value : lang.$1,
            height: 44,
            child : Row(
              children: [
                SizedBox(
                  width: 30,
                  child: Text(
                    '(${lang.$3})',
                    style: TextStyle(
                      fontSize  : 11,
                      color     : selected
                          ? Primitives.shahidBlue
                          : Primitives.shahidTextMuted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    lang.$2,
                    style: TextStyle(
                      color     : selected
                          ? Primitives.shahidBlue
                          : Primitives.shahidText,
                      fontSize  : 13,
                      fontWeight: selected
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                ),
                if (selected)
                  const Icon(Icons.check,
                      size: 14, color: Primitives.shahidBlue),
              ],
            ),
          );
        }).toList(),
        child: AnimatedContainer(
          duration : const Duration(milliseconds: 150),
          padding  : const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            border: Border.all(
              color: _hovered
                  ? Primitives.shahidTextSec
                  : Primitives.shahidBorder,
              width: 0.5,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children    : [
              const Icon(Icons.language,
                  size: 16, color: Primitives.shahidTextSec),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  color     : Primitives.shahidTextSec,
                  fontSize  : 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Icon(Icons.arrow_drop_down,
                  size: 16, color: Primitives.shahidTextMuted),
            ],
          ),
        ),
      ),
    );
  }
}
