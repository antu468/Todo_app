import 'package:flutter/material.dart';
import 'package:analog_clock/analog_clock.dart';
import 'dart:async';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late Timer _timer;
  late DateTime _currentTime;
  String _greeting = "";

  // Tasks list
  final List<String> tasks = [
    "Learning Programming by 12PM",
    "Learn how to cook by 1PM",
    "Learn how to play at 2PM",
    "Have lunch at 4PM",
    "Going to travel 6PM",
  ];

  // Track selected tasks
  final Set<int> selectedTasks = {};

  @override
  void initState() {
    super.initState();
    _currentTime = DateTime.now();
    _updateGreeting();

    // Update greeting every minute
    _timer = Timer.periodic(const Duration(seconds: 60), (timer) {
      setState(() {
        _currentTime = DateTime.now();
        _updateGreeting();
      });
    });
  }

  void _updateGreeting() {
    int hour = _currentTime.hour;
    if (hour < 12) {
      _greeting = "Good Morning";
    } else if (hour < 17) {
      _greeting = "Good Afternoon";
    } else {
      _greeting = "Good Evening";
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String formattedTime =
        "${_currentTime.hour.toString().padLeft(2, '0')}:${_currentTime.minute.toString().padLeft(2, '0')} ${_currentTime.hour < 12 ? 'AM' : 'PM'}";

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // --- Header section ---
              Container(
                width: double.infinity,
                color: const Color(0xFF55C2C3),
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        formattedTime,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                    ),
                    const SizedBox(height: 12),
                    const CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage('assets/images/user.png'),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "Welcome Jeegar Goyani",
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // --- Greeting Section ---
              Text(
                _greeting,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87),
              ),

              const SizedBox(height: 20),

              // --- Real-time Analog Clock ---
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 5,
                      spreadRadius: 2,
                    )
                  ],
                ),
                padding: const EdgeInsets.all(12),
                child: AnalogClock(
                  width: 200.0,
                  height: 200.0,
                  decoration: BoxDecoration(
                    border: Border.all(width: 2.0, color: Colors.teal),
                    color: Colors.teal.shade50,
                    shape: BoxShape.circle,
                  ),
                  isLive: true,
                  hourHandColor: Colors.teal,
                  minuteHandColor: Colors.tealAccent.shade700,
                  secondHandColor: Colors.redAccent,
                  numberColor: Colors.black87,
                  showNumbers: true,
                  showTicks: true,
                  showDigitalClock: false,
                ),
              ),

              const SizedBox(height: 24),

              // --- Task List ---
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Task list",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 5,
                      spreadRadius: 2,
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "Daily Task",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Icon(Icons.add, color: Colors.teal),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // --- Selectable Task Items ---
                    ...List.generate(tasks.length, (index) {
                      final isSelected = selectedTasks.contains(index);
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            if (isSelected) {
                              selectedTasks.remove(index);
                            } else {
                              selectedTasks.add(index);
                            }
                          });
                        },
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.teal.withOpacity(0.2)
                                : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: isSelected
                                    ? Colors.teal
                                    : Colors.grey.shade300),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                isSelected
                                    ? Icons.check_circle
                                    : Icons.radio_button_unchecked,
                                color: isSelected
                                    ? Colors.teal
                                    : Colors.grey.shade500,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  tasks[index],
                                  style: TextStyle(
                                    fontSize: 15,
                                    color: isSelected
                                        ? Colors.teal.shade900
                                        : Colors.black87,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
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
