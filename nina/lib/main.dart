import 'package:flutter/material.dart';

void main() {
  runApp(TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager UI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Color(0xFFF6F7FB),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => TaskOverviewPage(),
        '/schedule': (context) => SchedulePage(),
        '/timeline': (context) => TaskTimelineScreen(),
      },
    );
  }
}

// First page (Left side UI)
class TaskOverviewPage extends StatelessWidget {
  final List<Map<String, dynamic>> todayTasks = [
    {
      "title": "Team Meeting ⚡",
      "description": "Group discussion for the new product.",
      "time": "10:00 AM",
      "color": Color(0xFF536DFE),
      "progress": 0.48,
      "progressText": "48%",
    },
    {
      "title": "UI Design",
      "description": "Make a homepage design for the olakart app.",
      "time": "11:00 AM",
      "color": Color(0xFFFF6B81),
      "progress": 0.7,
      "progressText": "Progress",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Task Overview"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.calendar_today),
            onPressed: () {
              Navigator.pushNamed(context, '/schedule');
            },
          )
        ],
      ),
      backgroundColor: Color(0xFFF6F7FB),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            HeaderSection(),
            SizedBox(height: 20),
            SearchAndCategorySection(),
            SizedBox(height: 20),
            TodaysTasksSection(todayTasks: todayTasks),
          ],
        ),
      ),
    );
  }
}

class HeaderSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left Side: Greeting and tasks info
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Good Morning, Rifat!",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 8),
            RichText(
              text: TextSpan(
                text: "You have ",
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  fontSize: 18,
                  color: Colors.black,
                ),
                children: [
                  TextSpan(
                    text: "49 tasks ",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: Colors.blue[700],
                    ),
                  ),
                  TextSpan(text: "this month 👍"),
                ],
              ),
            ),
          ],
        ),
        // Right Side: Avatar with circle
        CircleAvatar(
          radius: 22,
          backgroundColor: Colors.amber[400],
          child: CircleAvatar(
            radius: 20,
            backgroundImage:
                NetworkImage("https://randomuser.me/api/portraits/men/75.jpg"),
          ),
        )
      ],
    );
  }
}

class SearchAndCategorySection extends StatelessWidget {
  final categories = [
    {"title": "To-Do", "color": Color(0xFFFF6B81), "icon": Icons.task},
    {"title": "Progress", "color": Color(0xFFFFC700), "icon": Icons.timelapse},
    {"title": "Done", "color": Color(0xFF0ED9B9), "icon": Icons.done_all},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Box
        Container(
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.grey[400]),
              SizedBox(width: 8),
              Text(
                "Search a task...",
                style: TextStyle(color: Colors.grey[400], fontSize: 14),
              )
            ],
          ),
        ),
        SizedBox(height: 20),
        // Categories row
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories
              .map(
                (cat) => Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: (cat['color'] as Color).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Icon(cat['icon'] as IconData,
                          color: cat['color'] as Color, size: 30),
                      SizedBox(height: 8),
                      Text(
                        cat['title'] as String,
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.grey[800],
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        )
      ],
    );
  }
}

class TodaysTasksSection extends StatelessWidget {
  final List<Map<String, dynamic>> todayTasks;
  const TodaysTasksSection({required this.todayTasks});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title + See All
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Today's Tasks",
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
            ),
            Text(
              "See All",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 14,
                color: Colors.grey[500],
              ),
            )
          ],
        ),
        SizedBox(height: 15),
        // Tasks horizontal scroll
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: todayTasks.length,
            separatorBuilder: (_, __) => SizedBox(width: 15),
            itemBuilder: (context, index) {
              final task = todayTasks[index];
              return Container(
                width: 240,
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: task['color'] as Color,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task['title'] as String,
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    Text(
                      task['description'] as String,
                      style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w400,
                          fontSize: 14),
                    ),
                    Spacer(),
                    Text(
                      task['time'] as String,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10),
                    // Progress Bar
                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: LinearProgressIndicator(
                              value: task['progress'] as double,
                              backgroundColor: Colors.white24,
                              color: Colors.white,
                              minHeight: 5,
                            ),
                          ),
                        ),
                        SizedBox(width: 10),
                        Text(
                          task['progressText'] as String,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        )
      ],
    );
  }
}

// Second page (Right side UI) replaced with dynamic Timeline with add dialog
class SchedulePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Schedule"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.timeline),
            tooltip: "Open Timeline",
            onPressed: () {
              Navigator.pushNamed(context, '/timeline');
            },
          ),
        ],
      ),
      backgroundColor: Color(0xFFF6F7FB),
      body: Center(
        child: Text(
          'Press the timeline icon on the app bar to open the interactive task timeline with add functionality.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.grey[700]),
        ),
      ),
    );
  }
}

// New timeline screen with add task dialog
class TaskTimelineScreen extends StatefulWidget {
  @override
  _TaskTimelineScreenState createState() => _TaskTimelineScreenState();
}

class _TaskTimelineScreenState extends State<TaskTimelineScreen> {
  List<Task> tasks = [
    Task("Wireframing", "12:00 PM",
        "Make some ideation from sketch and wireframes.", Colors.red),
    Task("UI Design", "1:30 PM",
        "Visual design from wireframe and make design system.", Colors.orange),
    Task("Prototyping", "3:00 PM",
        "Make the interactive prototype for testing.", Colors.purple),
    Task("Usability Testing", "3:45 PM",
        "Primary user testing and testing the prototype.", Colors.teal),
    Task("Meeting", "4:30 PM", "Discussion with stakeholders.",
        Colors.yellow[800]!),
  ];

  final titleController = TextEditingController();
  final timeController = TextEditingController();
  final descController = TextEditingController();

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add New Task"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                    controller: titleController,
                    decoration: InputDecoration(labelText: "Title")),
                TextField(
                    controller: timeController,
                    decoration: InputDecoration(labelText: "Time")),
                TextField(
                    controller: descController,
                    decoration: InputDecoration(labelText: "Description")),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                if (titleController.text.isNotEmpty &&
                    timeController.text.isNotEmpty) {
                  setState(() {
                    tasks.add(Task(
                      titleController.text,
                      timeController.text,
                      descController.text,
                      Colors.blueAccent,
                    ));
                  });
                  titleController.clear();
                  timeController.clear();
                  descController.clear();
                  Navigator.pop(context);
                }
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Task Timeline"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _showAddTaskDialog,
              icon: Icon(Icons.add),
              label: Text("Add Task"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: StadiumBorder(),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(20),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  final task = tasks[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 16),
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: task.color,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${task.title} - ${task.time}",
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text(task.description,
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.9),
                                fontSize: 14)),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Task {
  final String title;
  final String time;
  final String description;
  final Color color;

  Task(this.title, this.time, this.description, this.color);
}
