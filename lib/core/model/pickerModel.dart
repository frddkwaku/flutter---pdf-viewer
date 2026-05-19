class FilePickerState {
  final String? filename;
  final String? filepath;
  final bool isLoading;
  final String? error;
  final List<dynamic> chapters;

  FilePickerState({
    this.error,
    this.filename,
    this.filepath,
    this.isLoading = false,
    this.chapters = const [],
  });

  factory FilePickerState.initial() => FilePickerState();

  FilePickerState copyWith({
    String? filename,
    String? filepath,
    bool? isLoading,
    String? error,
    List<dynamic>? chapters,
  }) {
    return FilePickerState(
      filename: filename ?? this.filename,
      filepath: filepath ?? this.filepath,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      chapters: chapters ?? this.chapters,
    );
  }
}
