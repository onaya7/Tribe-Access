import 'package:flutter/material.dart';

class CustomDropdown<T> extends StatefulWidget {
  const CustomDropdown({
    required this.items,
    required this.onChanged,
    super.key,
    this.value,
    this.hint,
    this.searchEnabled = false,
    this.searchHint = 'Search...',
    this.maxHeight = 300.0,
    this.itemBuilder,
    this.isExpanded = true,
    this.dropdownColor,
    this.borderRadius = 12.0,
    this.elevation = 8.0,
    this.animationDuration = const Duration(milliseconds: 300),
    this.noItemsFoundText = 'No items found',
    this.prefixIcon,
    this.suffixIcon,
    this.useOverlay = false,
  });

  /// List of items to display in dropdown
  final List<T> items;

  /// Current selected value
  final T? value;

  /// Callback when item is selected
  final ValueChanged<T?> onChanged;

  /// Hint text when no item is selected
  final String? hint;

  /// Enable search functionality
  final bool searchEnabled;

  /// Search field hint text
  final String searchHint;

  /// Maximum height of dropdown
  final double maxHeight;

  /// Custom item builder
  final Widget Function(BuildContext context, T item)? itemBuilder;

  /// Whether dropdown should expand to fill width
  final bool isExpanded;

  /// Background color of dropdown
  final Color? dropdownColor;

  /// Border radius of dropdown
  final double borderRadius;

  /// Elevation of dropdown
  final double elevation;

  /// Animation duration
  final Duration animationDuration;

  /// Text shown when no items found
  final String noItemsFoundText;

  /// Prefix icon for the dropdown button
  final Widget? prefixIcon;

  /// Suffix icon for the dropdown button
  final Widget? suffixIcon;

  /// Whether to use overlay (floating) or inline dropdown
  final bool useOverlay;

  @override
  State<CustomDropdown<T>> createState() => _CustomDropdownState<T>();
}

