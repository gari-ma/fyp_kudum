import 'package:riders_app/models/alert_notific_response_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riders_app/providers/alert_notification_provider.dart';

class NotificationsTab extends ConsumerStatefulWidget {
  const NotificationsTab({super.key});

  @override
  ConsumerState<NotificationsTab> createState() => _NotificationsTabState();
}

class _NotificationsTabState extends ConsumerState<NotificationsTab> {
  @override
  Widget build(BuildContext context) {
    final fetchAlerts = ref.watch(fetchAlertsProvider);

    return fetchAlerts.when(
      data: (alerts) {
        return Scaffold(
          body: ListView.builder(
            itemCount: alerts.length,
            itemBuilder: (context, index) {
              final AlertNotificationResponseModel alert = alerts[index];
          
              final String titleText = "Request for ${alert.category.title}";
              final int id = alert.id;
              final String status = alert.formResponse.last;
              print(titleText);
              print(id);
              print(status);
              return Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 2,
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                     CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(alert.category.icon),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '$id - $titleText', // ID + "Request for {title}"
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Chip(
                            backgroundColor: Colors.green.withOpacity(0.1),
                            label: Text(
                              status, // Status (last formResponse item)
                              style: const TextStyle(
                                color: Colors.green,
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
    );
  }
}
