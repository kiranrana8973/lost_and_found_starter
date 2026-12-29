import 'package:material_ui/material_ui.dart';

class MyLoadingButton extends StatelessWidget {
  const MyLoadingButton({
    super.key,
    required this.text,
    required this.loadingText,
    required this.icon,
    required this.isLoading,
    required this.onPressed,
    this.isDelete = false,
  });

  final String text;
  final String loadingText;
  final IconData icon;
  final bool isLoading;
  final VoidCallback? onPressed;

  final bool isDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FilledButton.icon(
      onPressed: isLoading ? null : onPressed,
      style: isDelete
          ? FilledButton.styleFrom(
              backgroundColor: colorScheme.error,
              foregroundColor: colorScheme.onError,
            )
          : null,
      icon: isLoading
          ? SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: isDelete ? colorScheme.error : null,
              ),
            )
          : Icon(icon),
      label: Text(isLoading ? loadingText : text),
    );
  }
}
