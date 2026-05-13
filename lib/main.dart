import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reminder Tugas',
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF4F8FF),
      ),
      home: const HomeScreen(),
    );
  }
}

class Task {
  String title;
  String description;
  String deadline;
  String priority;
  bool isDone;

  Task({
    required this.title,
    required this.description,
    required this.deadline,
    required this.priority,
    this.isDone = false,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Task> tasks = [];

  int _selectedIndex = 0;
  Task? selectedTask;

  Color getPriorityColor(String priority) {
    switch (priority) {
      case 'Tinggi':
        return Colors.redAccent;
      case 'Sedang':
        return Colors.orangeAccent;
      default:
        return Colors.green;
    }
  }

  Widget homeContent() {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF9EC6F3),
                Color(0xFFBDDDEB),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(35),
              bottomRight: Radius.circular(35),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              const Text(
                'Reminder Tugas',
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                '${tasks.length} tugas perlu diselesaikan',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.25),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Semangat mengerjakan tugas hari ini!',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 15),

        Expanded(
          child: tasks.isEmpty
              ? const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.assignment_outlined,
                        size: 100,
                        color: Color(0xFF9EC6F3),
                      ),

                      SizedBox(height: 15),

                      Text(
                        'Belum Ada Tugas',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6FA9E6),
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Tambahkan tugas pada menu bawah',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 18),

                      child: Card(
                        elevation: 4,
                        shadowColor: Colors.blue.shade100,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),

                        child: ListTile(
                          contentPadding: const EdgeInsets.all(18),

                          leading: GestureDetector(
                            onTap: () {
                              setState(() {
                                tasks[index].isDone =
                                    !tasks[index].isDone;
                              });
                            },

                            child: CircleAvatar(
                              backgroundColor:
                                  tasks[index].isDone
                                      ? Colors.green
                                      : getPriorityColor(
                                          tasks[index].priority,
                                        ),

                              child: Icon(
                                tasks[index].isDone
                                    ? Icons.check
                                    : Icons.assignment,
                                color: Colors.white,
                              ),
                            ),
                          ),

                          title: Text(
                            tasks[index].title,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              decoration:
                                  tasks[index].isDone
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                              color:
                                  tasks[index].isDone
                                      ? Colors.grey
                                      : Colors.black,
                            ),
                          ),

                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_month,
                                  size: 16,
                                  color: Colors.grey,
                                ),

                                const SizedBox(width: 6),

                                Text(tasks[index].deadline),
                              ],
                            ),
                          ),

                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            color: Color(0xFF6FA9E6),
                            size: 18,
                          ),

                          onTap: () {
                            setState(() {
                              selectedTask = tasks[index];
                              _selectedIndex = 2;
                            });
                          },
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FF),

      body: SafeArea(
        child: _selectedIndex == 0
            ? homeContent()
            : _selectedIndex == 1
                ? AddTaskScreen(
                    onAdd: (task) {
                      setState(() {
                        tasks.add(task);
                        selectedTask = task;
                        _selectedIndex = 0;
                      });
                    },
                  )
                : selectedTask == null
                    ? const Center(
                        child: Text(
                          'Belum ada tugas dipilih',
                          style: TextStyle(fontSize: 18),
                        ),
                      )
                    : DetailTaskScreen(
                        task: selectedTask!,
                      ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,

        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },

        selectedItemColor: const Color(0xFF6FA9E6),
        unselectedItemColor: Colors.grey,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            label: 'Tambah',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Detail',
          ),
        ],
      ),
    );
  }
}

class AddTaskScreen extends StatefulWidget {
  final Function(Task) onAdd;

  const AddTaskScreen({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddTaskScreen> createState() =>
      _AddTaskScreenState();
}

class _AddTaskScreenState
    extends State<AddTaskScreen> {
  final titleController = TextEditingController();
  final descriptionController =
      TextEditingController();
  final deadlineController =
      TextEditingController();

  String priority = 'Sedang';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF9EC6F3),
        elevation: 0,
        title: const Text(
          'Tambah Tugas',
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Container(
          padding: const EdgeInsets.all(22),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.shade100,
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),

          child: Column(
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Judul Tugas',
                  prefixIcon: const Icon(
                    Icons.title,
                    color: Color(0xFF6FA9E6),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: descriptionController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Deskripsi Tugas',
                  prefixIcon: const Icon(
                    Icons.description,
                    color: Color(0xFF6FA9E6),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: deadlineController,
                decoration: InputDecoration(
                  labelText: 'Deadline',
                  prefixIcon: const Icon(
                    Icons.calendar_today,
                    color: Color(0xFF6FA9E6),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField(
                value: priority,

                decoration: InputDecoration(
                  labelText: 'Prioritas',
                  prefixIcon: const Icon(
                    Icons.flag,
                    color: Color(0xFF6FA9E6),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),

                items: ['Rendah', 'Sedang', 'Tinggi']
                    .map(
                      (item) => DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      ),
                    )
                    .toList(),

                onChanged: (value) {
                  setState(() {
                    priority = value!;
                  });
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF6FA9E6),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: () {
                    Task newTask = Task(
                      title: titleController.text,
                      description:
                          descriptionController.text,
                      deadline:
                          deadlineController.text,
                      priority: priority,
                    );

                    widget.onAdd(newTask);
                  },

                  child: const Text(
                    'Simpan Tugas',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class DetailTaskScreen extends StatelessWidget {
  final Task task;

  const DetailTaskScreen({
    super.key,
    required this.task,
  });

  Color getPriorityColor(String priority) {
    switch (priority) {
      case 'Tinggi':
        return Colors.redAccent;
      case 'Sedang':
        return Colors.orangeAccent;
      default:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F8FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF9EC6F3),
        elevation: 0,
        title: const Text(
          'Detail Tugas',
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Card(
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),

          child: Padding(
            padding: const EdgeInsets.all(25),

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                Center(
                  child: CircleAvatar(
                    radius: 40,
                    backgroundColor:
                        getPriorityColor(
                          task.priority,
                        ),

                    child: const Icon(
                      Icons.assignment,
                      size: 45,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Center(
                  child: Text(
                    task.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Text(
                  'Deskripsi',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF6FA9E6),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  task.description,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Deadline',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF6FA9E6),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  task.deadline,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 25),

                const Text(
                  'Prioritas',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: Color(0xFF6FA9E6),
                  ),
                ),

                const SizedBox(height: 10),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),

                  decoration: BoxDecoration(
                    color: getPriorityColor(
                      task.priority,
                    ),
                    borderRadius:
                        BorderRadius.circular(15),
                  ),

                  child: Text(
                    task.priority,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}