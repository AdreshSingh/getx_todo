import 'package:get/state_manager.dart';
import 'package:getx_todo/models/todo.dart';

class TodoController extends GetxController {
  var todos = <Todo>[].obs; // observing for changes

// methods for functionalities
  void addTodo(String title){
    todos.add(Todo(title: title));
  }

  void removeTodo(int index){
    todos.removeAt(index);
  }

  void toggleTodo(int index){
    var todo = todos[index];
    todo.isCompleted = !todo.isCompleted;
    todos[index] = todo; // update the list to trigger observers
  }
}