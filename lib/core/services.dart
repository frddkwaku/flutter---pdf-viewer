import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf_viewer/core/model/pickerModel.dart';
import 'package:pdf_viewer/core/provider/providers.dart';
import 'package:pdfrx/pdfrx.dart';

final themeServiceProvider = Provider<ThemeService>((ref) {
  return ThemeService(ref);
});

class ThemeService {
  final Ref ref;

  ThemeService(this.ref);

  void toggleTheme() {
    ref.read(themeProvider.notifier).state = !ref.read(themeProvider);
  }

  bool get isDarkMode => ref.read(themeProvider);
}

class FilePickerNotifier extends Notifier<FilePickerState> {
  @override
  FilePickerState build() {
    return FilePickerState(isLoading: false);
  }

  Future<void> pickFile() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final String filePath = result.files.single.path!;
        final document = await PdfDocument.openFile(filePath);
        final List<PdfOutlineNode> extractedChapters = await document
            .loadOutline();
        state = state.copyWith(
          filename: result.files.single.name,
          filepath: result.files.single.path,
          chapters: extractedChapters,
          isLoading: false,
        );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      handleError(e.toString());
    }
  }

  Future<void> clearFile() async {
    state = FilePickerState.initial();
  }

  void handleError(String message) {
    state = state.copyWith(error: "Something is wrong: $message");
  }
}
