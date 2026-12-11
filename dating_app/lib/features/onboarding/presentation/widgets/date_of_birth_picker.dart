import 'package:dating_app/core/theme/app_radius.dart';
import 'package:dating_app/core/theme/app_spacing.dart';
import 'package:dating_app/core/widgets/app_button.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const _firstYear = 1900;
const _itemExtent = 40.0;

/// A lightweight day/month/year wheel picker shown in a modal bottom sheet.
///
/// Built from plain [ListWheelScrollView]s rather than the Material calendar
/// dialog, which opens and scrolls noticeably slower on low-end phones.
class DateOfBirthPickerSheet extends StatefulWidget {
  const DateOfBirthPickerSheet({
    super.key,
    required this.initialDate,
    required this.maximumDate,
  });

  final DateTime initialDate;
  final DateTime maximumDate;

  static Future<DateTime?> show(
    BuildContext context, {
    required DateTime initialDate,
    required DateTime maximumDate,
  }) {
    return showModalBottomSheet<DateTime>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (context) => DateOfBirthPickerSheet(
        initialDate: initialDate,
        maximumDate: maximumDate,
      ),
    );
  }

  @override
  State<DateOfBirthPickerSheet> createState() => _DateOfBirthPickerSheetState();
}

class _DateOfBirthPickerSheetState extends State<DateOfBirthPickerSheet> {
  late int _year = widget.initialDate.year;
  late int _month = widget.initialDate.month;
  late int _day = widget.initialDate.day;

  late final FixedExtentScrollController _dayController =
      FixedExtentScrollController(initialItem: _day - 1);
  late final FixedExtentScrollController _monthController =
      FixedExtentScrollController(initialItem: _month - 1);
  late final FixedExtentScrollController _yearController =
      FixedExtentScrollController(initialItem: _year - _firstYear);

  @override
  void dispose() {
    _dayController.dispose();
    _monthController.dispose();
    _yearController.dispose();
    super.dispose();
  }

  void _selectDay(int index) {
    setState(() => _day = index + 1);
  }

  void _selectMonth(int index) {
    setState(() {
      _month = index + 1;
      _clampDay();
    });
  }

  void _selectYear(int index) {
    setState(() {
      _year = _firstYear + index;
      _clampDay();
    });
  }

  void _clampDay() {
    final maxDay = DateTime(_year, _month + 1, 0).day;
    if (_day > maxDay) {
      _day = maxDay;
      if (_dayController.hasClients) {
        _dayController.jumpToItem(_day - 1);
      }
    }
  }

  DateTime get _selectedDate => DateTime(_year, _month, _day);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lastYear = widget.maximumDate.year;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        0,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Date of birth', style: theme.textTheme.titleLarge),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: _itemExtent * 5,
            child: Stack(
              children: [
                Center(
                  child: Container(
                    height: _itemExtent,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer.withValues(
                        alpha: 0.4,
                      ),
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: _Wheel(
                        controller: _dayController,
                        itemCount: 31,
                        selectedIndex: _day - 1,
                        labelFor: (index) => '${index + 1}',
                        onSelected: _selectDay,
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: _Wheel(
                        controller: _monthController,
                        itemCount: _monthNames.length,
                        selectedIndex: _month - 1,
                        labelFor: (index) => _monthNames[index],
                        onSelected: _selectMonth,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: _Wheel(
                        controller: _yearController,
                        itemCount: lastYear - _firstYear + 1,
                        selectedIndex: _year - _firstYear,
                        labelFor: (index) => '${_firstYear + index}',
                        onSelected: _selectYear,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton(
            label: 'Done',
            onPressed: () {
              final selected = _selectedDate;
              final clamped = selected.isAfter(widget.maximumDate)
                  ? widget.maximumDate
                  : selected;
              Navigator.of(context).pop(clamped);
            },
          ),
        ],
      ),
    );
  }
}

class _Wheel extends StatelessWidget {
  const _Wheel({
    required this.controller,
    required this.itemCount,
    required this.selectedIndex,
    required this.labelFor,
    required this.onSelected,
  });

  final FixedExtentScrollController controller;
  final int itemCount;
  final int selectedIndex;
  final String Function(int index) labelFor;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListWheelScrollView.useDelegate(
      controller: controller,
      itemExtent: _itemExtent,
      diameterRatio: 1.6,
      perspective: 0.003,
      physics: const FixedExtentScrollPhysics(),
      onSelectedItemChanged: (index) {
        HapticFeedback.selectionClick();
        onSelected(index);
      },
      childDelegate: ListWheelChildBuilderDelegate(
        childCount: itemCount,
        builder: (context, index) {
          final isSelected = index == selectedIndex;
          return Center(
            child: Text(
              labelFor(index),
              style: theme.textTheme.titleMedium?.copyWith(
                color: isSelected
                    ? theme.colorScheme.onSurface
                    : theme.colorScheme.onSurfaceVariant,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          );
        },
      ),
    );
  }
}
