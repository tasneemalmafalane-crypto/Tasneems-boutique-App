import 'package:flutter/material.dart';
import '../core/theme.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  // hardcoded notifications for now no backend for this yet
  final List<Map<String, dynamic>> notifications = [
    {
      "title": "Order Delivered!",
      "message": "Your order #ORD-001 has been delivered successfully.",
      "time": "2 hours ago",
      "icon": Icons.check_circle_outline,
      "isRead": false,
    },
    {
      "title": "Order Processing",
      "message": "Your order #ORD-002 is currently being processed.",
      "time": "1 day ago",
      "icon": Icons.access_time_outlined,
      "isRead": false,
    },
    {
      "title": "New Arrivals!",
      "message": "Check out our latest fashion collection just for you.",
      "time": "2 days ago",
      "icon": Icons.new_releases_outlined,
      "isRead": true,
    },
    {
      "title": "Special Offer!",
      "message": "Get 20% off on all bags this weekend only!",
      "time": "3 days ago",
      "icon": Icons.local_offer_outlined,
      "isRead": true,
    },
    {
      "title": "Welcome to Boutique!",
      "message": "Thank you for joining Tasneem's Boutique. Enjoy shopping!",
      "time": "1 week ago",
      "icon": Icons.favorite_outline,
      "isRead": true,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        centerTitle: true,
        // mark everything as read at once
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                for (var n in notifications) {
                  n["isRead"] = true;
                }
              });
            },
            child: const Text(
              "Mark all read",
              style: TextStyle(color: AppTheme.primary),
            ),
          ),
        ],
      ),
      body: notifications.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.notifications_none_outlined,
              size: 80,
              color: AppTheme.lightGrey,
            ),
            const SizedBox(height: 16),
            Text(
              "No notifications yet",
              style: AppTheme.headlineMedium.copyWith(
                color: AppTheme.lightGrey,
              ),
            ),
          ],
        ),
      )
          : ListView.builder(
        padding: const EdgeInsets.all(AppTheme.space16),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          final bool isRead = notification["isRead"];

          return GestureDetector(
            // tapping a notification marks it as read
          onTap: () {
              setState(() {
                notifications[index]["isRead"] = true;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: AppTheme.space12),
              padding: const EdgeInsets.all(AppTheme.space16),
              decoration: BoxDecoration(
                color: isRead
                    ? AppTheme.white
                    : AppTheme.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  // unread notifications get a highlighted background
                color: isRead
                      ? Colors.transparent
                      : AppTheme.primary.withValues(alpha: 0.3),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // notification icon
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppTheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      notification["icon"],
                      color: AppTheme.primary,
                      size: 22,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // title  message and time
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              notification["title"],
                              style: TextStyle(
                                fontWeight: isRead
                                    ? FontWeight.w500
                                    : FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            // small dot to show it is unread
                            if (!isRead)
                              Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: AppTheme.primary,
                                  shape: BoxShape.circle,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          notification["message"],
                          style: AppTheme.bodyLarge,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          notification["time"],
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppTheme.lightGrey,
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
    );
  }
}