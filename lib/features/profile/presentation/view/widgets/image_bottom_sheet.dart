import '../../../../../core/global_imports.dart';
import '../../../../../core/utils/helpers/helper_methods.dart';

Future<File?> showImageSourceSheet(BuildContext context) async {
  return await showModalBottomSheet<File>(
    context: context,
    builder: (_) {
      return SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title:  Text(  strings(context).takePhoto),
              onTap: () async {
                final image = await HelperMethods.pickImage(fromCamera: true);
                if (image != null) {
                  final savedImage = await HelperMethods.saveImagePermanently(
                    image,
                  );
                  Navigator.pop(context, File(savedImage));
                }
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library),
              title:  Text(  strings(context).chooseFromGallery),
              onTap: () async {
                final image = await HelperMethods.pickImage(fromCamera: false);
                if (image != null) {
                  final savedImage = await HelperMethods.saveImagePermanently(
                    image,
                  );
                  Navigator.pop(context, File(savedImage));
                }
              },
            ),
          ],
        ),
      );
    },
  );
}
