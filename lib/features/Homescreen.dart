import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdf_viewer/core/provider/providers.dart';
import 'package:pdf_viewer/features/chapterTile.dart';
import 'package:pdfrx/pdfrx.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  late PdfViewerController pdfController;
  List<PdfOutlineNode>? _outline;
  bool _isLoadingOutline = false;
  String? _currentLoadedPath;
  final ScrollController myController = ScrollController();
  // final ScrollController pdfScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    pdfController = PdfViewerController();
  }

  Future<void> _loadOutline(String filePath) async {
    // Prevent duplicate loading if already loading
    if (_isLoadingOutline) return;

    setState(() {
      _isLoadingOutline = true;
    });

    try {
      final doc = await PdfDocument.openFile(filePath);

      // CORRECTION: In pdfrx, loadOutline() is an async method on the document
      final outline = await doc.loadOutline();

      setState(() {
        _outline = outline;
        _isLoadingOutline = false;
      });

      debugPrint('Found ${outline.length} outline items');
    } catch (e) {
      setState(() {
        _isLoadingOutline = false;
      });
      debugPrint('Error loading outline: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final fileState = ref.watch(filePickerProvider);

    // When file path changes, load the outline
    if (fileState.filepath != null &&
        fileState.filepath != _currentLoadedPath) {
      _currentLoadedPath = fileState.filepath; // Mark it as "handing"
      Future.microtask(() => _loadOutline(fileState.filepath!));
    }

    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 250,
            color: Colors.blueGrey[900],
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Chapters',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),

                // Show loading indicator or chapters
                Expanded(
                  child: _isLoadingOutline
                      ? const Center(
                          child: CircularProgressIndicator(color: Colors.white),
                        )
                      : _outline == null || _outline!.isEmpty
                      ? const Center(
                          child: Text(
                            'No chapters found\nin this PDF',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white54),
                          ),
                        )
                      : Scrollbar(
                          controller: myController,
                          thumbVisibility: true,
                          thickness: 8.0,
                          // radius: Radius.circular(8.0),
                          child: ListView.builder(
                            itemCount: _outline!.length,
                            itemBuilder: (context, index) {
                              return ChapterTile(
                                outline: _outline![index],
                                onPageTap: (pageNumber) {
                                  pdfController.goToPage(
                                    pageNumber: pageNumber,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                ),

                // const SidebarItem(icon: Icons.history, text: 'History'),
                const Spacer(),
                const Divider(),

                // Add file button
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: IconButton(
                    icon: const Icon(Icons.add, size: 40, color: Colors.white),
                    onPressed: () {
                      ref.read(filePickerProvider.notifier).pickFile();
                      // Clear outline when picking new file
                      setState(() {
                        _outline = null;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          const VerticalDivider(thickness: 2),

          // PDF Viewer area
          Expanded(
            child: Container(
              color: Colors.grey[100],
              child: SafeArea(
                child: Column(
                  children: [
                    if (fileState.isLoading) const LinearProgressIndicator(),

                    if (fileState.error != null)
                      Text(
                        fileState.error!,
                        style: const TextStyle(color: Colors.red),
                      ),

                    Expanded(
                      child: fileState.filepath != null
                          ? PdfViewer.file(
                              fileState.filepath!,
                              key: ValueKey(fileState.filepath),
                              controller: pdfController,
                              params: PdfViewerParams(
                                // Use this builder to inject the scrollbar into the viewer's stack
                                viewerOverlayBuilder: (context, size, handle) => [
                                  // PdfViewerScrollThumb is the specialized scrollbar widget in 2.x
                                  PdfViewerScrollThumb(
                                    controller: pdfController,
                                    orientation: ScrollbarOrientation.right,
                                    thumbSize: const Size(
                                      40,
                                      40,
                                    ), // Adjust size as needed
                                    thumbBuilder:
                                        (
                                          context,
                                          thumbSize,
                                          pageNumber,
                                          controller,
                                        ) {
                                          // This allows you to customize the look of the scroll thumb
                                          return Container(
                                            decoration: BoxDecoration(
                                              color: Colors.blueGrey
                                                  .withOpacity(0.8),
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                          );
                                        },
                                  ),
                                ],
                                // Remove enableTextSelection if it's causing errors
                                // Selection is now typically part of 'interactiveParams'
                                // or enabled by default in 2.x
                              ),
                            )
                          : const Center(child: Text("No file selected")),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
