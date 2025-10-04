import 'package:flutter/material.dart';

// Visitor data model
class Visitor {
  String name;
  String contact;
  DateTime visitTime;
  bool checkedOut;
  String photoPath; // Added photo path field

  Visitor({
    required this.name,
    required this.contact,
    required this.visitTime,
    this.checkedOut = false,
    this.photoPath = 'assets/visitor_default.png', // Default photo
  });
}

class VisitorsScreen extends StatefulWidget {
  @override
  _VisitorsScreenState createState() => _VisitorsScreenState();
}

class _VisitorsScreenState extends State<VisitorsScreen> {
  List<Visitor> visitors = [];

  // Function to simulate taking a photo by returning a dummy photo path
  String _getRandomVisitorPhoto() {
    // List of dummy visitor photos
    List<String> dummyPhotos = [
      'assets/visitor1.png',
      'assets/visitor2.png',
      'assets/visitor3.png',
      'assets/visitor4.png',
      'assets/visitor5.png',
    ];

    // Return a random photo from the list
    return dummyPhotos[DateTime.now().millisecondsSinceEpoch %
        dummyPhotos.length];
  }

  // Function to simulate when a visitor presses the visitor button at the gate
  void _visitorArrivedAtGate() {
    // Create a new visitor with current time and a dummy photo
    setState(() {
      visitors.add(
        Visitor(
          name: "Visitor ${visitors.length + 1}",
          contact: "Visitor",
          visitTime: DateTime.now(),
          photoPath: _getRandomVisitorPhoto(), // Assign a dummy photo
        ),
      );
    });

    // Show a snackbar notification
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Visitor arrived at gate - Photo captured!"),
        backgroundColor: Colors.grey[800],
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _checkOutVisitor(int index) {
    setState(() {
      visitors[index].checkedOut = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${visitors[index].name} checked out"),
        backgroundColor: Colors.white10,
      ),
    );
  }

  String _formatDateTime(DateTime dt) {
    String date =
        "${dt.day.toString().padLeft(2, '0')}-${dt.month.toString().padLeft(2, '0')}-${dt.year}";
    String time =
        "${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}";
    return "$date, $time";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text("Visitors", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.black,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          // Add a button to simulate visitor arrival at gate
          IconButton(
            icon: Icon(Icons.camera_alt, color: Colors.white),
            onPressed: _visitorArrivedAtGate,
            tooltip: "Visitor arrived at gate",
          ),
        ],
      ),
      body: visitors.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.person_search, size: 60, color: Colors.grey[700]),
                  SizedBox(height: 20),
                  Text(
                    "No visitors yet",
                    style: TextStyle(color: Colors.white54, fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Press camera icon to simulate visitor arrival",
                    style: TextStyle(color: Colors.white30, fontSize: 14),
                  ),
                ],
              ),
            )
          : ListView.builder(
              itemCount: visitors.length,
              itemBuilder: (context, index) {
                final visitor = visitors[index];
                return Dismissible(
                  key: UniqueKey(),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: Colors.grey[700],
                    alignment: Alignment.centerRight,
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Icon(Icons.check, color: Colors.white),
                  ),
                  onDismissed: (_) => _checkOutVisitor(index),
                  child: Card(
                    color: visitor.checkedOut
                        ? Colors.grey[900]
                        : Colors.grey[800],
                    child: ListTile(
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey[700],
                          image: DecorationImage(
                            image: AssetImage(visitor.photoPath),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      title: Text(
                        visitor.name,
                        style: TextStyle(color: Colors.white),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _formatDateTime(visitor.visitTime),
                            style: TextStyle(color: Colors.white54),
                          ),
                          SizedBox(height: 4),
                          Text(
                            visitor.contact.isEmpty
                                ? "No contact"
                                : visitor.contact,
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                      trailing: Icon(
                        visitor.checkedOut
                            ? Icons.check_circle
                            : Icons.access_time,
                        color: visitor.checkedOut
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
