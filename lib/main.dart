// 22K-4218: Muhammad Umar Farooq
// 22K-4166: Mustafa Shahzad
// 22K-4184: Abu Bakar Burhan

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
      title: "Todo List",
      home: const TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  //  Static Tasks
  List<String> ongoingTasks = [
    "Complete Flutter Assignment",
    "Study for Quiz",
    "Buy Groceries",
    "Go for Walk",
  ];

  List<String> completedTasks = ["Work on Project Report"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo List"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  Ongoing Section
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "Ongoing Tasks",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: ongoingTasks.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 6,
                  ),
                  child: CheckboxListTile(
                    title: Text(
                      ongoingTasks[index],
                      style: const TextStyle(fontSize: 18),
                    ),
                    value: false,

                    //  Move task to completed
                    onChanged: (value) {
                      setState(() {
                        completedTasks.add(ongoingTasks[index]);
                        ongoingTasks.removeAt(index);
                      });
                    },

                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            //  Completed Section
            const Padding(
              padding: EdgeInsets.all(12.0),
              child: Text(
                "Completed Tasks",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: completedTasks.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 6,
                  ),
                  child: CheckboxListTile(
                    title: Text(
                      completedTasks[index],
                      style: const TextStyle(
                        fontSize: 18,
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      ),
                    ),
                    value: true,

                    //  Move task back to ongoing
                    onChanged: (value) {
                      setState(() {
                        ongoingTasks.add(completedTasks[index]);
                        completedTasks.removeAt(index);
                      });
                    },

                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
