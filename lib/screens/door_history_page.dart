import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'door_event.dart';
import 'package:intl/intl.dart';

class DoorHistoryPage extends StatelessWidget {
  const DoorHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<DoorEvent>('door_events');

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          "Door History",
          style: TextStyle(color: Colors.white),
        ),

        // White back icon
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () {
            Navigator.pop(context); // Go back to previous page
          },
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<DoorEvent> events, _) {
          if (events.isEmpty) {
            return const Center(
              child: Text(
                "No door events yet.",
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events.getAt(index)!;
              return Card(
                color: const Color(0xFF1E1E1E),
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: Icon(
                    event.status == "Opened" ? Icons.lock_open : Icons.lock,
                    color: event.status == "Opened" ? Colors.green : Colors.red,
                  ),
                  title: Text(
                    event.status,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    DateFormat("yyyy-MM-dd hh:mm:ss a").format(event.timestamp),
                    style: const TextStyle(color: Colors.white70),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
