import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/config_provider.dart';

class ConfigurationPanel extends ConsumerWidget {
  const ConfigurationPanel({super.key});

  Future<void> _pickColor(
      BuildContext context,
      Color initial,
      void Function(Color) onColor,
      ) async {
    Color tempColor = initial;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24)),
              backgroundColor: Theme.of(context).colorScheme.surface,
              surfaceTintColor: Colors.transparent,
              contentPadding: EdgeInsets.zero,

              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.secondaryContainer,
                        borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(24)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              const Text("Current"),
                              const SizedBox(height: 8),
                              CircleAvatar(backgroundColor: initial, radius: 20),
                            ],
                          ),
                          const Icon(Icons.arrow_forward, color: Colors.grey),
                          Column(
                            children: [
                              const Text("New"),
                              const SizedBox(height: 8),
                              CircleAvatar(backgroundColor: tempColor, radius: 20),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ColorPicker(
                        pickerColor: tempColor,
                        onColorChanged: (c) => setState(() => tempColor = c),
                        enableAlpha: false,
                        paletteType: PaletteType.hueWheel,
                        labelTypes: const [],
                        displayThumbColor: true,
                        pickerAreaHeightPercent: 0.7,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),

              actionsPadding: const EdgeInsets.all(16),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text("Cancel"),
                ),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                    onColor(tempColor);
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.lightBlueAccent,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Apply Color",
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(configProvider);
    final notifier = ref.read(configProvider.notifier);

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Theme.of(context).colorScheme.outline),
      ),

      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: false,
          leading: Icon(Icons.tune,
              color: Theme.of(context).colorScheme.primary),
          title: Text(
            "Resume Configuration",
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.bold),
          ),

          children: [
            const SizedBox(height: 10),

            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 8),
                child: TextButton.icon(
                  icon: const Icon(Icons.refresh, size: 18),
                  label: const Text("Reset Defaults"),
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                  onPressed: notifier.resetDefaults,
                ),
              ),
            ),

            const Divider(color: Colors.grey, height: 1),

            const _SectionHeader(title: "Typography"),

            _ConfigRow(
              label: "Header 1",
              fontSize: config.h1Size,
              color: Color(config.h1Color),
              min: 14,
              max: 48,
              onSizeChanged: notifier.updateH1Size,
              onColorTap: () =>
                  _pickColor(context, Color(config.h1Color), notifier.updateH1Color),
            ),

            _ConfigRow(
              label: "Header 2",
              fontSize: config.h2Size,
              color: Color(config.h2Color),
              min: 12,
              max: 36,
              onSizeChanged: notifier.updateH2Size,
              onColorTap: () =>
                  _pickColor(context, Color(config.h2Color), notifier.updateH2Color),
            ),

            _ConfigRow(
              label: "Body Text",
              fontSize: config.pSize,
              color: Color(config.pColor),
              min: 10,
              max: 24,
              onSizeChanged: notifier.updatePSize,
              onColorTap: () =>
                  _pickColor(context, Color(config.pColor), notifier.updatePColor),
            ),

            const Divider(color: Colors.grey, height: 1),

            const _SectionHeader(title: "Appearance"),

            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Background Color",
                      style: Theme.of(context).textTheme.bodyLarge),
                  _ColorIndicator(
                    color: Color(config.backgroundColor),
                    onTap: () => _pickColor(context, Color(config.backgroundColor),
                        notifier.updateBackground),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// SECTION HEADER
class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: Text(
        title.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}


class _ConfigRow extends StatelessWidget {
  final String label;
  final double fontSize;
  final Color color;
  final double min;
  final double max;
  final Function(double) onSizeChanged;
  final VoidCallback onColorTap;

  const _ConfigRow({
    required this.label,
    required this.fontSize,
    required this.color,
    required this.min,
    required this.max,
    required this.onSizeChanged,
    required this.onColorTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: Theme.of(context).textTheme.bodyLarge),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondaryContainer,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      "${fontSize.toInt()} px",
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ),
                  const SizedBox(width: 12),
                  _ColorIndicator(color: color, onTap: onColorTap),
                ],
              ),
            ],
          ),

          // Slider
          Row(
            children: [
              const Icon(Icons.text_fields, size: 16),
              Expanded(
                child: Slider(
                  min: min,
                  max: max,
                  value: fontSize,
                  activeColor: Theme.of(context).colorScheme.primary,
                  onChanged: onSizeChanged,
                ),
              ),
              const Icon(Icons.text_fields, size: 24),
            ],
          ),
        ],
      ),
    );
  }
}


class _ColorIndicator extends StatelessWidget {
  final Color color;
  final VoidCallback onTap;

  const _ColorIndicator({required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey.shade300, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(0, 2),
            )
          ],
        ),
      ),
    );
  }
}