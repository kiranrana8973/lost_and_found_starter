import 'package:material_ui/material_ui.dart';

enum SnackType {
  success(Colors.green, Icons.check_circle),
  error(Colors.red, Icons.error),
  info(Colors.indigo, Icons.info);

  const SnackType(this.color, this.icon);
  final MaterialColor color;
  final IconData icon;
}

void mySnackBar(
  BuildContext context,
  String message, {
  SnackType type = SnackType.success,
  String? actionLabel,
  VoidCallback? onAction,
}) {
  final hasAction = actionLabel != null && onAction != null;

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(type.icon, color: Colors.white),
            const SizedBox(width: 12),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: type.color.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: Duration(seconds: hasAction ? 4 : 2),
        persist: false,
        showCloseIcon: !hasAction,
        action: hasAction
            ? SnackBarAction(
                label: actionLabel,
                textColor: Colors.white,
                onPressed: onAction,
              )
            : null,
      ),
    );
}
