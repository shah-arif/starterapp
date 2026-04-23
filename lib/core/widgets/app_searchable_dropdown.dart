import 'package:flutter/material.dart';
import 'package:starterapp/core/constants/app_constants.dart';
import 'package:starterapp/core/theme/app_colors.dart';
import 'package:starterapp/core/theme/app_text_styles.dart';

/// Option model for the searchable dropdown
class AppDropdownOption<T> {
  final T value;
  final String label;
  final String? subtitle;
  final Widget? leading;
  final bool enabled;

  const AppDropdownOption({
    required this.value,
    required this.label,
    this.subtitle,
    this.leading,
    this.enabled = true,
  });
}

/// Single-select searchable dropdown
class AppSearchableDropdown<T> extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? searchHint;
  final String? errorText;
  final String? helperText;
  final AppDropdownOption<T>? value;
  final List<AppDropdownOption<T>> options;
  final ValueChanged<AppDropdownOption<T>?>? onChanged;
  final bool enabled;
  final bool clearable;
  final Widget? prefixIcon;
  final String? noResultsText;
  final bool required;

  const AppSearchableDropdown({
    super.key,
    this.label,
    this.hint,
    this.searchHint,
    this.errorText,
    this.helperText,
    this.value,
    required this.options,
    this.onChanged,
    this.enabled = true,
    this.clearable = true,
    this.prefixIcon,
    this.noResultsText,
    this.required = false,
  });

  @override
  State<AppSearchableDropdown<T>> createState() => _AppSearchableDropdownState<T>();
}

