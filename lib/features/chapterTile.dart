import 'package:flutter/material.dart';
import 'package:pdfrx/pdfrx.dart';

class ChapterTile extends StatelessWidget {
  final PdfOutlineNode outline; // The correct type in pdfrx
  final Function(int) onPageTap;

  const ChapterTile({
    super.key,
    required this.outline,
    required this.onPageTap,
  });

  @override
  Widget build(BuildContext context) {
    // Check for children using the correct property name
    final hasChildren = outline.children.isNotEmpty;

    if (!hasChildren) {
      return ListTile(
        title: Text(
          outline.title,
          style: const TextStyle(color: Colors.white70, fontSize: 14),
        ),
        leading: const Icon(
          Icons.label_important_outline,
          size: 18,
          color: Colors.blueGrey,
        ),
        onTap: () {
          // pdfrx uses dest.pageNumber to get the target page
          if (outline.dest?.pageNumber != null) {
            onPageTap(outline.dest!.pageNumber);
          }
        },
      );
    }

    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        iconColor: Colors.white,
        collapsedIconColor: Colors.white54,
        title: Text(
          outline.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        childrenPadding: const EdgeInsets.only(left: 16.0),
        children: outline.children.map((subOutline) {
          // Recursive call for nested chapters
          return ChapterTile(outline: subOutline, onPageTap: onPageTap);
        }).toList(),
      ),
    );
  }
}
