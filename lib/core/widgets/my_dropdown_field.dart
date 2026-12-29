import 'package:material_ui/material_ui.dart';

class MyDropdownField<T> extends StatelessWidget {
  const MyDropdownField({
    super.key,
    required this.labelText,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    this.value,
    this.prefixIcon,
    this.isLoading = false,
    this.loadingText = 'Loading...',
    this.validator,
  });

  final String labelText;
  final List<T> items;
  final String Function(T item) itemLabel;
  final ValueChanged<T?>? onChanged;
  final T? value;
  final IconData? prefixIcon;
  final bool isLoading;
  final String loadingText;
  final String? Function(T?)? validator;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<T>(
      initialValue: value,
      isExpanded: true,
      hint: isLoading ? Text(loadingText) : null,
      icon: isLoading
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : null,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: prefixIcon == null ? null : Icon(prefixIcon),
      ),
      items: [
        for (final item in items)
          DropdownMenuItem<T>(
            value: item,
            child: Text(itemLabel(item), overflow: TextOverflow.ellipsis),
          ),
      ],
      onChanged: isLoading ? null : onChanged,
      validator: validator,
    );
  }
}
