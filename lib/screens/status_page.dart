import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hive/hive.dart';
import 'door_event.dart';

class StatusPage extends StatefulWidget {
  final String doorStatus;
  final DateTime? doorOpenedTime;

  const StatusPage({
    super.key,
    required this.doorStatus,
    this.doorOpenedTime,
  });

  @override
  State<StatusPage> createState() => _StatusPageState();
}

class _StatusPageState extends State<StatusPage> {
  late String _currentStatus;
  late String _statusMessage;
  late IconData _statusIcon;
  late Color _statusColor;

  @override
  void initState() {
    super.initState();

    final now = DateTime.now();
    final openedTime = widget.doorOpenedTime;

    if (widget.doorStatus == "Opened" && openedTime != null) {
      final elapsed = now.difference(openedTime).inSeconds;

      if (elapsed >= 5) {
        _currentStatus = "Auto Locked";
        _statusMessage = "Door was Auto Locked";
        _statusIcon = Icons.lock;
        _statusColor = Colors.red;
      } else {
        _currentStatus = "Opened";
        _statusMessage =
            "Door has Opened at ${DateFormat("hh:mm:ss a").format(openedTime)}";
        _statusIcon = Icons.lock_open;
        _statusColor = Colors.green;

        Future.delayed(Duration(seconds: 5 - elapsed), () {
          if (mounted && _currentStatus == "Opened") {
            setState(() {
              _currentStatus = "Auto Locked";
              _statusMessage = "Door was Auto Locked";
              _statusIcon = Icons.lock;
              _statusColor = Colors.red;
            });

            // Save auto-lock event
            final box = Hive.box<DoorEvent>('door_events');
            box.add(DoorEvent(status: "Auto Locked", timestamp: DateTime.now()));
          }
        });
      }
    } else {
      _currentStatus = "Closed";
      _statusMessage = "Door is Closed";
      _statusIcon = Icons.lock;
      _statusColor = Colors.red;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Door Status", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Current Status",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E1E1E),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(_statusIcon, color: _statusColor, size: 50),
                    const SizedBox(width: 20),
                    Expanded(
                      child: Text(
                        _statusMessage,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[850],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.info_outline, color: Colors.white70),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        "Tip: The door will auto-lock 5 seconds after being unlocked.",
                        style: TextStyle(color: Colors.white70, fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
