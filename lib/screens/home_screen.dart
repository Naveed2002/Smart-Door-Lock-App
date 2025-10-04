import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hive/hive.dart';
import 'status_page.dart';
import 'door_event.dart';
import 'door_history_page.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic>? selectedLock;
  final List<Map<String, dynamic>> allLocks;
  final Function(Map<String, dynamic>)? onLockSelected;

  const HomeScreen({
    super.key,
    this.selectedLock,
    this.allLocks = const [],
    this.onLockSelected,
  });

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Animation for relock
  double _iconScale = 1.0;
  double _dragPosition = 0;
  final double swipeWidth = 362;
  final double swipeHeight = 75;

  String _doorStatus = "Closed";
  DateTime? _doorOpenedTime;
  bool _showUnlockIcon = false; // New variable to track icon state

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header with gradient and fade effect
              ShaderMask(
                shaderCallback: (bounds) {
                  return LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent, // Top fades out
                      Colors.black, // Bottom fully visible
                    ],
                    stops: [0.0, 0.3], // Adjust how much fades
                  ).createShader(bounds);
                },
                blendMode: BlendMode.dstIn,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 20,
                  ),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1A1A1A), Color(0xFF0A0A0A)],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "OPENLY SMART",
                        style: TextStyle(
                          fontSize: 32,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Secure Access Control",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Selected Lock Card
              if (widget.selectedLock != null)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          const Color(0xFF1E1E1E),
                          const Color(0xFF121212),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "ACTIVE LOCK",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey[400],
                                  fontWeight: FontWeight.w500,
                                  letterSpacing: 1.0,
                                ),
                              ),
                              Icon(
                                widget.selectedLock!['status'] == 'Locked'
                                    ? Icons.lock
                                    : Icons.lock_open,
                                color:
                                    widget.selectedLock!['status'] == 'Locked'
                                    ? Colors.greenAccent
                                    : Colors.orangeAccent,
                                size: 20,
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            widget.selectedLock!['name'],
                            style: const TextStyle(
                              fontSize: 24,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.selectedLock!['location'],
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[400],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: widget.selectedLock!['status'] == 'Locked'
                                  ? Colors.green.withOpacity(0.2)
                                  : Colors.orange.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.selectedLock!['status'],
                              style: TextStyle(
                                fontSize: 14,
                                color:
                                    widget.selectedLock!['status'] == 'Locked'
                                    ? Colors.greenAccent
                                    : Colors.orangeAccent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFF2A2A2A),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF2A2A2A),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.info_outline,
                                  color: Colors.orange,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Text(
                                "No Lock Selected",
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            "Go to Profile to add and select a lock for control",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[400],
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 20),

              // Lock selection dropdown
              if (widget.allLocks.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF181818),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFF2A2A2A),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.18),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      child: DropdownButtonHideUnderline(
                        child: Theme(
                          data: Theme.of(
                            context,
                          ).copyWith(canvasColor: const Color(0xFF232323)),
                          child: DropdownButton<String>(
                            value: widget.selectedLock != null
                                ? widget.selectedLock!['id'].toString()
                                : null,
                            hint: Row(
                              children: [
                                const Icon(
                                  Icons.vpn_key,
                                  color: Colors.orangeAccent,
                                  size: 22,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  "Select a lock to unlock",
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            icon: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Colors.orangeAccent,
                              size: 28,
                            ),
                            dropdownColor: const Color(0xFF232323),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            ),
                            isExpanded: true,
                            borderRadius: BorderRadius.circular(16),
                            itemHeight: 52,
                            selectedItemBuilder: (context) {
                              return widget.allLocks.map((lock) {
                                return Row(
                                  children: [
                                    const Icon(
                                      Icons.lock,
                                      color: Colors.greenAccent,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      lock['name'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                );
                              }).toList();
                            },
                            items: widget.allLocks.map((
                              Map<String, dynamic> lock,
                            ) {
                              return DropdownMenuItem<String>(
                                value: lock['id'].toString(),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.transparent,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8,
                                    horizontal: 4,
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.lock_outline,
                                        color: Colors.orangeAccent,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        lock['name'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                            onChanged: (String? newValue) {
                              if (newValue != null &&
                                  widget.onLockSelected != null) {
                                // Find the lock object by ID
                                final selectedLock = widget.allLocks.firstWhere(
                                  (lock) => lock['id'].toString() == newValue,
                                  orElse: () => widget.allLocks[0],
                                );
                                widget.onLockSelected!(selectedLock);
                              }
                            },
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 30),

              // Lock Image
              Center(
                child: Container(
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        const Color(0xFF2A2A2A),
                        const Color(0xFF1A1A1A),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Container(
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/newimg.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.black.withOpacity(0.6),
                              Colors.black.withOpacity(0.2),
                              Colors.black.withOpacity(0.5),
                            ],
                          ),
                        ),
                        child: Center(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 400),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            transitionBuilder: (child, animation) {
                              return ScaleTransition(
                                scale: animation,
                                child: child,
                              );
                            },
                            child: Container(
                              key: ValueKey(_showUnlockIcon),
                              width: 110,
                              height: 110,
                              alignment: Alignment.center,
                              decoration: _showUnlockIcon
                                  ? BoxDecoration(
                                      shape: BoxShape.circle,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.orangeAccent
                                              .withOpacity(0.15),
                                          blurRadius: 16,
                                          spreadRadius: 2,
                                        ),
                                      ],
                                    )
                                  : null,
                              child: AnimatedScale(
                                scale: _iconScale,
                                duration: const Duration(milliseconds: 120),
                                curve: Curves.easeInOut,
                                child: Icon(
                                  _showUnlockIcon
                                      ? Icons.lock_open
                                      : (widget.selectedLock != null
                                            ? (widget.selectedLock!['status'] ==
                                                      'Locked'
                                                  ? Icons.lock
                                                  : Icons.lock_open)
                                            : Icons.lock),
                                  size: 80,
                                  color: _showUnlockIcon
                                      ? Colors.orangeAccent
                                      : (widget.selectedLock != null
                                            ? (widget.selectedLock!['status'] ==
                                                      'Locked'
                                                  ? Colors.greenAccent
                                                  : Colors.orangeAccent)
                                            : Colors.grey),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 40),

              // Swipe to Unlock
              Center(
                child: Container(
                  width: swipeWidth,
                  height: swipeHeight,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: widget.selectedLock != null
                          ? [
                              const Color(0xFF2A2A2A),
                              const Color(0xFF1A1A1A),
                              const Color(0xFF2A2A2A),
                            ]
                          : [
                              // Disabled state colors
                              const Color(0xFF1A1A1A),
                              const Color(0xFF0A0A0A),
                              const Color(0xFF1A1A1A),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Positioned(
                        left: 20,
                        child: Icon(Icons.lock, color: Colors.grey),
                      ),
                      const Positioned(
                        right: 20,
                        child: Icon(Icons.lock_open, color: Colors.grey),
                      ),
                      Center(
                        child: Text(
                          widget.selectedLock != null
                              ? "SWIPE TO UNLOCK"
                              : "SELECT A LOCK FIRST",
                          style: TextStyle(
                            color: widget.selectedLock != null
                                ? Colors.white
                                : Colors.grey[600],
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      Positioned(
                        left: _dragPosition,
                        child: GestureDetector(
                          // Disable drag if no lock is selected
                          onHorizontalDragUpdate: widget.selectedLock != null
                              ? (details) {
                                  setState(() {
                                    _dragPosition += details.delta.dx;
                                    if (_dragPosition < 0) _dragPosition = 0;
                                    if (_dragPosition >
                                        swipeWidth - swipeHeight) {
                                      _dragPosition = swipeWidth - swipeHeight;
                                    }
                                  });
                                }
                              : null,
                          onHorizontalDragEnd: widget.selectedLock != null
                              ? (details) {
                                  if (_dragPosition >
                                      swipeWidth - swipeHeight - 10) {
                                    setState(() {
                                      _doorStatus = "Opened";
                                      _doorOpenedTime = DateTime.now();
                                      _showUnlockIcon =
                                          true; // Show unlock icon
                                    });

                                    // Save event to Hive
                                    final box = Hive.box<DoorEvent>(
                                      'door_events',
                                    );
                                    box.add(
                                      DoorEvent(
                                        status: "Opened",
                                        timestamp: _doorOpenedTime!,
                                      ),
                                    );

                                    // Reset icon back to lock after 5 seconds
                                    Future.delayed(Duration(seconds: 5), () {
                                      if (mounted) {
                                        setState(() {
                                          _showUnlockIcon = false;
                                        });
                                      }
                                    });

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          widget.selectedLock != null
                                              ? "${widget.selectedLock!['name']} Unlocked!"
                                              : "Door Unlocked!",
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        backgroundColor: const Color(
                                          0xFF1A1A1A,
                                        ),
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        duration: const Duration(seconds: 2),
                                      ),
                                    );
                                  }
                                  setState(() {
                                    _dragPosition = 0;
                                  });
                                }
                              : null,
                          child: Container(
                            width: swipeHeight,
                            height: swipeHeight,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: widget.selectedLock != null
                                    ? [
                                        const Color(0xFFCEF964),
                                        const Color(0xFF8ABF4A),
                                      ]
                                    : [
                                        // Disabled state colors
                                        const Color(0xFF3A3A3A),
                                        const Color(0xFF2A2A2A),
                                      ],
                              ),
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: widget.selectedLock != null
                                  ? [
                                      BoxShadow(
                                        color: const Color(
                                          0xFFCEF964,
                                        ).withOpacity(0.3),
                                        blurRadius: 15,
                                        offset: const Offset(0, 0),
                                      ),
                                    ]
                                  : [],
                            ),
                            child: Icon(
                              Icons.arrow_forward,
                              color: widget.selectedLock != null
                                  ? Colors.black
                                  : Colors.grey[600],
                              size: 30,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Action Buttons with enhanced design
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StatusPage(
                              doorStatus: _doorStatus,
                              doorOpenedTime: _doorOpenedTime,
                            ),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              const Color(0xFF2A2A2A),
                              const Color(0xFF1A1A1A),
                              const Color(0xFF2A2A2A),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        height: 70,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "View Status",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF3A3A3A),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.info_outline,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const DoorHistoryPage(),
                          ),
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              const Color(0xFF2A2A2A),
                              const Color(0xFF1A1A1A),
                              const Color(0xFF2A2A2A),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        height: 70,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "View History",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: const BoxDecoration(
                                  color: Color(0xFF3A3A3A),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.history,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
