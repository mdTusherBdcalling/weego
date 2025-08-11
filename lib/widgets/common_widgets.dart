import 'dart:io';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:weego/utils/colors.dart';
import 'package:weego/utils/helper.dart';


Widget commonText(
  String text, {
  double size = 12.0,
  Color color = Colors.black,
  bool isBold = false,
  softwarp,
  double? wordSpacing,
  maxline = 1000,
  bool haveUnderline = false,
  fontWeight,
  TextAlign textAlign = TextAlign.left,
}) {
  return Text(
    text,
    overflow: TextOverflow.ellipsis,
    maxLines: maxline,
    softWrap: softwarp,
    textAlign: textAlign,

    style: GoogleFonts.archivo(
      fontSize: size,
      decoration:
          (haveUnderline) ? TextDecoration.underline : TextDecoration.none,
      color: color,
wordSpacing: wordSpacing,
      fontWeight:
          isBold
              ? FontWeight.bold
              : (fontWeight != null)
              ? fontWeight
              : FontWeight.normal,
    ),
  );
}

void commonSnackbar({
  required String title,
  required String message,
  Color backgroundColor = Colors.black,
  Color textColor = Colors.white,
  SnackPosition position = SnackPosition.TOP,
  Duration duration = const Duration(seconds: 3),
}) {
  Get.snackbar(
    title,
    message,
    backgroundColor: backgroundColor,
    colorText: textColor,
    snackPosition: position,
    duration: duration,
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    borderRadius: 8,
    isDismissible: true,
  );
}

Widget commonTextfield(
  String title,
  TextEditingController controller, {
  FocusNode? focusNode,
  bool isBold = true,
  bool issuffixIconVisible = false,
  bool isPasswordVisible = false,
  enable,
  textSize = 14.0,
  suffixIcon,
  borderWidth = 1.0,
  double? scale = 2.0,
  optional = false,
  changePasswordVisibility,
  TextInputType keyboardType = TextInputType.text,
  String? assetIconPath,
  Color borderColor = AppColors.primary,
  int maxLine = 1,
  Color? fillColor,
  Function(String)? onsubmit,
  Function(String)? onChnage,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
 
      Material(
        elevation: 1,
        borderRadius: BorderRadius.circular(6.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6.0),
            border: Border.all(color: borderColor, width: borderWidth),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(6.0),
            child: TextField(
              controller: controller,
              enabled: enable,
              focusNode: focusNode,
              onChanged: onChnage,
              keyboardType: keyboardType,
              onSubmitted: onsubmit,
              
              maxLines: maxLine,
              obscureText: isPasswordVisible,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.all(12.0),
                hintText: title,
                fillColor: fillColor??Color(0xFFFCFEF4),
                filled: true,
                hintStyle: TextStyle(fontSize: 16, color: AppColors.textSecondary),
                border: InputBorder.none,
                suffixIcon:
                    (issuffixIconVisible)
                        ? (!isPasswordVisible)
                            ? InkWell(
                              onTap: changePasswordVisibility,
                              child: Icon(Icons.visibility),
                            )
                            : InkWell(
                              onTap: changePasswordVisibility,
                              child: Icon(Icons.visibility_off),
                            )
                        : suffixIcon,
                prefixIcon:
                    assetIconPath != null
                        ? Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Image.asset(assetIconPath, scale: scale),
                        )
                        : null,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}

void navigateToPage(
  Widget page, {
  bool replace = false,
  bool clearStack = false,
  ontap,
  Transition transition = Transition.fadeIn,
  Duration duration = const Duration(milliseconds: 600),
}) {
  if (clearStack) {
    Get.offAll(
      page,
      transition: transition,
      duration: duration,
    )!.then(ontap ?? (e) {});
  } else if (replace) {
    Get.off(
      page,
      transition: transition,
      duration: duration,
    )!.then(ontap ?? (e) {});
  } else {
    Get.to(
      page,
      transition: transition,
      duration: duration,
    )!.then(ontap ?? (e) {});
  }
}

Widget commonButton(
  String title, {
  Color? color = AppColors.primary,
  Color textColor = AppColors.textPrimary,
  double textSize = 18,
  double width = 260,
  double height = 50,
  VoidCallback? onTap,
  TextAlign textalign = TextAlign.left,
  boarder,
  double boarderRadious = 50.0,
  bool iconLeft=true,
  Widget? iconWidget,
  bool isLoading = false,
  bool haveNextIcon = false,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(boarderRadious)),
        color: color,
        border: boarder,
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child:
              isLoading
                  ? const CircularProgressIndicator()
                  : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (iconWidget != null && iconLeft) iconWidget,
                        commonText( 
                          textAlign: textalign,
                          title,
                          size: textSize,
                          color: textColor,
                          fontWeight: FontWeight.w500,
                        ),
                        if (haveNextIcon)
                          Padding(
                            padding: const EdgeInsets.only(left: 8.0),
                            child: Container(
                              padding: const EdgeInsets.all(4.0),
                              decoration: BoxDecoration(
                                color: AppColors.mainBG.withOpacity(0.4),
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Icon(
                                Icons.arrow_forward_rounded,
                                color: textColor,
                                size: 24,
                              ),
                            ),
                          ),
                          if (iconWidget != null && !iconLeft) iconWidget,
                      ],
                    ),
                  ),
        ),
      ),
    ),
  );
}

Widget commonImageErrorWidget({
  double width = double.infinity,
  
  double iconSize = 48,
  String message = "Image\nnot available",
}) {
  return Container(
    width: width,
    
padding: EdgeInsets.all(16),
    color: Colors.grey.shade300,
    child: Stack(
alignment: Alignment.center,
      children: [
        Icon(Icons.broken_image, size: iconSize, color: Colors.grey),
   
        commonText(
          message,textAlign: TextAlign.center,
          isBold: true

        ),
      ],
    ),
  );
}