class _AppSearchableDropdownState<T> extends State<AppSearchableDropdown<T>>
    with SingleTickerProviderStateMixin {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
    _scaleAnim = Tween<double>(begin: 0.95, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() {
    _closeDropdown();
    _animController.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    if (!widget.enabled) return;
    _isOpen ? _closeDropdown() : _openDropdown();
  }

  void _openDropdown() {
    _overlayEntry = _buildOverlay();
    Overlay.of(context).insert(_overlayEntry!);
    _animController.forward();
    setState(() => _isOpen = true);
  }

  void _closeDropdown() {
    if (_overlayEntry == null) return;
    _animController.reverse().then((_) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
    if (mounted) setState(() => _isOpen = false);
  }

  void _select(AppDropdownOption<T> option) {
    widget.onChanged?.call(option);
    _closeDropdown();
  }

  void _clear() {
    widget.onChanged?.call(null);
    _closeDropdown();
  }

  OverlayEntry _buildOverlay() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final screenHeight = MediaQuery.of(context).size.height;
    final offset = renderBox.localToGlobal(Offset.zero);
    final spaceBelow = screenHeight - offset.dy - size.height;
    final showAbove = spaceBelow < 280 && offset.dy > 280;

    return OverlayEntry(
      builder: (_) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _closeDropdown,
        child: SizedBox.expand(
          child: Stack(
            children: [
              CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: showAbove
                    ? Offset(0, -(size.height + 4))
                    : Offset(0, size.height + 4),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: ScaleTransition(
                      scale: _scaleAnim,
                      alignment: showAbove ? Alignment.bottomCenter : Alignment.topCenter,
                      child: _DropdownOverlay<T>(
                        options: widget.options,
                        selectedValue: widget.value,
                        width: size.width,
                        searchHint: widget.searchHint ?? 'Search...',
                        noResultsText: widget.noResultsText ?? 'No results found',
                        onSelect: _select,
                        onClear: widget.clearable && widget.value != null ? _clear : null,
                        showAbove: showAbove,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasError = widget.errorText != null;
    final hasValue = widget.value != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        // Label
        if (widget.label != null) ...[
          RichText(
            text: TextSpan(
              text: widget.label,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w500,
                color: isDark ? AppColors.grey300 : AppColors.grey700,
              ),
              children: widget.required
                  ? [
                      const TextSpan(
                        text: ' *',
                        style: TextStyle(color: AppColors.error),
                      )
                    ]
                  : null,
            ),
          ),
          const SizedBox(height: 6),
        ],

        // Trigger field
        CompositedTransformTarget(
          link: _layerLink,
          child: GestureDetector(
            onTap: _toggleDropdown,
            child: AnimatedContainer(
              duration: AppConstants.animationShort,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                color: !widget.enabled
                    ? (isDark ? AppColors.grey800 : AppColors.grey100)
                    : (isDark ? AppColors.grey900 : AppColors.grey50),
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                border: Border.all(
                  color: hasError
                      ? AppColors.error
                      : _isOpen
                          ? AppColors.primary
                          : Colors.transparent,
                  width: _isOpen ? 2 : 1,
                ),
                boxShadow: _isOpen
                    ? [
                        BoxShadow(
                          color: AppColors.primary.withOpacity(0.12),
                          blurRadius: 0,
                          spreadRadius: 3,
                        )
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  // Prefix icon
                  if (widget.prefixIcon != null) ...[
                    widget.prefixIcon!,
                    const SizedBox(width: 10),
                  ],

                  // Selected value or placeholder
                  Expanded(
                    child: hasValue
                        ? Row(
                            children: [
                              if (widget.value!.leading != null) ...[
                                SizedBox(
                                  width: 22,
                                  height: 22,
                                  child: widget.value!.leading!,
                                ),
                                const SizedBox(width: 8),
                              ],
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      widget.value!.label,
                                      style: AppTextStyles.bodyMedium.copyWith(
                                        fontWeight: FontWeight.w500,
                                        color: isDark ? AppColors.white : AppColors.grey900,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    if (widget.value!.subtitle != null)
                                      Text(
                                        widget.value!.subtitle!,
                                        style: AppTextStyles.caption.copyWith(color: AppColors.grey500),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          )
                        : Text(
                            widget.hint ?? 'Select an option',
                            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey400),
                          ),
                  ),

                  const SizedBox(width: 8),

                  // Clear button
                  if (widget.clearable && hasValue && widget.enabled)
                    GestureDetector(
                      onTap: _clear,
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          color: AppColors.grey300,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.close_rounded, size: 12, color: AppColors.grey600),
                      ),
                    ),

                  if (widget.clearable && hasValue && widget.enabled) const SizedBox(width: 6),

                  // Arrow icon
                  AnimatedRotation(
                    turns: _isOpen ? 0.5 : 0,
                    duration: AppConstants.animationShort,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: _isOpen ? AppColors.primary : AppColors.grey400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Error / helper text
        if (hasError || widget.helperText != null) ...[
          const SizedBox(height: 4),
          Text(
            hasError ? widget.errorText! : widget.helperText!,
            style: AppTextStyles.caption.copyWith(
              color: hasError ? AppColors.error : AppColors.grey500,
            ),
          ),
        ],
      ],
    );
  }
}

/// The floating overlay content
class _DropdownOverlay<T> extends StatefulWidget {
  final List<AppDropdownOption<T>> options;
  final AppDropdownOption<T>? selectedValue;
  final double width;
  final String searchHint;
  final String noResultsText;
  final ValueChanged<AppDropdownOption<T>> onSelect;
  final VoidCallback? onClear;
  final bool showAbove;

  const _DropdownOverlay({
    super.key,
    required this.options,
    required this.selectedValue,
    required this.width,
    required this.searchHint,
    required this.noResultsText,
    required this.onSelect,
    this.onClear,
    required this.showAbove,
  });

  @override
  State<_DropdownOverlay<T>> createState() => _DropdownOverlayState<T>();
}

class _DropdownOverlayState<T> extends State<_DropdownOverlay<T>> {
  final TextEditingController _searchController = TextEditingController();
  late List<AppDropdownOption<T>> _filtered;

  @override
  void initState() {
    super.initState();
    _filtered = widget.options;
    _searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearch() {
    final query = _searchController.text.toLowerCase().trim();
    setState(() {
      _filtered = query.isEmpty
          ? widget.options
          : widget.options
              .where((o) =>
                  o.label.toLowerCase().contains(query) ||
                  (o.subtitle?.toLowerCase().contains(query) ?? false))
              .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      shadowColor: AppColors.black.withOpacity(0.15),
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      color: AppColors.white,
      child: Container(
        width: widget.width,
        constraints: const BoxConstraints(maxHeight: 320),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          border: Border.all(color: AppColors.grey200),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Search input
              Padding(
                padding: const EdgeInsets.all(10),
                child: TextField(
                  controller: _searchController,
                  autofocus: true,
                  style: AppTextStyles.bodyMedium,
                  decoration: InputDecoration(
                    hintText: widget.searchHint,
                    hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey400),
                    prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.grey400),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded, size: 16, color: AppColors.grey400),
                            onPressed: () => _searchController.clear(),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(maxWidth: 32),
                          )
                        : null,
                    filled: true,
                    fillColor: AppColors.grey50,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                      borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                    ),
                    isDense: true,
                  ),
                ),
              ),

              const Divider(height: 1, color: AppColors.grey100),

              // Options list
              Flexible(
                child: _filtered.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.search_off_rounded, size: 32, color: AppColors.grey300),
                            const SizedBox(height: 8),
                            Text(
                              widget.noResultsText,
                              style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey400),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        shrinkWrap: true,
                        itemCount: _filtered.length,
                        itemBuilder: (_, i) {
                          final option = _filtered[i];
                          final isSelected = widget.selectedValue?.value == option.value;

                          return _DropdownOptionTile(
                            option: option,
                            isSelected: isSelected,
                            onTap: option.enabled ? () => widget.onSelect(option) : null,
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DropdownOptionTile<T> extends StatelessWidget {
  final AppDropdownOption<T> option;
  final bool isSelected;
  final VoidCallback? onTap;

  const _DropdownOptionTile({
    super.key,
    required this.option,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.animationShort,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        color: isSelected ? AppColors.primary.withOpacity(0.08) : Colors.transparent,
        child: Row(
          children: [
            // Leading
            if (option.leading != null) ...[
              SizedBox(width: 28, height: 28, child: option.leading!),
              const SizedBox(width: 10),
            ],

            // Label + subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.label,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      color: option.enabled
                          ? (isSelected ? AppColors.primary : AppColors.grey900)
                          : AppColors.grey400,
                    ),
                  ),
                  if (option.subtitle != null)
                    Text(
                      option.subtitle!,
                      style: AppTextStyles.caption.copyWith(
                        color: option.enabled ? AppColors.grey500 : AppColors.grey300,
                      ),
                    ),
                ],
              ),
            ),

            // Check mark
            if (isSelected)
              const Icon(Icons.check_rounded, size: 18, color: AppColors.primary),

            // Disabled indicator
            if (!option.enabled && !isSelected)
              Text(
                'Unavailable',
                style: AppTextStyles.caption.copyWith(color: AppColors.grey400),
              ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// MULTI-SELECT VARIANT
// ─────────────────────────────────────────────────────────────────────────────

/// Multi-select searchable dropdown with tag chips
class AppMultiSelectDropdown<T> extends StatefulWidget {
  final String? label;
  final String? hint;
  final String? searchHint;
  final String? errorText;
  final List<AppDropdownOption<T>> options;
  final List<AppDropdownOption<T>> selectedValues;
  final ValueChanged<List<AppDropdownOption<T>>>? onChanged;
  final bool enabled;
  final int? maxSelections;
  final bool required;

  const AppMultiSelectDropdown({
    super.key,
    this.label,
    this.hint,
    this.searchHint,
    this.errorText,
    required this.options,
    this.selectedValues = const [],
    this.onChanged,
    this.enabled = true,
    this.maxSelections,
    this.required = false,
  });

  @override
  State<AppMultiSelectDropdown<T>> createState() => _AppMultiSelectDropdownState<T>();
}

class _AppMultiSelectDropdownState<T> extends State<AppMultiSelectDropdown<T>>
    with SingleTickerProviderStateMixin {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;
  late AnimationController _animController;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(vsync: this, duration: const Duration(milliseconds: 180));
    _fadeAnim = CurvedAnimation(parent: _animController, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _closeDropdown();
    _animController.dispose();
    super.dispose();
  }

  bool _isSelected(AppDropdownOption<T> option) =>
      widget.selectedValues.any((s) => s.value == option.value);

  void _toggle(AppDropdownOption<T> option) {
    final newList = List<AppDropdownOption<T>>.from(widget.selectedValues);
    if (_isSelected(option)) {
      newList.removeWhere((s) => s.value == option.value);
    } else {
      if (widget.maxSelections != null && newList.length >= widget.maxSelections!) return;
      newList.add(option);
    }
    widget.onChanged?.call(newList);
    if (mounted) setState(() {});
    _overlayEntry?.markNeedsBuild();
  }

  void _remove(AppDropdownOption<T> option) {
    final newList = widget.selectedValues.where((s) => s.value != option.value).toList();
    widget.onChanged?.call(newList);
  }

  void _toggleDropdown() {
    if (!widget.enabled) return;
    _isOpen ? _closeDropdown() : _openDropdown();
  }

  void _openDropdown() {
    _overlayEntry = _buildOverlay();
    Overlay.of(context).insert(_overlayEntry!);
    _animController.forward();
    setState(() => _isOpen = true);
  }

  void _closeDropdown() {
    if (_overlayEntry == null) return;
    _animController.reverse().then((_) {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
    if (mounted) setState(() => _isOpen = false);
  }

  OverlayEntry _buildOverlay() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    return OverlayEntry(
      builder: (_) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _closeDropdown,
        child: SizedBox.expand(
          child: Stack(
            children: [
              CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, size.height + 4),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: _MultiSelectOverlay<T>(
                      options: widget.options,
                      width: size.width,
                      searchHint: widget.searchHint ?? 'Search...',
                      isSelected: _isSelected,
                      onToggle: _toggle,
                      maxSelections: widget.maxSelections,
                      selectedCount: widget.selectedValues.length,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasError = widget.errorText != null;
    final isEmpty = widget.selectedValues.isEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          RichText(
            text: TextSpan(
              text: widget.label,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w500,
                color: AppColors.grey700,
              ),
              children: widget.required
                  ? [const TextSpan(text: ' *', style: TextStyle(color: AppColors.error))]
                  : null,
            ),
          ),
          const SizedBox(height: 6),
        ],

        CompositedTransformTarget(
          link: _layerLink,
          child: GestureDetector(
            onTap: _toggleDropdown,
            child: AnimatedContainer(
              duration: AppConstants.animationShort,
              padding: isEmpty
                  ? const EdgeInsets.symmetric(horizontal: 14, vertical: 14)
                  : const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.grey50,
                borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                border: Border.all(
                  color: hasError
                      ? AppColors.error
                      : _isOpen
                          ? AppColors.primary
                          : Colors.transparent,
                  width: _isOpen ? 2 : 1,
                ),
                boxShadow: _isOpen
                    ? [BoxShadow(color: AppColors.primary.withOpacity(0.12), blurRadius: 0, spreadRadius: 3)]
                    : null,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: isEmpty
                        ? Text(
                            widget.hint ?? 'Select options',
                            style: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey400),
                          )
                        : Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: widget.selectedValues.map((option) {
                              return _SelectionChip(
                                label: option.label,
                                onRemove: widget.enabled ? () => _remove(option) : null,
                              );
                            }).toList(),
                          ),
                  ),
                  const SizedBox(width: 8),
                  AnimatedRotation(
                    turns: _isOpen ? 0.5 : 0,
                    duration: AppConstants.animationShort,
                    child: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      size: 20,
                      color: _isOpen ? AppColors.primary : AppColors.grey400,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        if (hasError || widget.maxSelections != null) ...[
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (hasError)
                Text(widget.errorText!, style: AppTextStyles.caption.copyWith(color: AppColors.error)),
              if (widget.maxSelections != null)
                Text(
                  '${widget.selectedValues.length}/${widget.maxSelections}',
                  style: AppTextStyles.caption.copyWith(color: AppColors.grey500),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _SelectionChip extends StatelessWidget {
  final String label;
  final VoidCallback? onRemove;

  const _SelectionChip({required this.label, this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (onRemove != null) ...[
            const SizedBox(width: 4),
            GestureDetector(
              onTap: onRemove,
              child: const Icon(Icons.close_rounded, size: 14, color: AppColors.primary),
            ),
          ],
        ],
      ),
    );
  }
}

class _MultiSelectOverlay<T> extends StatefulWidget {
  final List<AppDropdownOption<T>> options;
  final double width;
  final String searchHint;
  final bool Function(AppDropdownOption<T>) isSelected;
  final ValueChanged<AppDropdownOption<T>> onToggle;
  final int? maxSelections;
  final int selectedCount;

  const _MultiSelectOverlay({
    super.key,
    required this.options,
    required this.width,
    required this.searchHint,
    required this.isSelected,
    required this.onToggle,
    this.maxSelections,
    required this.selectedCount,
  });

  @override
  State<_MultiSelectOverlay<T>> createState() => _MultiSelectOverlayState<T>();
}

class _MultiSelectOverlayState<T> extends State<_MultiSelectOverlay<T>> {
  final TextEditingController _search = TextEditingController();
  late List<AppDropdownOption<T>> _filtered;

  @override
  void initState() {
    super.initState();
    _filtered = widget.options;
    _search.addListener(() {
      final q = _search.text.toLowerCase();
      setState(() {
        _filtered = q.isEmpty
            ? widget.options
            : widget.options.where((o) => o.label.toLowerCase().contains(q)).toList();
      });
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool get _maxReached =>
      widget.maxSelections != null && widget.selectedCount >= widget.maxSelections!;

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      shadowColor: AppColors.black.withOpacity(0.15),
      borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
      color: AppColors.white,
      child: Container(
        width: widget.width,
        constraints: const BoxConstraints(maxHeight: 340),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          border: Border.all(color: AppColors.grey200),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Search + count header
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 6),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _search,
                        autofocus: true,
                        style: AppTextStyles.bodyMedium,
                        decoration: InputDecoration(
                          hintText: widget.searchHint,
                          hintStyle: AppTextStyles.bodyMedium.copyWith(color: AppColors.grey400),
                          prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.grey400),
                          filled: true,
                          fillColor: AppColors.grey50,
                          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
                            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
                          ),
                          isDense: true,
                        ),
                      ),
                    ),
                    if (widget.maxSelections != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: _maxReached
                              ? AppColors.warning.withOpacity(0.1)
                              : AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(AppConstants.radiusSmall),
                        ),
                        child: Text(
                          '${widget.selectedCount}/${widget.maxSelections}',
                          style: AppTextStyles.caption.copyWith(
                            fontWeight: FontWeight.w600,
                            color: _maxReached ? AppColors.warning : AppColors.primary,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const Divider(height: 1, color: AppColors.grey100),

              Flexible(
                child: _filtered.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.search_off_rounded, size: 28, color: AppColors.grey300),
                            const SizedBox(height: 6),
                            Text('No results found',
                                style: AppTextStyles.bodySmall.copyWith(color: AppColors.grey400)),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        shrinkWrap: true,
                        itemCount: _filtered.length,
                        itemBuilder: (_, i) {
                          final option = _filtered[i];
                          final isSelected = widget.isSelected(option);
                          final isDisabled =
                              !option.enabled || (!isSelected && _maxReached);

                          return InkWell(
                            onTap: isDisabled ? null : () {
                              widget.onToggle(option);
                              setState(() {});
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                              color: isSelected ? AppColors.primary.withOpacity(0.06) : Colors.transparent,
                              child: Row(
                                children: [
                                  AnimatedContainer(
                                    duration: AppConstants.animationShort,
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      color: isSelected ? AppColors.primary : Colors.transparent,
                                      borderRadius: BorderRadius.circular(4),
                                      border: Border.all(
                                        color: isSelected
                                            ? AppColors.primary
                                            : isDisabled
                                                ? AppColors.grey300
                                                : AppColors.grey400,
                                        width: 2,
                                      ),
                                    ),
                                    child: isSelected
                                        ? const Icon(Icons.check_rounded, size: 13, color: AppColors.white)
                                        : null,
                                  ),
                                  const SizedBox(width: 10),
                                  if (option.leading != null) ...[
                                    SizedBox(width: 24, height: 24, child: option.leading!),
                                    const SizedBox(width: 8),
                                  ],
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          option.label,
                                          style: AppTextStyles.bodyMedium.copyWith(
                                            color: isDisabled
                                                ? AppColors.grey400
                                                : isSelected
                                                    ? AppColors.primary
                                                    : AppColors.grey900,
                                            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                                          ),
                                        ),
                                        if (option.subtitle != null)
                                          Text(
                                            option.subtitle!,
                                            style: AppTextStyles.caption.copyWith(
                                              color: isDisabled ? AppColors.grey300 : AppColors.grey500,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