class _CustomDropdownState<T> extends State<CustomDropdown<T>> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _heightAnimation;
  late Animation<double> _opacityAnimation;
  late Animation<double> _rotationAnimation;
  late TextEditingController _searchController;
  FocusNode? _searchFocusNode;

  bool _isOpen = false;
  List<T> _filteredItems = [];
  final GlobalKey _dropdownKey = GlobalKey();
  OverlayEntry? _overlayEntry;

  // For tracking scroll position
  ScrollPosition? _scrollPosition;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(duration: widget.animationDuration, vsync: this);

    _heightAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));

    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0, 0.8, curve: Curves.easeInOut),
      ),
    );

    _rotationAnimation = Tween<double>(
      begin: 0,
      end: 0.5,
    ).animate(CurvedAnimation(parent: _animationController, curve: Curves.easeInOut));

    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();
    _filteredItems = List.from(widget.items);

    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _searchController.removeListener(_onSearchChanged);
    _searchFocusNode?.dispose();
    _scrollPosition?.removeListener(_updateDropdownPosition);

    // Safely clean up overlay without animations
    if (_isOpen && widget.useOverlay) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    }

    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredItems = widget.items.where((item) {
        return item.toString().toLowerCase().contains(query);
      }).toList();
    });

    // Rebuild the overlay if using overlay mode
    if (_isOpen && _overlayEntry != null && widget.useOverlay) {
      _overlayEntry!.markNeedsBuild();
    }
  }

  void _updateDropdownPosition() {
    if (_isOpen && _overlayEntry != null && widget.useOverlay) {
      _overlayEntry!.markNeedsBuild();
    }
  }

  void _toggleDropdown() {
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    if (_isOpen) return;

    setState(() {
      _isOpen = true;
      _filteredItems = List.from(widget.items);
      if (widget.searchEnabled) {
        _searchController.clear();
      }
    });

    // Only use overlay and scroll tracking when in overlay mode
    if (widget.useOverlay) {
      // Find and listen to scroll position
      _scrollPosition = Scrollable.maybeOf(context)?.position;
      _scrollPosition?.addListener(_updateDropdownPosition);

      _overlayEntry = _createOverlayEntry();
      Overlay.of(context).insert(_overlayEntry!);
    }

    _animationController.forward();

    // Auto-focus search field when dropdown opens
    if (widget.searchEnabled) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _searchFocusNode?.requestFocus();
      });
    }
  }

  void _closeDropdown() {
    if (!_isOpen || !mounted) return;

    // Only needed for overlay mode
    if (widget.useOverlay) {
      // Remove scroll listener
      _scrollPosition?.removeListener(_updateDropdownPosition);
      _scrollPosition = null;
    }

    // Check if animation controller is still active before reversing
    if (_animationController.isAnimating || _animationController.status != AnimationStatus.dismissed) {
      _animationController.reverse().then((_) {
        if (!mounted) return;

        if (widget.useOverlay) {
          _overlayEntry?.remove();
          _overlayEntry = null;
        }

        setState(() {
          _isOpen = false;
        });
      });
    } else {
      // If animation controller is already at beginning, just clean up
      if (widget.useOverlay) {
        _overlayEntry?.remove();
        _overlayEntry = null;
      }

      setState(() {
        _isOpen = false;
      });
    }
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) {
        // Get current position each time the overlay rebuilds
        final renderBox = _dropdownKey.currentContext?.findRenderObject() as RenderBox?;
        if (renderBox == null) return const SizedBox.shrink();

        final size = renderBox.size;
        final offset = renderBox.localToGlobal(Offset.zero);

        return GestureDetector(
          onTap: _closeDropdown,
          behavior: HitTestBehavior.translucent,
          child: SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            child: Stack(
              children: [
                Positioned(
                  left: offset.dx,
                  top: offset.dy + size.height + 4,
                  width: size.width,
                  child: GestureDetector(
                    onTap: () {},
                    child: Material(color: Colors.transparent, child: _buildDropdownContainer()),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDropdownContainer() {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.scale(
          scale: _heightAnimation.value,
          alignment: Alignment.topCenter,
          child: Opacity(
            opacity: _opacityAnimation.value,
            child: Container(
              constraints: BoxConstraints(maxHeight: widget.maxHeight),
              decoration: BoxDecoration(
                color: widget.dropdownColor ?? Colors.white,
                borderRadius: BorderRadius.circular(widget.borderRadius),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: widget.elevation,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.searchEnabled) _buildSearchField(),
                  Flexible(child: _filteredItems.isEmpty ? _buildNoItemsFound() : _buildItemsList()),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchField() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.withValues(alpha: 0.2))),
      ),
      child: TextField(
        controller: _searchController,
        focusNode: _searchFocusNode,
        autofocus: true,
        decoration: InputDecoration(
          hintText: widget.searchHint,
          prefixIcon: const Icon(Icons.search, size: 20),
          suffixIcon: _searchController.text.isNotEmpty
              ? GestureDetector(onTap: () => _searchController.clear(), child: const Icon(Icons.clear, size: 20))
              : null,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
          filled: true,
          fillColor: Colors.grey.withValues(alpha: 0.1),
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          isDense: true,
        ),
      ),
    );
  }

  Widget _buildNoItemsFound() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Text(
        widget.noItemsFoundText,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildItemsList() {
    return ListView.separated(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: _filteredItems.length,
      separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey.withValues(alpha: 0.2)),
      itemBuilder: (context, index) {
        final item = _filteredItems[index];
        final isSelected = widget.value == item;

        return InkWell(
          onTap: () {
            widget.onChanged(item);
            _closeDropdown();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? Theme.of(context).primaryColor.withValues(alpha: 0.1) : Colors.transparent,
            ),
            child: Row(
              children: [
                Expanded(
                  child:
                      widget.itemBuilder?.call(context, item) ??
                      Text(
                        item.toString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: isSelected ? Theme.of(context).primaryColor : Colors.black87,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                        ),
                      ),
                ),
                if (isSelected) Icon(Icons.check, size: 20, color: Theme.of(context).primaryColor),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GestureDetector(
          key: _dropdownKey,
          onTap: _toggleDropdown,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              border: Border.all(color: _isOpen ? Colors.green[300]! : Colors.grey.withValues(alpha: 0.3), width: 1.5),
              borderRadius: BorderRadius.circular(widget.borderRadius),
              color: Colors.white,
            ),
            child: Row(
              children: [
                if (widget.prefixIcon != null) ...[widget.prefixIcon!, const SizedBox(width: 12)],
                Expanded(
                  child: Text(
                    widget.value?.toString() ?? widget.hint ?? 'Select an item',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: widget.value != null ? Colors.black87 : Colors.grey[600],
                      fontWeight: widget.value != null ? FontWeight.w500 : FontWeight.normal,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                AnimatedBuilder(
                  animation: _rotationAnimation,
                  child: widget.suffixIcon ?? Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
                  builder: (context, child) {
                    return Transform.rotate(angle: _rotationAnimation.value * 3.14159, child: child);
                  },
                ),
              ],
            ),
          ),
        ),
        // Inline dropdown (non-overlay) appears here
        if (_isOpen && !widget.useOverlay)
          AnimatedContainer(
            duration: widget.animationDuration,
            curve: Curves.easeInOut,
            margin: const EdgeInsets.only(top: 4),
            height: _isOpen ? null : 0,
            child: _buildDropdownContainer(),
          ),
      ],
    );
  }
}
