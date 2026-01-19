import 'package:flutter/material.dart';
import 'package:get/state_manager.dart';
import 'package:getx_todo/controller/todo_controller.dart';

class TodoScreen extends StatelessWidget {
  final todoController = TodoController();
  final textEditingController = TextEditingController();

  TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Scaffold(
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textEditingController,
                    decoration: InputDecoration(hint: Text("Todo here...")),
                  ),
                ),
      
                ElevatedButton(onPressed: () {
                  todoController.addTodo(textEditingController.text);
                  textEditingController.clear();
                }, child: Text("ADD")),
              ],
            ),
            Expanded(
              child: Obx(() {
                return ListView.builder(
                  itemCount: todoController.todos.length,
                  itemBuilder: (buildContext, index) {
                    var todo = todoController.todos[index];
                    return ListTile(
                      leading: Checkbox(
                        value: todo.isCompleted,
                        onChanged: (bool? value) {
                          todoController.toggleTodo(index);
                        },
                      ),
                      title: Text(todo.title),
                      trailing: IconButton(
                        onPressed: () {
                          todoController.removeTodo(index);
                        },
                        icon: Icon(Icons.delete),
                      ),
                    );
                  },
                );
              }
              ),
            ),
          ],
        ),
      ),
    );
  }
}
