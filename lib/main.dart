import 'dart:ui';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const TymkoApp());
}

class TymkoApp extends StatelessWidget {
  const TymkoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tymko',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const TymkoHome(),
    );
  }
}

class TymkoHome extends StatefulWidget {
  const TymkoHome({super.key});

  @override
  State<TymkoHome> createState() => _TymkoHomeState();
}

class _TymkoHomeState extends State<TymkoHome> {
  int _selectedIndex = 0;

  static final List<Widget> _screens = <Widget>[
    HomeScreen(),
    ScheduleTab(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.lightBlue,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today),
            label: 'Schedule',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Home',
        style: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

//------------------------------------------------------------------------------
class ScheduleTab extends StatefulWidget {
  const ScheduleTab({super.key});

  @override
  _ScheduleTabState createState() => _ScheduleTabState();
}

class _ScheduleTabState extends State<ScheduleTab> {
  DateTime _selectedDay = DateTime.now();
  DateTime _focusedDay = DateTime.now();
  Map<DateTime, List<Task>> _tasks = {};
  String _currentMonth = DateFormat('MMMM yyyy').format(DateTime.now());
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    
    final scrollOffset = _scrollController.offset;
    final monthIndex = (scrollOffset / 400).floor(); 
    final newMonth = DateTime(
      DateTime.now().year,
      DateTime.now().month + monthIndex,
    );
    final newMonthStr = DateFormat('MMMM yyyy').format(newMonth);

    if (newMonthStr != _currentMonth) {
      setState(() {
        _currentMonth = newMonthStr;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border(
                  bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                ),
              ),
              child: Text(
                _currentMonth,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Expanded(child: _buildCalendar()),
            Divider(height: 1, thickness: 1, color: Colors.grey[300]),
            Container(
              height: 200,
              child: _buildTaskList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendar() {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        children: List.generate(12, (index) {
          
          final monthDate = DateTime(
            DateTime.now().year,
            DateTime.now().month + index,
          );

          return Column(
            children: [
             
              Padding(
                padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    DateFormat('MMMM').format(monthDate),
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
              ),
              
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[300]!, width: 1),
                  ),
                ),
                child: Row(
                  children: ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat']
                      .map((day) => Expanded(
                    child: Center(
                      child: Text(
                        day,
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ))
                      .toList(),
                ),
              ),
              // Calendar grid with lines
              _buildCalendarGrid(monthDate),
              SizedBox(height: 32),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildCalendarGrid(DateTime monthDate) {
    final firstDayOfMonth = DateTime(monthDate.year, monthDate.month, 1);
    final lastDayOfMonth = DateTime(monthDate.year, monthDate.month + 1, 0);
    
    int firstWeekday = firstDayOfMonth.weekday % 7;
    
    final daysInMonth = lastDayOfMonth.day;
    final totalCells = firstWeekday + daysInMonth;
    final numberOfWeeks = (totalCells / 7).ceil();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16), 
      child: Column(
        children: List.generate(numberOfWeeks, (weekIndex) {
          return Container(
            margin: EdgeInsets.only(bottom: 8), 
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: List.generate(7, (dayIndex) {
                final cellIndex = weekIndex * 7 + dayIndex;
                final dayNumber = cellIndex - firstWeekday + 1;

                // Check if this cell should have a day number
                final isValidDay = dayNumber > 0 && dayNumber <= daysInMonth;
                final currentDate = isValidDay
                    ? DateTime(monthDate.year, monthDate.month, dayNumber)
                    : null;

                final isToday = currentDate != null &&
                    isSameDay(currentDate, DateTime.now());
                final isSelected = currentDate != null &&
                    isSameDay(currentDate, _selectedDay);

                return Expanded(
                  child: GestureDetector(
                    onTap: isValidDay
                        ? () {
                      setState(() {
                        _selectedDay = currentDate!;
                        _focusedDay = currentDate;
                      });
                      _showAddTaskDialog(currentDate!);
                    }
                        : null,
                    child: Container(
                      height: 60,
                      // Removed vertical borders
                      child: isValidDay
                          ? Stack(
                        children: [
                          // Day number
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: isToday
                                      ? Colors.red
                                      : isSelected
                                      ? Colors.grey[300]
                                      : Colors.transparent,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '$dayNumber',
                                    style: TextStyle(
                                      color: isToday
                                          ? Colors.white
                                          : Colors.black,
                                      fontSize: 17,
                                      fontWeight: isToday || isSelected
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          // Task indicators (small dots)
                          if (currentDate != null &&
                              _tasks[currentDate] != null &&
                              _tasks[currentDate]!.isNotEmpty)
                            Positioned(
                              bottom: 4,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Container(
                                  width: 4,
                                  height: 4,
                                  decoration: BoxDecoration(
                                    color: Colors.blue,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      )
                          : SizedBox.shrink(),
                    ),
                  ),
                );
              }),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTaskList() {
    final tasksForDay = _tasks[_selectedDay] ?? [];

    if (tasksForDay.isEmpty) {
      return Center(
        child: Text(
          'No tasks for this day',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: tasksForDay.length,
      itemBuilder: (context, index) {
        final task = tasksForDay[index];
        return _buildTaskCard(task);
      },
    );
  }

  Widget _buildTaskCard(Task task) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blue, width: 1),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                task.startTime.format(context),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
              Text(
                task.endTime.format(context),
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              task.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showAddTaskDialog(DateTime selectedDate) {
    final nameController = TextEditingController();
    TimeOfDay startTime = TimeOfDay.now();
    TimeOfDay endTime = TimeOfDay(hour: TimeOfDay.now().hour + 1, minute: 0);

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: Colors.white,
          title: Text('New Task', style: TextStyle(color: Colors.black)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                style: TextStyle(color: Colors.black),
                decoration: InputDecoration(
                  labelText: 'Task Name',
                  labelStyle: TextStyle(color: Colors.grey[600]),
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey[400]!),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: startTime,
                        );
                        if (picked != null) {
                          setDialogState(() => startTime = picked);
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: BorderSide(color: Colors.grey[400]!),
                      ),
                      child: Text('Start: ${startTime.format(context)}'),
                    ),
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: endTime,
                        );
                        if (picked != null) {
                          setDialogState(() => endTime = picked);
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.black,
                        side: BorderSide(color: Colors.grey[400]!),
                      ),
                      child: Text('End: ${endTime.format(context)}'),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: Colors.grey[600])),
            ),
            ElevatedButton(
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  setState(() {
                    if (_tasks[selectedDate] == null) {
                      _tasks[selectedDate] = [];
                    }
                    _tasks[selectedDate]!.add(Task(
                      name: nameController.text,
                      startTime: startTime,
                      endTime: endTime,
                    ));
                  });
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
              ),
              child: Text('Add Task'),
            ),
          ],
        ),
      ),
    );
  }
}

// Task class
class Task {
  final String name;
  final TimeOfDay startTime;
  final TimeOfDay endTime;

  Task({required this.name, required this.startTime, required this.endTime});
}
//------------------------------------------------------------------------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'Profile',
        style: GoogleFonts.poppins(fontSize: 20),
      ),
    );
  }
}
