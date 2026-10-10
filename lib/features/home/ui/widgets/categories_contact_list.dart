import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_state.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/add_category_dialog.dart';

/// Segmented "All / <categories>" track with a trailing "+" to add a
/// category. Reports the selected category id (null = all) through
/// [onCategoryChanged].
class CategoriesContactList extends StatefulWidget {
  const CategoriesContactList({super.key, this.onCategoryChanged});

  final ValueChanged<int?>? onCategoryChanged;

  @override
  State<CategoriesContactList> createState() => _CategoriesContactListState();
}

class _CategoriesContactListState extends State<CategoriesContactList> {
  /// Selected category id; null means "All".
  int? _selectedId;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ContactCategoriesCubit>().getContactCategories();
    });
  }

  void _select(int? id) {
    if (id == _selectedId) return;
    setState(() => _selectedId = id);
    widget.onCategoryChanged?.call(id);
  }

  Future<void> _addCategory() async {
    final result = await showDialog(
      context: context,
      builder: (context) => const AddCategoryDialog(),
    );
    if (result == true && mounted) {
      context.read<ContactCategoriesCubit>().getContactCategories(
        isRefresh: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactCategoriesCubit, ContactCategoriesState>(
      builder: (context, state) {
        final tabs = <({int? id, String label})>[
          (id: null, label: context.tr.all),
          ...state.maybeWhen(
            loaded: (categories) => [
              for (final c in categories)
                if (c.name?.isNotEmpty ?? false) (id: c.id, label: c.name!),
            ],
            orElse: () => const <({int? id, String label})>[],
          ),
        ];

        // A deleted/refreshed category may no longer exist: fall back to All.
        if (_selectedId != null && !tabs.any((t) => t.id == _selectedId)) {
          WidgetsBinding.instance.addPostFrameCallback((_) => _select(null));
        }

        return Row(
          children: [
            Expanded(
              child: Container(
                height: 52.h,
                padding: EdgeInsets.all(4.r),
                decoration: BoxDecoration(
                  gradient: AppColors.cardGradient,
                  borderRadius: BorderRadius.circular(18.r),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Few tabs share the width evenly (like the design);
                    // many tabs scroll horizontally at their natural size.
                    final minTabWidth = 84.w;
                    final fits =
                        tabs.length * minTabWidth <= constraints.maxWidth;
                    final children = [
                      for (final tab in tabs)
                        _SegmentTab(
                          label: tab.label,
                          selected: tab.id == _selectedId,
                          onTap: () => _select(tab.id),
                        ),
                    ];
                    if (fits) {
                      return Row(
                        children: [
                          for (final child in children) Expanded(child: child),
                        ],
                      );
                    }
                    return ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: children.length,
                      separatorBuilder: (_, __) => SizedBox(width: 4.w),
                      itemBuilder: (_, i) => ConstrainedBox(
                        constraints: BoxConstraints(minWidth: minTabWidth),
                        child: children[i],
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(width: 10.w),
            AddSquareButton(
              tooltip: context.tr.addNewCategory,
              size: 52,
              onTap: _addCategory,
            ),
          ],
        );
      },
    );
  }
}

class _SegmentTab extends StatelessWidget {
  const _SegmentTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14.r);
    return Semantics(
      selected: selected,
      button: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          gradient: selected ? AppColors.accentGradient : null,
          borderRadius: radius,
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.accentCyan.withValues(alpha: 0.3),
                    blurRadius: 12,
                  ),
                ]
              : null,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            borderRadius: radius,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: Center(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected
                        ? AppColors.textPrimary
                        : AppColors.textSecondary,
                    fontSize: 15.sp,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
