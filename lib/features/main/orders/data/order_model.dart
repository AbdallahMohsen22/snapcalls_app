class OrderModel {
  OrderModel({
    required this.id,
    required this.address,
    required this.orderCode,
    required this.qrData,
    required this.isCurrent,
    this.quantity = 1,
  });
  final String id;
  final String address;
  final String orderCode;
  final String qrData;
  final bool isCurrent;
  int? quantity;
}

final List<OrderModel> currentOrders = [
  OrderModel(
    id: "1",
    address: "ميدان الياسمين، حي الندى، الرياض 13324",
    orderCode: "#0235656",
    qrData: "current_order_1",
    isCurrent: true,
  ),
];

final List<OrderModel> previousOrders = [
  OrderModel(
    id: "2",
    address: "ميدان الياسمين، حي الندى، الرياض 13324",
    orderCode: "#0235656",
    qrData: "previous_order_1",
    isCurrent: false,
  ),
  OrderModel(
    id: "3",
    address: "ميدان الياسمين، حي الندى، الرياض 13324",
    orderCode: "#0235656",
    qrData: "previous_order_2",
    isCurrent: false,
  ),
  OrderModel(
    id: "4",
    address: "ميدان الياسمين، حي الندى، الرياض 13324",
    orderCode: "#0235656",
    qrData: "previous_order_3",
    isCurrent: false,
  ),
];
