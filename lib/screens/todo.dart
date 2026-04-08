import 'package:flutter/material.dart';
import 'package:interntest/models/todo_model.dart';

class Todonew extends StatefulWidget {
  const Todonew({super.key});

  @override
  State<Todonew> createState() => _TodonewState();
}

class _TodonewState extends State<Todonew> {
  TodoModel? editingItem;
  TextEditingController titleController = TextEditingController();
  bool isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    final pendingTasks = todoList.where((task) => !task.isCompleted).toList();
    final completedTasks = todoList.where((task) => task.isCompleted).toList();

    final bgColor = isDarkMode ? const Color(0xFF121212) : Colors.white;
    final surfaceColor = isDarkMode ? const Color(0xFF1E1E1E) : Colors.white;
    final textColor = isDarkMode ? Colors.white : Colors.black;
    final appBarColor = isDarkMode ? const Color(0xFF1F1F1F) : Colors.blue;
    final dividerColor = isDarkMode
        ? Colors.white24
        : Colors.black.withValues(alpha: 0.1);
    final textFieldBg = isDarkMode ? const Color(0xFF2C2C2C) : Colors.white;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: appBarColor,
        toolbarHeight: 70,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                isDarkMode = !isDarkMode;
              });
            },
            icon: Icon(
              isDarkMode ? Icons.light_mode : Icons.dark_mode,
              color: Colors.white,
            ),
          ),
        ],
        title: const Text(
          "To-Do List",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: textFieldBg,

                        border: Border.all(
                          color: isDarkMode
                              ? Colors.white24
                              : Colors.black.withValues(alpha: 0.1),
                        ),
                      ),
                      child: TextField(
                        controller: titleController,
                        style: TextStyle(color: textColor),
                        decoration: InputDecoration(
                          hintText: "Enter new task",
                          hintStyle: TextStyle(
                            color: isDarkMode ? Colors.grey[500] : Colors.grey,
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 20,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                    ),
                    onPressed: () {
                      if (titleController.text.trim().isEmpty) return;
                      setState(() {
                        if (editingItem == null) {
                          todoList.add(
                            TodoModel(title: titleController.text.trim()),
                          );
                        } else {
                          editingItem!.title = titleController.text.trim();
                          editingItem = null;
                        }
                        titleController.clear();
                      });
                    },
                    child: editingItem == null
                        ? const Icon(Icons.add)
                        : const Icon(Icons.add),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "pending Tasks",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                      color: textColor,
                    ),
                  ),
                  Divider(color: dividerColor),
                  const SizedBox(height: 10),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: pendingTasks.length,
                    separatorBuilder: (context, index) =>
                        Divider(height: 1, thickness: 1, color: dividerColor),
                    itemBuilder: (context, index) {
                      final item = pendingTasks[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          children: [
                            Transform.scale(
                              scale: 1.4,
                              child: Checkbox(
                                value: item.isCompleted,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                checkColor: isDarkMode ? bgColor : Colors.white,
                                activeColor: Colors.blue,
                                side: BorderSide(
                                  color: isDarkMode
                                      ? Colors.white38
                                      : Colors.black45,
                                ),
                                onChanged: (val) {
                                  setState(() {
                                    item.isCompleted = val ?? false;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                item.title,
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w500,
                                  color: textColor,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  editingItem = item;
                                  titleController.text = item.title;
                                });
                              },
                              icon: Icon(
                                Icons.edit,
                                color: isDarkMode
                                    ? Colors.white70
                                    : Colors.black,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  todoList.remove(item);
                                  if (editingItem == item) {
                                    editingItem = null;
                                    titleController.clear();
                                  }
                                });
                              },
                              icon: Icon(
                                Icons.delete,
                                color: isDarkMode
                                    ? Colors.white70
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 30),
              Text(
                "Completed",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w400,
                  color: textColor,
                ),
              ),
              Divider(color: dividerColor),
              const SizedBox(height: 10),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: completedTasks.length,
                separatorBuilder: (context, index) =>
                    Divider(height: 1, thickness: 1, color: dividerColor),
                itemBuilder: (context, index) {
                  final item = completedTasks[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0),
                    child: Row(
                      children: [
                        Transform.scale(
                          scale: 1.2,
                          child: Checkbox(
                            value: item.isCompleted,
                            activeColor: Colors.blue,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            onChanged: (val) {
                              setState(() {
                                item.isCompleted = val ?? false;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            item.title,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w400,
                              color: textColor,
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            setState(() {
                              todoList.remove(item);
                            });
                          },
                          icon: Icon(
                            Icons.delete,
                            color: isDarkMode ? Colors.white70 : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        decoration: BoxDecoration(
          color: surfaceColor,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDarkMode ? 0.3 : 0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    todoList.removeWhere((task) => task.isCompleted);
                  });
                },
                label: const Text("Clear Completed"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDarkMode
                      ? Colors.grey[800]
                      : Colors.grey.shade200,
                  foregroundColor: isDarkMode ? Colors.white70 : Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    todoList.clear();
                  });
                },
                label: const Text("Delete All"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDarkMode
                      ? Colors.red[900]
                      : Colors.red.shade400,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
