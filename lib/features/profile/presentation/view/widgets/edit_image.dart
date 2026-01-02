import '../../../../../core/global_imports.dart';
import '../../../../../main.dart';

class EditImage extends StatelessWidget {
  const EditImage({Key? key, this.pickedImage, this.onTap}) : super(key: key);
  final File? pickedImage;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    print(" pickedImage in edit image ${pickedImage?.path}");
    return Stack(
      children: [
        Container(
          width: 100.w,
          height: 100.h,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.onSurface,
              width: 2,
            ),
            shape: BoxShape.circle,
            image: DecorationImage(
              image: currentImageDisplay(),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          child: GestureDetector(
            onTap: onTap,
            child: Card(
              shape: CircleBorder(),
              child: Padding(
                padding: 5.rPadding,
                child: Icon(Icons.edit, size: 15.r),
              ),
            ),
          ),
          bottom: 0,
          left: 0,
        ),
      ],
    );
  }

  ImageProvider currentImageDisplay() {
    if (pickedImage != null) {
      return FileImage(pickedImage!);
    } else if (globalUser?.image.isNotEmpty ?? false) {
      return FileImage(File(globalUser!.image));
    } else {
      return AssetImage(AppImages.profilePic);
    }
  }
}