Widget buildOTPTextField(
  TextEditingController controller,
  int index,
  BuildContext context,
) {
  return Material(

    child: Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.white,
        border: Border.all(width: 1.5,color: Colors.grey)
    
      ),
    
      child: TextField(
        controller: controller,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        cursorColor: Colors.black,
        style: const TextStyle(fontSize: 20),
        maxLength: 1,
        decoration: InputDecoration(
          counterText: '',
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(8),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.transparent),
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        onChanged: (value) {
          if (value.length == 1 && index < 5) {
            FocusScope.of(context).nextFocus();
          } else if (value.isEmpty && index > 0) {
            FocusScope.of(context).previousFocus();
          }
        },
      ),
    ),
  );
}

AppBar authAppBar(String title,{Color textColor= Colors.white,Color iconColor=AppColors.primary}) {
  return AppBar(
    elevation: 0,
    backgroundColor: Colors.transparent,
    surfaceTintColor: Colors.transparent,
    leading: IconButton(
      icon: Icon(Icons.arrow_back_ios_new, color: iconColor),
      onPressed: () => Get.back(),
    ),
    title: commonText(title, size: 20, isBold: true, color:textColor),
    centerTitle: true,
  );
}


class CommonImage extends StatelessWidget {
  final String imagePath;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final bool isAsset;
  final bool isFile;
  final Duration fadeDuration;
  final Widget? placeholder;

  const CommonImage({
    super.key,
    required this.imagePath,
    this.width,
    this.height,
    this.fit,
    this.isAsset = false,
    this.isFile = false,
    this.fadeDuration = const Duration(milliseconds: 500),
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    final Widget imageWidget;

    if (isAsset) {
      imageWidget = Image.asset(
        imagePath,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            commonImageErrorWidget(width: width ?? double.infinity),
      );
    } else if (isFile) {
      imageWidget = Image.file(
        File(imagePath),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (context, error, stackTrace) =>
            commonImageErrorWidget(width: width ?? double.infinity),
      );
    } else {
      imageWidget = Image.network(
        getFullImagePath(imagePath),
        width: width,
        height: height,
        fit: fit,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return AnimatedOpacity(
              opacity: 1,
              duration: fadeDuration,
              child: child,
            );
          }
          return placeholder ??
              commonImagePlaceholderWidget(
                width: width ?? double.infinity,
                height: height ?? 150,
              );
        },
        errorBuilder: (context, error, stackTrace) =>
            commonImageErrorWidget(width: width ?? double.infinity),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: imageWidget,
    );
  }
  
Widget commonImagePlaceholderWidget({
  double width = double.infinity,
  double height = 150,
}) {
  return Container(
    width: width,
    height: height,
    alignment: Alignment.center,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.grey.shade200,
      borderRadius: BorderRadius.circular(12),
    ),
    child: const CircularProgressIndicator(
      strokeWidth: 2,
      color: AppColors.primary,
    ),
  );
}

}


class RichTextPart {
  final String text;
  final Color color;
  final double size;
  final bool isBold;
  final bool haveUnderline;
  final TextAlign? align;
  GestureRecognizer? clickRecognized;

  RichTextPart({
    required this.text,
    this.color = Colors.black,
    this.size = 12.0,
    this.clickRecognized,
    this.isBold = false,
    this.haveUnderline = false,
    this.align,
  });
}

Widget commonRichText({
  required List<RichTextPart> parts,
  TextAlign textAlign = TextAlign.left,
  int? maxLines,
  bool softWrap = true,
}) {
  return RichText(
    textAlign: textAlign,
    maxLines: maxLines,
    softWrap: softWrap,
    text: TextSpan(
      children: parts
          .map(
            (part) => TextSpan(
              text: part.text,recognizer: part.clickRecognized,
              style: TextStyle(wordSpacing: 3,
                fontSize: part.size,
                fontFamily: "EurostileExtendedBlack",
                color: part.color,
                fontWeight: part.isBold ? FontWeight.bold : FontWeight.normal,
                decoration: part.haveUnderline ? TextDecoration.underline : TextDecoration.none,
              ),
            ),
          )
          .toList(),
    ),
  );
}


Widget commonCheckbox({
  required bool value,
  required Function(bool?) onChanged,
  required String label,
  Color textColor=AppColors.white
}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    
    children: [
      Checkbox(
        
        value: value,
        onChanged: onChanged,
        // activeColor: AppColors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        side: BorderSide(
          color: value ? AppColors.primary : Colors.grey,
          width: 2,
        ),
      ),
      if (label.isNotEmpty)
        Flexible(child: commonText(label, size: 14,color: textColor)),
    ],
  );
}



Widget commonDropdown({
  required String hintText,
  required List<String> items,
  required String? value,
  required Function(String?) onChanged,
  Color fillColor = Colors.white,
  Color borderColor = AppColors.primary,
  double borderRadius = 8,
  double horizontalPadding = 12,
  double verticalPadding = 0,
  Color textColor = AppColors.black,
}) {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(
      horizontal: horizontalPadding,
      vertical: verticalPadding,
    ),
    decoration: BoxDecoration(
      color: fillColor,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: borderColor),
    ),
    child: DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        dropdownColor: AppColors.white,
        iconEnabledColor: textColor,
        value: value != '' ? value : null,
        hint: commonText(
          hintText,
          color: textColor.withOpacity(0.7),
        ),
        items: items
            .map((item) => DropdownMenuItem(
                  value: item,
                  child: commonText(item, color: textColor),
                ))
            .toList(),
        onChanged: onChanged,
      ),
    ),
  );
}


