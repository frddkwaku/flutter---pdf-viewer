import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:pdf_viewer/core/model/pickerModel.dart';
import 'package:pdf_viewer/core/services.dart';

final themeProvider = StateProvider<bool>((ref) => false);

final isLoadingProvider = StateProvider<bool>((ref) => false);

final errorProvider = StateProvider<String?>((ref) => null);

final filePickerProvider =
    NotifierProvider<FilePickerNotifier, FilePickerState>(() {
      return FilePickerNotifier();
    });
