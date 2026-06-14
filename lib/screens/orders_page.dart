import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../logic_layer/providers/order_provider.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  @override
  void initState() {
    super.initState();
    // load the user is orders when the page opens
    Future.microtask(() {
      Provider.of<OrderProvider>(context, listen: false).loadOrders();
    });
  }

  // returns a color based on order status
  Color _getStatusColor(String status) {
    switch (status) {
      case "Delivered":
        return AppTheme.success;
      case "Processing":
        return AppTheme.primary;
      case "Cancelled":
        return AppTheme.danger;
      default:
        return AppTheme.lightGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        centerTitle: true,
      ),
      body: orderProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : orderProvider.orders.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shopping_bag_outlined,
              size: 80,
              color: AppTheme.lightGrey,
            ),
            const SizedBox(height: 16),
            Text(
              "No orders yet",
              style: AppTheme.headlineMedium.copyWith(
                color: AppTheme.lightGrey,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Your orders will appear here",
              style: AppTheme.bodyLarge,
            ),
          ],
        ),
      )

      // list of orders
          : ListView.builder(
        padding: const EdgeInsets.all(AppTheme.space16),
        itemCount: orderProvider.orders.length,
        itemBuilder: (context, index) {
          final order = orderProvider.orders[index];

          return Container(
            margin: const EdgeInsets.only(
                bottom: AppTheme.space12),
            padding: const EdgeInsets.all(AppTheme.space16),
            decoration: AppTheme.cardDecoration(context),
            child: Column(
              children: [
                // order id and date
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "#ORD-${order.id?.toString().padLeft(3, '0')}",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      order.date,
                      style: AppTheme.bodyLarge,
                    ),
                  ],
                ),

                const Divider(height: 20),

                // items count and total price
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.shopping_bag_outlined,
                          color: AppTheme.primary,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          order.items,
                          style: AppTheme.bodyLarge,
                        ),
                      ],
                    ),
                    Text(
                      "${order.total.toStringAsFixed(2)} TL",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primary,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppTheme.space12),

                // delivery address here
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: AppTheme.lightGrey,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        order.address,
                        style: AppTheme.bodyLarge,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppTheme.space8),

                // payment method and status badge
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.payment_outlined,
                          color: AppTheme.lightGrey,
                          size: 16,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          order.paymentMethod,
                          style: AppTheme.bodyLarge,
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(order.status)
                            .withValues(alpha: 0.1),
                        borderRadius:
                        BorderRadius.circular(20),
                      ),
                      child: Text(
                        order.status,
                        style: TextStyle(
                          color: _getStatusColor(order.status),
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}