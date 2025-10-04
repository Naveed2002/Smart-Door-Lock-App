import 'package:hive/hive.dart';
part 'door_event.g.dart';

@HiveType(typeId: 0)
class DoorEvent extends HiveObject {
  @HiveField(0)
  late String status; // "Opened", "Auto Locked", "Closed"

  @HiveField(1)
  late DateTime timestamp;

  DoorEvent({required this.status, required this.timestamp});
}
