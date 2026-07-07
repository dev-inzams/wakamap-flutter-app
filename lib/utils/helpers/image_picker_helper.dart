import 'dart:developer' as dev;
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart' as image_picker;
import 'package:path_provider/path_provider.dart';
import 'package:waka/utils/api_repo.dart';
import 'package:waka/utils/constants/constants.dart';
import 'package:waka/utils/helpers/api_helper.dart';
import 'package:waka/utils/helpers/helper.dart';

Uint8List? _compressAndResizeImagePayload(Map<String, dynamic> payload) {
  try {
    final inputBytes = payload['bytes'] as Uint8List?;
    final qualityAsPercentage = payload['quality'] as int? ?? 76;
    final maxLongEdge = payload['max_long_edge'] as int? ?? 1600;

    if (inputBytes == null || inputBytes.isEmpty) {
      return null;
    }

    final decodedImage = img.decodeImage(inputBytes);
    if (decodedImage == null) {
      return null;
    }

    final orientedImage = img.bakeOrientation(decodedImage);
    final longestEdge = orientedImage.width > orientedImage.height
        ? orientedImage.width
        : orientedImage.height;

    final imageForUpload = longestEdge > maxLongEdge
        ? img.copyResize(
            orientedImage,
            width: orientedImage.width >= orientedImage.height
                ? maxLongEdge
                : null,
            height:
                orientedImage.height > orientedImage.width ? maxLongEdge : null,
          )
        : orientedImage;

    return Uint8List.fromList(
      img.encodeJpg(
        imageForUpload,
        quality: qualityAsPercentage,
      ),
    );
  } catch (_) {
    return null;
  }
}

class ImagePickerHelper {
  static Future<List<image_picker.XFile>?> getPhoneImages() async {
    image_picker.ImagePicker imagePicker = image_picker.ImagePicker();
    try {
      final selectedImages = await imagePicker.pickMultiImage();
      dev.log(selectedImages.toString());
      return selectedImages;
    } on PlatformException catch (e) {
      if (e.code == 'storage_access_denied') {
        dev.log(e.toString());
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<image_picker.XFile?> getPhoneImage() async {
    image_picker.ImagePicker imagePicker = image_picker.ImagePicker();
    try {
      final image_picker.XFile? selectedImage = await imagePicker.pickImage(
        source: image_picker.ImageSource.gallery,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 82,
      );
      dev.log(selectedImage.toString());
      return selectedImage;
    } on PlatformException catch (e) {
      if (e.code == 'storage_access_denied') {
        dev.log(e.toString());
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<image_picker.XFile?> getCameraImage() async {
    image_picker.ImagePicker imagePicker = image_picker.ImagePicker();
    try {
      final image_picker.XFile? selectedImage = await imagePicker.pickImage(
        source: image_picker.ImageSource.camera,
        preferredCameraDevice: image_picker.CameraDevice.rear,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 82,
      );
      dev.log(selectedImage.toString());
      return selectedImage;
    } on PlatformException catch (e) {
      if (e.code == 'camera_access_denied' ||
          e.code == 'camera_access_restricted') {
        dev.log(e.toString());
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<Uint8List?> getCorrectRotatedImageBytes(
    image_picker.XFile image,
  ) async {
    try {
      final selectedImageBytesBefore = (await image.readAsBytes());
      img.Image? capturedImage = img.decodeImage(selectedImageBytesBefore);
      if (capturedImage == null) return null;
      dev.log(
        'Image byte size before: ${selectedImageBytesBefore.lengthInBytes}',
      );
      final resizedImage = capturedImage;
      final img.Image orientedImage = img.bakeOrientation(resizedImage);
      final selectedImageBytes =
          Uint8List.fromList(img.encodeJpg(orientedImage, quality: 80));
      dev.log('Image byte size after: ${selectedImageBytes.lengthInBytes}');
      return selectedImageBytes;
    } catch (e) {
      return null;
    }
  }

  static Future<Uint8List?> convertImageToJPG(
    image_picker.XFile image, {
    int qualityAsPercentage = 80,
  }) async {
    try {
      final selectedImageBytesBefore = await image.readAsBytes();
      final img.Image? capturedImage =
          img.decodeImage(selectedImageBytesBefore);
      if (capturedImage == null) return null;
      dev.log(
        'Image size before: ${selectedImageBytesBefore.lengthInBytes} bytes',
      );
      final resizedJPGImage =
          img.encodeJpg(capturedImage, quality: qualityAsPercentage);
      capturedImage;
      dev.log('Image byte size after: ${resizedJPGImage.lengthInBytes}');
      return resizedJPGImage;
    } catch (e) {
      return null;
    }
  }

  static Future<List<Uint8List?>> getProcessedImages(
    List<image_picker.XFile> pickedImages,
  ) async {
    final List<Uint8List?> processedImages = await Future.wait(
      pickedImages.map((pickedImage) async {
        // return await getCorrectRotatedImageBytesFromXFile(pickedImage);
        return await convertImageToJPG(pickedImage);
      }).toList(),
    );
    // final List<Uint8List> filteredProcessedImages = processedImages.whereNotNull().toList();
    // return filteredProcessedImages;
    return processedImages;
  }

  static Future<Uint8List?> getProcessedImage(
    image_picker.XFile pickedImage,
  ) async {
    try {
      final rawBytes = await pickedImage.readAsBytes();
      final processedImage = await compute(
        _compressAndResizeImagePayload,
        {
          'bytes': rawBytes,
          'quality': 76,
          'max_long_edge': 1600,
        },
      );

      if (processedImage == null || processedImage.isEmpty) {
        return rawBytes;
      }

      dev.log('Image size before: ${rawBytes.lengthInBytes} bytes');
      dev.log('Image size after: ${processedImage.lengthInBytes} bytes');

      return processedImage;
    } catch (_) {
      return await pickedImage.readAsBytes();
    }
  }

  static Future<Uint8List?> getCorrectRotatedImageBytesFromXFile(
    image_picker.XFile image,
  ) async {
    final imageBytes = await compute(getCorrectRotatedImageBytes, image);
    if (imageBytes == null) return null;
    return imageBytes;
  }

  static Future<String> pickThenUploadImage({required String fileName}) async {
    final pickedImage = await getPhoneImage();
    if (pickedImage == null) {
      return '';
    }
    final processedImageBytes =
        await getProcessedImage(pickedImage) ?? await pickedImage.readAsBytes();
    final tempFile = await getTempFileFromImageBytes(processedImageBytes);
    FormData requestBody = FormData({
      'file': MultipartFile(
        tempFile,
        filename: '$fileName.jpg',
        contentType: AppConstants.jpgFileContentType,
      ),
      'file_name': fileName,
    });
    final response = await APIRepo.uploadSingleImage(requestBody: requestBody);
    await deleteTempFile(tempFile);
    if (response?.error ?? true) {
      final shouldRetry = await APIHelper.onError(
        apiResponse: response,
      );
      if (shouldRetry) {
        return await pickThenUploadImage(fileName: fileName);
      }
      return '';
    }
    return response!.data.data;
  }

  static Future<File> getTempFileFromImageBytes(Uint8List imageBytes) async {
    final tempDir = await getTemporaryDirectory();
    File file = await File(
      '${tempDir.path}/${AppHelper.getRandom6DigitGeneratedNumber()}.jpg',
    ).create();
    return file.writeAsBytes(imageBytes);
  }

  static Future<void> deleteTempFile(File tempFile) async {
    try {
      tempFile.delete();
    } catch (e) {
      dev.log(e.toString());
    }
  }
}
