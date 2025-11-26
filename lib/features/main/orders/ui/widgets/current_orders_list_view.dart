import 'package:snapcalls_app/core/shared/widgets/gaps.dart';
import 'package:snapcalls_app/features/main/orders/data/order_model.dart';
import 'package:snapcalls_app/features/main/orders/ui/widgets/order_item_widget.dart';
import 'package:flutter/material.dart';

class CurrentOrdersListView extends StatelessWidget {
  const CurrentOrdersListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) => hGap10,
      itemCount: currentOrders.length,
      itemBuilder: (context, index) {
        return OrderItemWidget(order: currentOrders[index]);
      },
    );
  }
}
