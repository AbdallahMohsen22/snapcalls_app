import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:snapcalls_app/core/core.dart';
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

        state.when(
          initial: () {
            // // Use default categories initially
            // categories.addAll(['العائلة', 'الاصدقاء', 'المنزل', 'العمل']);
            const Center(
              child: CircularProgressIndicator(),
            );
          },
          loading: () {
            // // Show default categories while loading
            // categories.addAll(['العائلة', 'الاصدقاء', 'المنزل', 'العمل']);
            const Center(
              child: CircularProgressIndicator(),
            );
          },
          loaded: (apiCategories) {
            // Add API categories to the list
            for (var category in apiCategories) {
              if (category.name != null && category.name!.isNotEmpty) {
                categories.add(category.name!);
              }
            }
            // If no categories from API, use defaults
            if (categories.length == 1) {
              //categories.addAll(['العائلة', 'الاصدقاء', 'المنزل', 'العمل']);
            }
          },
          error: (_) {
            // On error, use default categories
            //categories.addAll(['العائلة', 'الاصدقاء', 'المنزل', 'العمل']);
          },
        );

        return SizedBox(
          height: 40.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length + 1, // +1 for "+" button
            separatorBuilder: (context, index) => SizedBox(width: 8.w),
            itemBuilder: (context, index) {
              if (index == categories.length) {
                return GestureDetector(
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
                  child: Container(
                    width: 40.w,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.primaryColor),
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: const Icon(Icons.add, color: AppColors.primaryColor),
                  ),
                );
              }
              final isSelected = selectedIndex == index;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedIndex = index;
                  });
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected ? AppColors.primaryColor : Colors.white,
                    borderRadius: BorderRadius.circular(8.r),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.primaryColor
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black,
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
