import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_size.dart';

class CustomBottomSheet {
  const CustomBottomSheet._();

  /// Shows a customizable bottom sheet with optional title and any widget content
  ///
  /// [context] - The build context
  /// [child] - The widget content to display in the bottom sheet
  /// [title] - Optional title text (defaults to 'Options')
  /// [showTitle] - Whether to show the title (defaults to true)
  /// [isScrollable] - Whether the content should be scrollable (defaults to true)
  /// [maxHeight] - Maximum height as a fraction of screen height (defaults to 0.9)
  /// [showDragHandle] - Whether to show the drag handle (defaults to true)
  /// [backgroundColor] - Custom background color (defaults to theme color)
  /// [enableDrag] - Whether dragging is enabled (defaults to true)
  static void show(
    BuildContext context, {
    required Widget child,
    String title = 'Options',
    bool showTitle = true,
    bool isScrollable = true,
    double maxHeight = 0.9,
    bool showDragHandle = true,
    Color? backgroundColor,
    bool enableDrag = true,
  }) {
    showModalBottomSheet<ReusableBottomSheet>(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      enableDrag: enableDrag,
      barrierColor: Colors.white10,
      useRootNavigator: true,
      backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      builder: (BuildContext context) {
        return Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: ReusableBottomSheet(
            title: title,
            showTitle: showTitle,
            isScrollable: isScrollable,
            maxHeight: maxHeight,
            showDragHandle: showDragHandle,
            child: child,
          ),
        );
      },
    );
  }
}

class ReusableBottomSheet extends StatefulWidget {
  const ReusableBottomSheet({
    required this.child,
    super.key,
    this.title = 'Options',
    this.showTitle = true,
    this.showCloseBtn = false,
    this.isScrollable = true,
    this.maxHeight = 0.9,
    this.showDragHandle = true,
  });
  final Widget child;
  final String title;
  final bool showTitle;
  final bool showCloseBtn;
  final bool isScrollable;
  final double maxHeight;
  final bool showDragHandle;

  @override
  State<ReusableBottomSheet> createState() => _ReusableBottomSheetState();
}

class _ReusableBottomSheetState extends State<ReusableBottomSheet> {
  @override
  Widget build(BuildContext context) {
    final screenHeight = AppSizes.screenHeight(context);
    final maxSheetHeight = screenHeight * widget.maxHeight;

    return Container(
      constraints: BoxConstraints(maxHeight: maxSheetHeight),
      width: AppSizes.screenWidth(context),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          if (widget.showDragHandle) _buildDragHandle(),
    
          // Title section
          if (widget.showTitle) _buildTitleSection(),
    
          // Content
          Flexible(
            child: widget.isScrollable
                ? SingleChildScrollView(
                    padding: const EdgeInsets.only(left: 16, right: 16, bottom: 25),
                    child: widget.child,
                  )
                : Padding(padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16), child: widget.child),
          ),
        ],
      ),
    );
  }

  Widget _buildDragHandle() {
    return Container(
      margin: const EdgeInsets.only(top: 8, bottom: 8),
      width: 40,
      height: 4,
      decoration: BoxDecoration(color: Colors.grey[400], borderRadius: BorderRadius.circular(2)),
    );
  }

  Widget _buildTitleSection() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(left: 16, right: 16, top: widget.showDragHandle ? 8 : 20, bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(widget.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
          if (widget.showCloseBtn)
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              icon: const Icon(Icons.close),
              visualDensity: VisualDensity.compact,
            ),
        ],
      ),
    );
  }
}
