import 'package:flutter/material.dart';
import 'package:sawari/core/utils/log.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sawari/core/utils/toast_message_util.dart';
import 'package:sawari/features/auth/presentation/widgets/auth_widgets.dart';

class PhotoField extends StatelessWidget {
  const PhotoField({
    super.key,
    required this.label,
    required this.path,
    required this.onPicked,
    this.source = ImageSource.gallery,
  });
  final String label;
  final String? path;
  final ValueChanged<String> onPicked;
  final ImageSource source;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(label),
    trailing: Icon(
      path == null ? Icons.add_a_photo_outlined : Icons.check_circle,
    ),
    onTap: () async {
      try {
        final file = await ImagePicker().pickImage(
          source: source,
          imageQuality: 70,
        );
        if (file != null && context.mounted) onPicked(file.path);
      } catch (e, s) {
        Log.e(e, s);
        ToastMessageUtils.error(
          context.mounted ? context.l10n.errorUnknown : '$e',
        );
      }
    },
  );
}
