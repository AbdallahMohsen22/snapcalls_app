import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/core/extensions/localization_extension.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_cubit.dart';
import 'package:snapcalls_app/cubits/contact_categories_cubit/contact_categories_state.dart';
import 'package:snapcalls_app/cubits/contacts_cubit/contacts_cubit.dart';
import 'package:snapcalls_app/features/home/ui/dialogs/add_simple_contact_dialog.dart';

class QuickContactList extends StatefulWidget {
  const QuickContactList({super.key});

  @override
  State<QuickContactList> createState() => _QuickContactListState();
}

class _QuickContactListState extends State<QuickContactList> {
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // Load categories when widget initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ContactCategoriesCubit>().getContactCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactCategoriesCubit, ContactCategoriesState>(
      builder: (context, state) {
        // Build categories list with "الكل" (All) as first item
        final List<String> categories = ['الكل'];

        state.maybeWhen(
          loaded: (apiCategories) {
            // Add API categories to the list
            for (var category in apiCategories) {
              if (category.name != null && category.name!.isNotEmpty) {
                categories.add(category.name!);
              }
            }
          },
          orElse: () {},
        );

        return SizedBox(
          height: 46.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length + 1, // +1 for "+" button
            separatorBuilder: (context, index) => SizedBox(width: 8.w),
            itemBuilder: (context, index) {
              if (index == categories.length) {
                return Center(
                  child: AddSquareButton(
                    tooltip: context.tr.addToContacts,
                    onTap: () async {
                      final result = await showDialog(
                        context: context,
                        builder: (context) => const AddSimpleContactDialog(),
                      );
                      if (result == true && mounted) {
                        context.read<ContactsCubit>().getAllContacts(
                          isRefresh: true,
                        );
                      }
                    },
                  ),
                );
              }
              return Center(
                child: SelectableChip(
                  label: categories[index],
                  selected: selectedIndex == index,
                  onTap: () => setState(() => selectedIndex = index),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
